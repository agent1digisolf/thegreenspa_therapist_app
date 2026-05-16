import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../core/api/api_client.dart';
import '../../core/api/endpoints.dart';
import '../../core/auth/device_token_repository.dart';
import '../../core/models/claim_session.dart';
import '../../core/state/session_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// QR scanner — idle state for a paired tablet. Camera lives full-viewport,
/// scan a customer's booking QR → POST /tablet/sessions/claim-by-code →
/// navigate to /body-preference with the claimed session.
class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  ConsumerState<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  final _scanner = MobileScannerController();
  final List<TextEditingController> _cells =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  bool _busy = false;
  String? _error;
  String? _syncTime;

  @override
  void initState() {
    super.initState();
    _loadDeviceToken();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncTime ??= TimeOfDay.now().format(context);
  }

  Future<void> _loadDeviceToken() async {
    final repo = await ref.read(deviceTokenRepositoryProvider.future);
    ref.read(apiClientProvider).deviceToken = repo.token;
  }

  @override
  void dispose() {
    for (final c in _cells) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _scanner.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_busy) return;
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code == null || code.isEmpty) return;
    await _claim(code);
  }

  Future<void> _claim(String sessionCode) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final client = ref.read(apiClientProvider);
      final response = await client.request(
        Endpoints.claimByCode,
        'POST',
        body: <String, dynamic>{'sessionCode': sessionCode},
      );
      if (!response.isSuccess || response.data == null) {
        setState(() {
          _error = response.errorMessage ?? 'Gagal claim session.';
          _busy = false;
        });
        return;
      }
      final session = ClaimSessionData.fromJson(response.data!);
      ref.read(currentSessionProvider.notifier).state = session;
      if (!mounted) return;
      context.go('/body-preference');
    } catch (e) {
      setState(() {
        _error = 'Terjadi kesalahan: $e';
        _busy = false;
      });
    }
  }

  void _onCellChanged(int index) {
    final text = _cells[index].text;
    if (text.length == 1 && index < 3) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    }
    if (_cells.every((c) => c.text.length == 1)) {
      // Manual entry is a fallback; prefix with current YYYYMM since session
      // codes follow `SES/YYYYMM/XXXX` format (e.g. SES/202605/0052).
      // Backend will reject if the year-month doesn't match an existing code.
      final now = DateTime.now();
      final yyyymm =
          '${now.year}${now.month.toString().padLeft(2, '0')}';
      final code = 'SES/$yyyymm/${_cells.map((c) => c.text).join()}';
      _claim(code);
    }
  }

  Widget _buildPrefixPill(String letter) {
    return Container(
      width: 40,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        letter,
        style: AppTextStyles.labelMd.copyWith(color: Colors.white),
      ),
    );
  }

  Widget _buildInputCell(int index) {
    return Container(
      width: 40,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: _cells[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        maxLength: 1,
        keyboardType: TextInputType.number,
        style: AppTextStyles.labelMd.copyWith(color: Colors.white),
        decoration: const InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: InputBorder.none,
        ),
        onChanged: (_) => _onCellChanged(index),
      ),
    );
  }

  Widget _buildManualEntry() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Or enter the booking code manually',
          style: AppTextStyles.bodySm.copyWith(color: AppColors.outlineVariant),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPrefixPill('S'),
            const SizedBox(width: 8),
            _buildPrefixPill('P'),
            const SizedBox(width: 8),
            _buildPrefixPill('A'),
            const SizedBox(width: 12),
            Text(
              '—',
              style: AppTextStyles.bodySm
                  .copyWith(color: Colors.white54, fontSize: 12),
            ),
            const SizedBox(width: 12),
            _buildInputCell(0),
            const SizedBox(width: 8),
            _buildInputCell(1),
            const SizedBox(width: 8),
            _buildInputCell(2),
            const SizedBox(width: 8),
            _buildInputCell(3),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera preview
          MobileScanner(
            controller: _scanner,
            onDetect: _onDetect,
          ),
          // Dimming scrim
          const ColoredBox(color: Color(0xA61A1C1A)),
          // Center frame overlay
          Center(
            child: _ScanFrame(busy: _busy),
          ),
          // Top instruction + status
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _RoomStatusPill(),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    'WAITING FOR GUEST',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.outlineVariant),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Hold the booking card inside the frame',
                    style: AppTextStyles.headlineMd
                        .copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The receptionist hands the guest a printed slip — or scan from their phone.',
                    style: AppTextStyles.bodyMd
                        .copyWith(color: AppColors.outlineVariant),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          // Manual code entry
          if (_error == null && !_busy)
            Positioned(
              left: 0,
              right: 0,
              bottom: 96,
              child: Center(child: _buildManualEntry()),
            ),
          // Dev-only bypass: inject hardcoded session code for sim testing.
          if (kDebugMode && _error == null)
            Positioned(
              left: 32,
              right: 32,
              bottom: 72,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black.withValues(alpha: 0.45),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                    onPressed:
                        _busy ? null : () => _claim('SES/202605/0052'),
                    icon: const Icon(Icons.developer_mode, size: 16),
                    label: const Text('Dev · inject test session'),
                  ),
                ],
              ),
            ),
          // Bottom: error message + offline indicator
          if (_error != null)
            Positioned(
              left: 32,
              right: 32,
              bottom: 48,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline,
                        color: AppColors.error, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _error!,
                        style: AppTextStyles.bodyMd
                            .copyWith(color: AppColors.onErrorContainer),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _error = null),
                      child: const Text('Dismiss'),
                    ),
                  ],
                ),
              ),
            ),
          // Footer status
          Positioned(
            left: 24,
            right: 24,
            bottom: 16,
            child: SafeArea(
              top: false,
              left: false,
              right: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.wifi, size: 14, color: Colors.white54),
                      const SizedBox(width: 6),
                      Text(
                        'Synced · ${_syncTime ?? '--:--'}',
                        style: AppTextStyles.bodySm
                            .copyWith(color: Colors.white54),
                      ),
                    ],
                  ),
                  // TODO: wire to /tablet/sessions/today-count when API exists
                  Text(
                    'Today · 6 sessions completed',
                    style: AppTextStyles.bodySm
                        .copyWith(color: Colors.white54),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoomStatusPill extends StatelessWidget {
  const _RoomStatusPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: Colors.white.withValues(alpha: 0.18), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.zoneFocus,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'HINOKI · ROOM 3 · READY',
            style: AppTextStyles.labelSm.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _ScanFrame extends StatelessWidget {
  const _ScanFrame({required this.busy});
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 320,
      child: Stack(
        children: [
          // Cut-out window (clear, no scrim inside)
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: const ColoredBox(
              color: Color(0x00000000),
              child: SizedBox.expand(),
            ),
          ),
          // Border frame
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(
                color: busy ? AppColors.warning : AppColors.zoneFocus,
                width: 4,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const SizedBox.expand(),
          ),
          if (busy)
            const Center(
              child: SizedBox(
                width: 36,
                height: 36,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: AppColors.warning,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
