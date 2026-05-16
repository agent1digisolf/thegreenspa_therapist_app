import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/state/body_preference_provider.dart';
import '../../core/state/session_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../body_preference/body_preference_display.dart';

/// Active session screen — landscape redesign per DESIGN.md mockup 05a/b/c.
///
/// - State machine: running ↔ paused; emergency triggers a hold-to-confirm
///   modal that completes early.
/// - Body silhouette via [BodyPreferenceDisplay] (read-only).
/// - Customer panel: focus list, avoid list, guest note, metadata.
/// - Bottom action row: 3 capsule pills (Pause / Complete / Hold-to-stop).
///
/// TODO(migration): wire to real session data + API calls (postPauseSession,
/// postResumeSession, postCompleteSession). Currently uses hard-coded
/// placeholder data and SetState only.
enum _SessionState { running, paused }

class _SessionNote {
  _SessionNote(this.text) : timestamp = DateTime.now();
  final String text;
  final DateTime timestamp;
}

const _kCustomer = 'Mr. Surya Wijaya';

class ActiveSessionScreen extends ConsumerStatefulWidget {
  const ActiveSessionScreen({super.key});

  @override
  ConsumerState<ActiveSessionScreen> createState() =>
      _ActiveSessionScreenState();
}

class _ActiveSessionScreenState extends ConsumerState<ActiveSessionScreen> {
  _SessionState _state = _SessionState.running;

  final List<_SessionNote> _notes = [];

  Timer? _ticker;
  Duration _elapsed = Duration.zero;
  Duration _holdElapsed = Duration.zero;
  Duration _totalDuration = const Duration(minutes: 90);
  bool _totalInitialized = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _ticker = Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  void _onTick(Timer t) {
    if (_state == _SessionState.running) {
      if (_elapsed < _totalDuration) {
        setState(() => _elapsed += const Duration(seconds: 1));
      }
    } else if (_state == _SessionState.paused) {
      setState(() => _holdElapsed += const Duration(seconds: 1));
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  bool get _isPaused => _state == _SessionState.paused;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final pref = ref.watch(bodyPreferenceProvider);

    // Initialize total duration once from session data
    if (!_totalInitialized) {
      if (session != null && session.serviceDuration > 0) {
        _totalDuration = Duration(minutes: session.serviceDuration);
      }
      _totalInitialized = true;
    }

    // Derive display values with fallbacks for dev-mode (provider null)
    final customerName = session?.memberName.trim().isNotEmpty == true
        ? 'Mr. ${session!.memberName}'
        : _kCustomer;
    final serviceLabel = session != null
        ? '${session.roomName.toUpperCase()} · ${session.serviceName.toUpperCase()} ${session.serviceDuration}\''
        : 'HINOKI · ROOM 3 · AROMA THERAPY 90\'';
    final focusIds = pref?.focusZoneIds ??
        const ['mf-neck', 'mf-shoulder-l', 'mf-shoulder-r'];
    final avoidIds = pref?.avoidZoneIds ?? const ['mf-arm-lu'];
    final focusLabels = pref?.focusLabels ??
        const ['Neck — right side stiff', 'Shoulders L + R', 'Lower back'];
    final avoidLabels = pref?.avoidLabels ??
        const ['Right calf — recent sprain', 'Left forearm — fresh tattoo'];
    final pressureLabel = pref?.pressure ?? 'Medium';
    final guestNote = pref?.notes;
    final gender = pref?.gender ?? 'male';

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HeaderCard(
                isPaused: _isPaused,
                elapsed: _elapsed,
                total: _totalDuration,
                holdElapsed: _holdElapsed,
                customerName: customerName,
                serviceLabel: serviceLabel,
                pressureLabel: pressureLabel,
              ),
              const SizedBox(height: 16),
              _ProgressBar(
                isPaused: _isPaused,
                fraction: _elapsed.inSeconds / _totalDuration.inSeconds,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _BodyCard(
                        label: 'FRONT',
                        view: 'front',
                        gender: gender,
                        focusIds: focusIds,
                        avoidIds: avoidIds,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _BodyCard(
                        label: 'BACK',
                        view: 'back',
                        gender: gender,
                        focusIds: focusIds,
                        avoidIds: avoidIds,
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 280,
                      child: _CustomerPanel(
                        notes: _notes,
                        focusItems: focusLabels,
                        avoidItems: avoidLabels,
                        pressureLabel: pressureLabel,
                        guestNote: guestNote,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _ActionRow(
                isPaused: _isPaused,
                onPause: () =>
                    setState(() => _state = _SessionState.paused),
                onResume: () => setState(() {
                  _state = _SessionState.running;
                  _holdElapsed = Duration.zero;
                }),
                onComplete: () => context.go('/rating'),
                onEmergency: _confirmEmergency,
                onAddNote: _addNote,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _addNote() async {
    final note = await showDialog<String>(
      context: context,
      builder: (ctx) => const _AddNoteDialog(),
    );
    if (note != null && note.trim().isNotEmpty && mounted) {
      setState(() => _notes.add(_SessionNote(note.trim())));
    }
  }

  Future<void> _confirmEmergency() async {
    final session = ref.read(currentSessionProvider);
    final customerName = session?.memberName.trim().isNotEmpty == true
        ? 'Mr. ${session!.memberName}'
        : _kCustomer;
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0x6B1A1C1A),
      builder: (ctx) => _EmergencyConfirmDialog(
        remaining: _totalDuration - _elapsed,
        customerName: customerName,
      ),
    );
    if (confirmed == true && mounted) {
      context.go('/rating');
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────────────────────────────────

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({
    required this.isPaused,
    required this.elapsed,
    required this.total,
    required this.holdElapsed,
    required this.customerName,
    required this.serviceLabel,
    required this.pressureLabel,
  });
  final bool isPaused;
  final Duration elapsed;
  final Duration total;
  final Duration holdElapsed;
  final String customerName;
  final String serviceLabel;
  final String pressureLabel;

  String _fmt(Duration d) {
    return '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final remaining = total - elapsed;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: breadcrumb + customer + pressure
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  serviceLabel,
                  style: AppTextStyles.labelSm
                      .copyWith(color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(customerName, style: AppTextStyles.headlineLg),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${pressureLabel.toLowerCase()} pressure',
                  style: AppTextStyles.bodyMd
                      .copyWith(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          // Middle: LIVE counter
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: isPaused ? AppColors.warning : AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isPaused ? 'PAUSED · TAP RESUME' : 'LIVE · COUNTING',
                    style: AppTextStyles.labelSm.copyWith(
                      color: isPaused
                          ? AppColors.warning
                          : AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                isPaused
                    ? 'On hold for ${_fmt(holdElapsed)}  clock locked'
                    : '${_fmt(elapsed)} elapsed of ${_fmt(total)}',
                style: AppTextStyles.bodySm
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(width: 24),
          // Big timer
          Text(
            _fmt(remaining),
            style: AppTextStyles.monoTimer.copyWith(
              color: isPaused ? AppColors.warning : AppColors.onSurface,
              fontSize: 72, // tuned for header cell
              height: 1.0,
            ),
          ),
          const SizedBox(width: 16),
          // Status pill
          _StatusPill(isPaused: isPaused),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.isPaused});
  final bool isPaused;

  @override
  Widget build(BuildContext context) {
    final bg = isPaused ? AppColors.warningContainer : AppColors.primary;
    final fg = isPaused ? AppColors.onWarningContainer : AppColors.onPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Text(
            isPaused ? 'SESSION PAUSED' : 'SESSION LIVE',
            style: AppTextStyles.labelSm.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// PROGRESS BAR
// ─────────────────────────────────────────────────────────────────────────

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.isPaused, required this.fraction});
  final bool isPaused;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(4),
      ),
      child: FractionallySizedBox(
        widthFactor: fraction.clamp(0.0, 1.0),
        alignment: Alignment.centerLeft,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: isPaused ? AppColors.warning : AppColors.primary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// BODY CARDS
// ─────────────────────────────────────────────────────────────────────────

class _BodyCard extends StatelessWidget {
  const _BodyCard({
    required this.label,
    required this.view,
    required this.gender,
    required this.focusIds,
    required this.avoidIds,
  });
  final String label;
  final String view;
  final String gender;
  final List<String> focusIds;
  final List<String> avoidIds;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.labelSm
                      .copyWith(color: AppColors.onSurfaceVariant),
                ),
              ),
              Text(
                '● ${focusIds.length} FOCUS · ● ${avoidIds.length} AVOID',
                style:
                    AppTextStyles.labelSm.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BodyPreferenceDisplay(
              gender: gender,
              view: view,
              focusIds: focusIds,
              avoidIds: avoidIds,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// CUSTOMER PANEL
// ─────────────────────────────────────────────────────────────────────────

class _CustomerPanel extends StatelessWidget {
  const _CustomerPanel({
    required this.notes,
    required this.focusItems,
    required this.avoidItems,
    required this.pressureLabel,
    required this.guestNote,
  });
  final List<_SessionNote> notes;
  final List<String> focusItems;
  final List<String> avoidItems;
  final String pressureLabel;
  final String? guestNote;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PanelBlock(
            title: 'FOCUS · WORK HERE',
            titleColor: AppColors.primary,
            background: AppColors.primaryContainer,
            items: focusItems,
            dotColor: AppColors.primary,
          ),
          const SizedBox(height: 16),
          _PanelBlock(
            title: 'AVOID · DO NOT TOUCH',
            titleColor: AppColors.error,
            background: AppColors.errorContainer,
            items: avoidItems,
            dotColor: AppColors.error,
          ),
          if (guestNote != null && guestNote!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GUEST NOTE',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '"$guestNote"',
                    style: AppTextStyles.bodySm.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          _MetaRow(label: 'Pressure', value: pressureLabel),
          const SizedBox(height: 4),
          const _MetaRow(label: 'Oil', value: 'Lemongrass & sandalwood'),
          const SizedBox(height: 4),
          const _MetaRow(label: 'Visit', value: '4th · since 2024'),
          if (notes.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('SESSION NOTES',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 8),
            for (final n in notes) ...[
              Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: AppColors.outlineVariant, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_fmtTime(n.timestamp),
                        style: AppTextStyles.labelSm
                            .copyWith(color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 4),
                    Text(n.text, style: AppTextStyles.bodySm),
                  ],
                ),
              ),
            ],
          ],
        ],
        ),
      ),
    );
  }
}

class _PanelBlock extends StatelessWidget {
  const _PanelBlock({
    required this.title,
    required this.titleColor,
    required this.background,
    required this.items,
    required this.dotColor,
  });
  final String title;
  final Color titleColor;
  final Color background;
  final List<String> items;
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.labelSm.copyWith(color: titleColor)),
          const SizedBox(height: 8),
          for (final item in items) ...[
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration:
                      BoxDecoration(color: dotColor, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(item, style: AppTextStyles.bodySm),
                ),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodySm
                .copyWith(color: AppColors.onSurfaceVariant),
          ),
        ),
        Text(value, style: AppTextStyles.labelSm),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// ACTION ROW
// ─────────────────────────────────────────────────────────────────────────

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.isPaused,
    required this.onPause,
    required this.onResume,
    required this.onComplete,
    required this.onEmergency,
    required this.onAddNote,
  });

  final bool isPaused;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onComplete;
  final VoidCallback onEmergency;
  final VoidCallback onAddNote;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _CapsuleButton(
            label: isPaused ? 'Add a note' : 'Pause',
            icon: isPaused ? Icons.edit_note : Icons.pause,
            background: AppColors.primaryContainer,
            foreground: AppColors.primary,
            onTap: isPaused ? onAddNote : onPause,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _CapsuleButton(
            label: isPaused ? 'Resume session' : 'Complete session',
            icon: isPaused ? Icons.play_arrow : Icons.check,
            background: AppColors.primary,
            foreground: AppColors.onPrimary,
            onTap: isPaused ? onResume : onComplete,
            elevated: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _CapsuleButton(
            label: isPaused ? 'End early' : 'Hold to stop',
            icon: Icons.stop,
            background: AppColors.errorContainer,
            foreground: AppColors.error,
            onTap: onEmergency,
          ),
        ),
      ],
    );
  }
}

class _CapsuleButton extends StatelessWidget {
  const _CapsuleButton({
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.elevated = false,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(28),
      elevation: elevated ? 2 : 0,
      shadowColor: const Color(0x14000000),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: foreground),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.labelLg.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// EMERGENCY CONFIRM DIALOG
// ─────────────────────────────────────────────────────────────────────────

class _EmergencyConfirmDialog extends StatefulWidget {
  const _EmergencyConfirmDialog({
    required this.remaining,
    required this.customerName,
  });
  final Duration remaining;
  final String customerName;

  @override
  State<_EmergencyConfirmDialog> createState() =>
      _EmergencyConfirmDialogState();
}

class _EmergencyConfirmDialogState extends State<_EmergencyConfirmDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _holdCtrl;
  static const _holdDuration = Duration(milliseconds: 1500);

  @override
  void initState() {
    super.initState();
    _holdCtrl = AnimationController(vsync: this, duration: _holdDuration);
    _holdCtrl.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.of(context).pop(true);
      }
    });
  }

  @override
  void dispose() {
    _holdCtrl.dispose();
    super.dispose();
  }

  void _startHold() => _holdCtrl.forward();
  void _cancelHold() => _holdCtrl.reverse();

  String _fmtDuration(Duration d) =>
      '${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final remainingText = _fmtDuration(widget.remaining);
    return Dialog(
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: warning icon + caps label (red tint)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: AppColors.errorContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      size: 20,
                      color: AppColors.error,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'HOLD-TO-CONFIRM · 1.5 SECONDS',
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Title
              Text(
                'End the session early?',
                style: AppTextStyles.headlineLg.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              // Body — RichText with bold remaining time
              RichText(
                text: TextSpan(
                  style: AppTextStyles.bodyMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  children: [
                    const TextSpan(text: 'The timer will stop at '),
                    TextSpan(
                      text: remainingText,
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const TextSpan(text: ' remaining. '),
                    TextSpan(text: widget.customerName),
                    const TextSpan(
                      text: ' will see a softer feedback prompt. '
                          "You'll be asked to note the reason after.",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Hold-to-confirm button (solid red bg, lighter red fill)
              GestureDetector(
                onTapDown: (_) => _startHold(),
                onTapUp: (_) => _cancelHold(),
                onTapCancel: _cancelHold,
                child: AnimatedBuilder(
                  animation: _holdCtrl,
                  builder: (_, __) {
                    return Stack(
                      children: [
                        // Layer 0: solid error background
                        Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.error,
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        // Layer 1: lighter red fill sweep
                        ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: FractionallySizedBox(
                            widthFactor: _holdCtrl.value,
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 56,
                              color: AppColors.error.withValues(alpha: 0.45),
                            ),
                          ),
                        ),
                        // Layer 2: icon + countdown text
                        SizedBox(
                          height: 56,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.stop,
                                  size: 18,
                                  color: AppColors.onError,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Hold to end · '
                                  '${(_holdDuration.inMilliseconds * (1 - _holdCtrl.value) / 1000).toStringAsFixed(1)} s',
                                  style: AppTextStyles.labelLg.copyWith(
                                    color: AppColors.onError,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              // Release to cancel
              Center(
                child: Text(
                  'RELEASE TO CANCEL',
                  style: AppTextStyles.labelSm.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Bottom button row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.onSurfaceVariant,
                    ),
                    child: const Text('Cancel'),
                  ),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.errorContainer,
                      foregroundColor: AppColors.error,
                    ),
                    child: const Text("I'll note the reason next"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// ADD NOTE DIALOG
// ─────────────────────────────────────────────────────────────────────────

class _AddNoteDialog extends StatefulWidget {
  const _AddNoteDialog();

  @override
  State<_AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<_AddNoteDialog> {
  String _value = '';
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.edit_note,
                      color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Text('Quick note for the room',
                      style: AppTextStyles.headlineMd),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Saved to the session log. Receptionist will see it.',
                style: AppTextStyles.bodySm
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                autofocus: true,
                maxLines: 4,
                minLines: 3,
                decoration: InputDecoration(
                  hintText:
                      'What should the room know about this session?',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onChanged: (v) => setState(() => _value = v),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(null),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    onPressed: _value.trim().isEmpty
                        ? null
                        : () => Navigator.of(context).pop(_value),
                    icon: const Icon(Icons.check, size: 18),
                    label: const Text('Save note'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _fmtTime(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
