import 'package:flutter/material.dart';

enum ZoneState { normal, focus, avoid }

/// Anatomical zone on the body silhouette. Shape may be a polygon (list of
/// normalized 0–1 offsets), an ellipse, or a custom path.
///
/// TODO(migration): port full implementation from
/// `thegreenspa_therapist_mobile/lib/custom_code/widgets/body_preference_male_zones.dart`
/// (the `BodyZone` class definition at the top of that file).
class BodyZone {
  BodyZone({
    required this.id,
    required this.label,
    this.points = const [],
    this.state = ZoneState.normal,
    this.isEllipse = false,
    this.ellipseCenter,
    this.ellipseRx,
    this.ellipseRy,
    this.customPath,
  });

  final String id;
  final String label;
  final List<Offset> points;
  ZoneState state;
  final bool isEllipse;
  final Offset? ellipseCenter;
  final double? ellipseRx;
  final double? ellipseRy;
  final Path Function(double w, double h)? customPath;

  Path buildPath(double w, double h) {
    if (customPath != null) return customPath!(w, h);
    final p = Path();
    if (isEllipse && ellipseCenter != null) {
      p.addOval(
        Rect.fromCenter(
          center:
              Offset(ellipseCenter!.dx * w, ellipseCenter!.dy * h),
          width: (ellipseRx ?? 0) * 2 * w,
          height: (ellipseRy ?? 0) * 2 * h,
        ),
      );
    } else if (points.isNotEmpty) {
      final scaled =
          points.map((o) => Offset(o.dx * w, o.dy * h)).toList(growable: false);
      p.moveTo(scaled.first.dx, scaled.first.dy);
      for (final pt in scaled.skip(1)) {
        p.lineTo(pt.dx, pt.dy);
      }
      p.close();
    }
    return p;
  }

  bool contains(Offset pt, double w, double h) => buildPath(w, h).contains(pt);
}
