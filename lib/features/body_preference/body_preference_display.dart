// Ported from `ff-workspace/src/body_preference/body_preference_display.dart`.
// Read-only compact body silhouette renderer. No tap interaction.

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'zones/body_zone.dart';
import 'zones/female_zones.dart';
import 'zones/male_zones.dart';

class BodyPreferenceDisplay extends StatelessWidget {
  const BodyPreferenceDisplay({
    super.key,
    this.width,
    this.height,
    this.gender = 'male',
    this.view = 'front',
    this.focusIds = const [],
    this.avoidIds = const [],
  });

  final double? width;
  final double? height;
  final String gender; // 'male' | 'female'
  final String view; // 'front' | 'back'
  final List<String> focusIds;
  final List<String> avoidIds;

  static const _maleFrontSvg =
      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/m8ukl2ycttuy/body_male_front.svg';
  static const _maleBackSvg =
      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/x4exzqwduuee/body_male_back.svg';
  static const _femaleFrontSvg =
      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/6puj4ji0o389/body_female_front.svg';
  static const _femaleBackSvg =
      'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/f5rahth808ut/body_female_back.svg';

  @override
  Widget build(BuildContext context) {
    final v = view.toLowerCase();
    final g = gender.toLowerCase();
    final isFront = v != 'back';
    final isMale = g != 'female';

    final allZones = isMale
        ? (isFront ? makeMaleFrontZones() : makeMaleBackZones())
        : (isFront ? makeFemaleFrontZones() : makeFemaleBackZones());

    final focusSet = focusIds.toSet();
    final avoidSet = avoidIds.toSet();

    for (final z in allZones) {
      if (focusSet.contains(z.id)) {
        z.state = ZoneState.focus;
      } else if (avoidSet.contains(z.id)) {
        z.state = ZoneState.avoid;
      }
    }

    final svgUrl = isMale
        ? (isFront ? _maleFrontSvg : _maleBackSvg)
        : (isFront ? _femaleFrontSvg : _femaleBackSvg);

    // Viewbox aspect — width / height.
    final aspect = isMale
        ? (isFront ? 163.0 / 475.0 : 166.0 / 475.0)
        : (isFront ? 138.0 / 475.0 : 140.0 / 480.0);

    return SizedBox(
      width: width,
      height: height,
      child: LayoutBuilder(
        builder: (ctx, box) {
          double cW;
          double cH;
          if (box.maxWidth / box.maxHeight > aspect) {
            cH = box.maxHeight;
            cW = cH * aspect;
          } else {
            cW = box.maxWidth;
            cH = cW / aspect;
          }
          return Center(
            child: SizedBox(
              width: cW,
              height: cH,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: SvgPicture.network(
                      svgUrl,
                      fit: BoxFit.fill,
                      placeholderBuilder: (_) => const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFC4C8BC),
                          strokeWidth: 1.5,
                        ),
                      ),
                    ),
                  ),
                  CustomPaint(
                    size: Size(cW, cH),
                    painter: _DisplayZonePainter(zones: allZones),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DisplayZonePainter extends CustomPainter {
  final List<BodyZone> zones;
  const _DisplayZonePainter({required this.zones});

  static const _focusFill = Color(0x553A9E68);
  static const _focusStk = Color(0xFF3A9E68);
  static const _avoidFill = Color(0x55CC3D37);
  static const _avoidStk = Color(0xFFCC3D37);

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 1.8;

    for (final zone in zones) {
      if (zone.state == ZoneState.normal) continue;
      final path = zone.buildPath(size.width, size.height);
      if (zone.state == ZoneState.focus) {
        fillPaint.color = _focusFill;
        strokePaint.color = _focusStk;
      } else {
        fillPaint.color = _avoidFill;
        strokePaint.color = _avoidStk;
      }
      canvas.drawPath(path, fillPaint);
      canvas.drawPath(path, strokePaint);
    }
  }

  @override
  bool shouldRepaint(_DisplayZonePainter old) => old.zones != zones;
}
