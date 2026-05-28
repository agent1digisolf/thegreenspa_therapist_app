import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Standby screen — shown when tablet is paired and idle (no active session).
/// Showcases today's top-rated therapists as a marketing surface, with a
/// single CTA to begin a new customer session.
///
/// TODO(api): wire to `GET /api/tablet/top-therapists` once endpoint exists
/// (currently /api/dashboard/top-therapists requires Owner/Admin/Office role
/// so it's not callable from a device-token-authed tablet).
class StandbyScreen extends ConsumerStatefulWidget {
  const StandbyScreen({super.key});

  @override
  ConsumerState<StandbyScreen> createState() => _StandbyScreenState();
}

class _StandbyScreenState extends ConsumerState<StandbyScreen> {
  // Mock data — replace with API fetch when tablet-scoped endpoint exists.
  static const _topTherapists = <_Therapist>[
    _Therapist(
      name: 'Mei Putri',
      employeeCode: 'THR-024',
      averageRate: 4.94,
      totalSessionsToday: 6,
      tagline: 'Lightest hands · deep tissue',
    ),
    _Therapist(
      name: 'Wayan Sari',
      employeeCode: 'THR-018',
      averageRate: 4.87,
      totalSessionsToday: 5,
      tagline: 'Aromatherapy specialist',
    ),
    _Therapist(
      name: 'Made Ratna',
      employeeCode: 'THR-031',
      averageRate: 4.82,
      totalSessionsToday: 4,
      tagline: 'Hot stone · 7 yrs experience',
    ),
    _Therapist(
      name: 'Kadek Ayu',
      employeeCode: 'THR-009',
      averageRate: 4.78,
      totalSessionsToday: 5,
      tagline: 'Pregnancy massage certified',
    ),
    _Therapist(
      name: 'Nyoman Asih',
      employeeCode: 'THR-042',
      averageRate: 4.75,
      totalSessionsToday: 3,
      tagline: 'Reflexology · Balinese',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(48, 32, 48, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top row: room status pill on the right
              const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_RoomStatusPill()],
              ),
              const SizedBox(height: 32),
              // Header
              Text(
                'WHILE YOU WAIT',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.secondary),
              ),
              const SizedBox(height: 12),
              Text(
                "Meet today's top healers",
                style: AppTextStyles.displaySm,
              ),
              const SizedBox(height: 8),
              Text(
                'Rated by guests who finished a session today.',
                style: AppTextStyles.bodyMd
                    .copyWith(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: 32),
              // List
              Expanded(
                child: ListView.separated(
                  itemCount: _topTherapists.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _TherapistCard(
                    rank: i + 1,
                    therapist: _topTherapists[i],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // CTA
              SizedBox(
                height: 72,
                child: FilledButton.icon(
                  onPressed: () => context.go('/scanner'),
                  icon: const Icon(Icons.qr_code_scanner, size: 24),
                  label: const Text('Scan booking QR'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    textStyle: AppTextStyles.labelLg.copyWith(fontSize: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(36),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Therapist {
  const _Therapist({
    required this.name,
    required this.employeeCode,
    required this.averageRate,
    required this.totalSessionsToday,
    required this.tagline,
  });
  final String name;
  final String employeeCode;
  final double averageRate;
  final int totalSessionsToday;
  final String tagline;
}

class _TherapistCard extends StatelessWidget {
  const _TherapistCard({required this.rank, required this.therapist});
  final int rank;
  final _Therapist therapist;

  @override
  Widget build(BuildContext context) {
    final isFirst = rank == 1;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isFirst
            ? AppColors.primaryContainer
            : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFirst
              ? AppColors.primary.withValues(alpha: 0.3)
              : AppColors.outlineVariant,
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank badge
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isFirst ? AppColors.primary : AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$rank',
              style: AppTextStyles.labelLg.copyWith(
                color: isFirst ? AppColors.onPrimary : AppColors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Avatar circle (initials)
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Text(
              _initials(therapist.name),
              style: AppTextStyles.titleLg.copyWith(
                color: AppColors.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Name + tagline
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  therapist.name,
                  style: AppTextStyles.headlineSm,
                ),
                const SizedBox(height: 2),
                Text(
                  therapist.tagline,
                  style: AppTextStyles.bodySm
                      .copyWith(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Rating + sessions count
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 20,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    therapist.averageRate.toStringAsFixed(2),
                    style: AppTextStyles.titleLg,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${therapist.totalSessionsToday} sessions today',
                style: AppTextStyles.labelSm.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0].substring(0, 1).toUpperCase();
    return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
  }
}

class _RoomStatusPill extends StatelessWidget {
  const _RoomStatusPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            'HINOKI · ROOM 3 · READY',
            style: AppTextStyles.labelSm.copyWith(
              color: AppColors.onSuccessContainer,
            ),
          ),
        ],
      ),
    );
  }
}
