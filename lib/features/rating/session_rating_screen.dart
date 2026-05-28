import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/api/endpoints.dart';
import '../../core/state/body_preference_provider.dart';
import '../../core/state/session_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Session rating (customer-facing) — mockup 06.
/// Customer taps 1–5 stars, picks optional suggestion chips, leaves an
/// optional comment, then submits or skips. After submit the tablet routes
/// back to /scanner ready for the next guest.
class SessionRatingScreen extends ConsumerStatefulWidget {
  const SessionRatingScreen({super.key});

  @override
  ConsumerState<SessionRatingScreen> createState() =>
      _SessionRatingScreenState();
}

class _SessionRatingScreenState extends ConsumerState<SessionRatingScreen> {
  int _rating = 0;
  final Set<String> _selectedChips = <String>{};
  final TextEditingController _commentCtrl = TextEditingController();
  bool _busy = false;
  String? _error;

  static const _chips = <String>[
    'Skilled hands',
    'Calming room',
    'Perfect pressure',
    'Warm welcome',
    'Music',
    'Aroma',
    'Hot stones',
  ];

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  String _ratingLabel() {
    switch (_rating) {
      case 1:
        return 'Disappointing — we\'ll make it right next time';
      case 2:
        return 'Not quite there yet';
      case 3:
        return 'Good — thank you for the feedback';
      case 4:
        return 'Great — we\'re glad it landed';
      case 5:
        return 'Exceptional — a memory worth returning for';
      default:
        return 'Tap a star to share your experience';
    }
  }

  Future<void> _submit() async {
    if (_busy) return;
    final session = ref.read(currentSessionProvider);
    if (session == null) {
      setState(() => _error = 'No active session to rate.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final client = ref.read(apiClientProvider);
      final commentParts = <String>[
        if (_selectedChips.isNotEmpty)
          'Highlights: ${_selectedChips.join(', ')}',
        if (_commentCtrl.text.trim().isNotEmpty) _commentCtrl.text.trim(),
      ];
      final response = await client.request(
        Endpoints.rateByCode,
        'POST',
        body: <String, dynamic>{
          'sessionCode': session.sessionCode,
          'rating': _rating,
          'comment': commentParts.join('\n'),
        },
      );
      if (!response.isSuccess) {
        setState(() {
          _error = response.errorMessage ?? 'Gagal kirim rating.';
          _busy = false;
        });
        return;
      }
      ref.read(currentSessionProvider.notifier).state = null;
      ref.read(bodyPreferenceProvider.notifier).state = null;
      if (!mounted) return;
      context.go('/standby');
    } catch (e) {
      setState(() {
        _error = 'Terjadi kesalahan: $e';
        _busy = false;
      });
    }
  }

  void _skip() {
    ref.read(currentSessionProvider.notifier).state = null;
    ref.read(bodyPreferenceProvider.notifier).state = null;
    context.go('/standby');
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final memberName = session?.memberName ?? 'guest';
    final therapistFirstName =
        session?.therapistName.split(' ').firstOrNull ?? '';

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: _skip,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.successContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'SESSION COMPLETE · 00:00',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.onSuccessContainer),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'WITH GRATITUDE, MR. ${memberName.toUpperCase()}',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.secondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'How was your time\nwith us today?',
                style: AppTextStyles.displaySm,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                therapistFirstName.isEmpty
                    ? 'Your feedback travels directly to your therapist — please take a moment.'
                    : 'Your feedback travels directly to your therapist, $therapistFirstName — please take a moment.',
                style: AppTextStyles.bodyLg
                    .copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              _StarRow(
                rating: _rating,
                onTap: (r) => setState(() => _rating = r),
              ),
              const SizedBox(height: 16),
              Text(
                _ratingLabel(),
                style: AppTextStyles.bodyMd
                    .copyWith(color: AppColors.secondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Text(
                'WHAT STOOD OUT? · OPTIONAL',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final chip in _chips)
                    _Chip(
                      label: chip,
                      selected: _selectedChips.contains(chip),
                      onTap: () => setState(() {
                        if (_selectedChips.contains(chip)) {
                          _selectedChips.remove(chip);
                        } else {
                          _selectedChips.add(chip);
                        }
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                'A WORD FOR YOUR THERAPIST · OPTIONAL',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _commentCtrl,
                maxLines: 3,
                style: AppTextStyles.bodyMd,
                decoration: InputDecoration(
                  hintText:
                      '“Mei has the lightest touch on the shoulders — I left feeling completely unwound.”',
                  hintStyle: AppTextStyles.bodyMd
                      .copyWith(color: AppColors.outline),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(_error!,
                    style: AppTextStyles.bodyMd
                        .copyWith(color: AppColors.error)),
              ],
              const SizedBox(height: 32),
              Row(
                children: [
                  TextButton(
                    onPressed: _busy ? null : _skip,
                    child: const Text('Skip for now'),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: (_rating == 0 || _busy) ? null : _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 18),
                    ),
                    child: _busy
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Send with thanks'),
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

class _StarRow extends StatelessWidget {
  const _StarRow({required this.rating, required this.onTap});
  final int rating;
  final void Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 1; i <= 5; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: IconButton(
              iconSize: 56,
              onPressed: () => onTap(i),
              icon: Icon(
                i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
                color: i <= rating
                    ? AppColors.secondary
                    : AppColors.outlineVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            label,
            style: AppTextStyles.labelMd.copyWith(
              color: selected ? AppColors.onPrimary : AppColors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
