import 'dart:async';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../core/api/api_client.dart';
import '../../core/api/endpoints.dart';
import '../../core/auth/device_token_repository.dart';
import '../../core/models/pairing_device.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Device pairing — one-time setup. Two-step flow:
/// 1. Scan setup QR (camera) → captures QR token + room metadata
/// 2. Enter 6-digit PIN shown on the admin dashboard
/// On success: POST /tablet/pair → store device token, route to /scanner.
class DevicePairingScreen extends ConsumerStatefulWidget {
  const DevicePairingScreen({super.key});

  @override
  ConsumerState<DevicePairingScreen> createState() =>
      _DevicePairingScreenState();
}

enum _PairingStep { scanQr, enterPin }

class _DevicePairingScreenState extends ConsumerState<DevicePairingScreen> {
  _PairingStep _step = _PairingStep.scanQr;
  String _qrToken = '';
  String _roomName = '';
  final List<String> _pin = List.filled(6, '');
  bool _busy = false;
  String? _error;

  void _onQrScanned(String token, String roomName) {
    setState(() {
      _qrToken = token;
      _roomName = roomName;
      _step = _PairingStep.enterPin;
    });
  }

  void _appendDigit(String d) {
    if (_busy) return;
    final idx = _pin.indexWhere((c) => c.isEmpty);
    if (idx == -1) return;
    setState(() {
      _pin[idx] = d;
      _error = null;
    });
  }

  void _backspace() {
    if (_busy) return;
    final lastFilled =
        _pin.lastIndexWhere((c) => c.isNotEmpty);
    if (lastFilled == -1) return;
    setState(() => _pin[lastFilled] = '');
  }

  bool get _pinComplete => _pin.every((c) => c.isNotEmpty);

  Future<String> _deviceFingerprint() async {
    final plugin = DeviceInfoPlugin();
    try {
      final android = await plugin.androidInfo;
      return '${android.brand}/${android.model}/${android.id}';
    } catch (_) {
      try {
        final ios = await plugin.iosInfo;
        return '${ios.name}/${ios.model}/${ios.identifierForVendor ?? ''}';
      } catch (_) {
        return 'unknown-device';
      }
    }
  }

  Future<void> _submit() async {
    if (!_pinComplete || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final fingerprint = await _deviceFingerprint();
      final client = ref.read(apiClientProvider);
      // Backend accepts EITHER qrToken or pairingCode (not both required).
      // If qrToken is the dev dummy or empty, send only the PIN so the
      // server uses PIN-only lookup against DevicePairingCodes.
      final body = <String, dynamic>{
        'pairingCode': _pin.join(),
        'deviceFingerprint': fingerprint,
        'deviceName': 'Tablet Spa',
      };
      if (_qrToken.isNotEmpty &&
          _qrToken != 'DEV-DUMMY-QR-TOKEN' &&
          _qrToken != 'MANUAL-ENTRY') {
        body['qrToken'] = _qrToken;
      }
      final response = await client.request(
        Endpoints.pair,
        'POST',
        body: body,
      );
      if (!response.isSuccess || response.data == null) {
        setState(() {
          _error = response.errorMessage ?? 'Gagal pairing.';
          _busy = false;
        });
        return;
      }
      final paired = PairingDeviceData.fromJson(response.data!);
      final repo = await ref.read(deviceTokenRepositoryProvider.future);
      await repo.save(paired.deviceToken);
      client.deviceToken = paired.deviceToken;
      if (!mounted) return;
      context.go('/standby');
    } catch (e) {
      setState(() {
        _error = 'Terjadi kesalahan: $e';
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        // No back button — DevicePairing is the entry point from Splash
        // for unpaired tablets; there's no history to pop. Re-scanning the
        // room QR is handled by the "Use a different room" button.
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.warningContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.warning,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'UNPAIRED',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.onWarningContainer),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _step == _PairingStep.scanQr
            ? _ScanQrStep(onScanned: _onQrScanned)
            : _EnterPinStep(
                pin: _pin,
                roomName: _roomName,
                busy: _busy,
                error: _error,
                pinComplete: _pinComplete,
                onDigit: _appendDigit,
                onBackspace: _backspace,
                onSubmit: _submit,
                onUseDifferentRoom: () =>
                    setState(() => _step = _PairingStep.scanQr),
              ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// STEP 1 — QR SCAN
// ─────────────────────────────────────────────────────────────────────────

class _ScanQrStep extends StatefulWidget {
  const _ScanQrStep({required this.onScanned});
  final void Function(String qrToken, String roomName) onScanned;

  @override
  State<_ScanQrStep> createState() => _ScanQrStepState();
}

class _ScanQrStepState extends State<_ScanQrStep> {
  final _controller = MobileScannerController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code == null || code.isEmpty) return;
    // TODO(migration): parse room name from QR payload if structured.
    widget.onScanned(code, 'Room');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Text(
            'STEP 1 OF 2 · SCAN ROOM QR',
            style: AppTextStyles.labelSm
                .copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Text('Scan the room QR code', style: AppTextStyles.displaySm),
          const SizedBox(height: 8),
          Text(
            'The receptionist will show you the setup QR from the admin dashboard.',
            style: AppTextStyles.bodyMd
                .copyWith(color: AppColors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: MobileScanner(
                controller: _controller,
                onDetect: _onDetect,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Always-available fallback: skip QR step and enter the pairing
          // PIN by hand. Useful when receptionist reads the code aloud, or
          // when the room QR sticker is damaged/missing.
          TextButton.icon(
            onPressed: () =>
                widget.onScanned('MANUAL-ENTRY', 'this room'),
            icon: const Icon(Icons.keyboard_outlined, size: 18),
            label: const Text("I don't have a QR code · Enter PIN manually"),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
          if (kDebugMode) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () =>
                  widget.onScanned('DEV-DUMMY-QR-TOKEN', 'Dev Room'),
              icon: const Icon(Icons.developer_mode, size: 16),
              label: const Text('Dev · skip camera (dummy token)'),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// STEP 2 — PIN ENTRY
// ─────────────────────────────────────────────────────────────────────────

class _EnterPinStep extends StatelessWidget {
  const _EnterPinStep({
    required this.pin,
    required this.roomName,
    required this.busy,
    required this.error,
    required this.pinComplete,
    required this.onDigit,
    required this.onBackspace,
    required this.onSubmit,
    required this.onUseDifferentRoom,
  });

  final List<String> pin;
  final String roomName;
  final bool busy;
  final String? error;
  final bool pinComplete;
  final void Function(String) onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onSubmit;
  final VoidCallback onUseDifferentRoom;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Text(
            'STEP 2 OF 2 · LINK TO ROOM',
            style: AppTextStyles.labelSm
                .copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Text('Enter the 6-digit pairing code',
              style: AppTextStyles.displaySm, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            'The code is on the admin dashboard, next to the room you scanned a moment ago.',
            style: AppTextStyles.bodyMd
                .copyWith(color: AppColors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          // OTP cells
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < 6; i++) ...[
                _OtpCell(value: pin[i], filled: pin[i].isNotEmpty),
                if (i < 5) const SizedBox(width: 12),
              ],
            ],
          ),
          const SizedBox(height: 16),
          if (roomName.isNotEmpty)
            Text(
              'Room $roomName · token expires in 04:21',
              style: AppTextStyles.bodySm
                  .copyWith(color: AppColors.onSurfaceVariant),
            ),
          if (error != null) ...[
            const SizedBox(height: 12),
            Text(error!,
                style: AppTextStyles.bodyMd.copyWith(color: AppColors.error)),
          ],
          const SizedBox(height: 24),
          // Numeric keypad
          _NumericKeypad(
            onDigit: onDigit,
            onBackspace: onBackspace,
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              TextButton(
                onPressed: onUseDifferentRoom,
                child: const Text('Use a different room'),
              ),
              const Spacer(),
              FilledButton(
                onPressed: pinComplete && !busy ? onSubmit : null,
                child: busy
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Pair tablet'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OtpCell extends StatelessWidget {
  const _OtpCell({required this.value, required this.filled});
  final String value;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 80,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: filled ? AppColors.primary : AppColors.outlineVariant,
          width: filled ? 2 : 1,
        ),
      ),
      child: Text(value, style: AppTextStyles.headlineLg),
    );
  }
}

class _NumericKeypad extends StatelessWidget {
  const _NumericKeypad({required this.onDigit, required this.onBackspace});
  final void Function(String) onDigit;
  final VoidCallback onBackspace;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final d in row) ...[
                  _KeyButton(label: d, onTap: () => onDigit(d)),
                  if (d != row.last) const SizedBox(width: 12),
                ],
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 84),
              const SizedBox(width: 12),
              _KeyButton(label: '0', onTap: () => onDigit('0')),
              const SizedBox(width: 12),
              _KeyButton(icon: Icons.backspace_outlined, onTap: onBackspace),
            ],
          ),
        ),
      ],
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({this.label, this.icon, required this.onTap});
  final String? label;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          width: 84,
          height: 64,
          child: Center(
            child: label != null
                ? Text(label!, style: AppTextStyles.headlineSm)
                : Icon(icon, size: 20, color: AppColors.onSurface),
          ),
        ),
      ),
    );
  }
}
