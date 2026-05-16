import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Customer's body preference captured on the body-preference screen.
/// Populated by BodyPreference._save() and read by ActiveSessionScreen.
/// Reset to null after rating submit / session end.
class BodyPreferenceData {
  const BodyPreferenceData({
    required this.gender,
    required this.focusZoneIds,
    required this.avoidZoneIds,
    required this.focusLabels,
    required this.avoidLabels,
    required this.pressure,
    this.notes,
  });

  final String gender; // 'male' | 'female'
  final List<String> focusZoneIds; // e.g. ['mf-neck', 'mf-shoulder-l']
  final List<String> avoidZoneIds;
  final List<String> focusLabels; // e.g. ['Neck', 'Left shoulder']
  final List<String> avoidLabels;
  final String pressure; // 'Light' | 'Medium' | 'Strong'
  final String? notes;
}

final bodyPreferenceProvider =
    StateProvider<BodyPreferenceData?>((ref) => null);
