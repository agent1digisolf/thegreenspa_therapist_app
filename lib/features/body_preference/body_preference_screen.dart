// Ported from FF widget `body_preference.dart` (mobile-therapist-002 split).
// Interactive body silhouette + focus/avoid zone picker + pressure pills +
// notes. Replaces the FF `BodyPreference` page entirely (this is now a
// screen rather than an embedded widget).

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/state/body_preference_provider.dart';
import 'zones/body_zone.dart';
import 'zones/female_zones.dart';
import 'zones/male_zones.dart';

// ═══════════════════════════════════════════════════════════
// ENUMS
// ═══════════════════════════════════════════════════════════

enum _TouchMode { focus, avoid, clear }

enum _BodyView { front, back }

enum _Gender { male, female }

// ═══════════════════════════════════════════════════════════
// SVG VIEWBOX CONFIG
// ═══════════════════════════════════════════════════════════

class _SvgViewBox {
  final double x, y, w, h;
  const _SvgViewBox(this.x, this.y, this.w, this.h);
}

const _vbMaleFront = _SvgViewBox(60, 15, 163, 475);
const _vbMaleBack = _SvgViewBox(265, 15, 166, 475);
const _vbFemaleFront = _SvgViewBox(84, 15, 138, 475);
const _vbFemaleBack = _SvgViewBox(286, 10, 140, 480);

// ═══════════════════════════════════════════════════════════
// BODY OUTLINE CLIP PATHS (normalised 0–1 per viewbox)

// ═══════════════════════════════════════════════════════════

const _outlineMaleFront = <Offset>[
  // Mengikuti batas luar dari ujung kepala searah jarum jam
  Offset(0.503, 0.005), // Puncak Kepala
  Offset(0.647, 0.061), // Kanan Kepala
  Offset(0.582, 0.117), // Kanan Bawah Kepala
  Offset(0.596, 0.114), // Leher Kanan
  Offset(0.632, 0.164), // Pangkal Bahu Kanan (Layar)
  Offset(0.771, 0.125), // Puncak Bahu Kiri
  Offset(0.890, 0.168), // Ujung Luar Bahu Kiri
  Offset(0.975, 0.341), // Lengan Atas Kiri Luar
  Offset(0.972, 0.342), // Lengan Bawah Kiri Atas Luar
  Offset(0.957, 0.476), // Lengan Bawah Kiri Bawah Luar
  Offset(0.871, 0.476), // Lengan Bawah Kiri Dalam
  Offset(0.810, 0.410), // Pinggul Kiri Atas
  Offset(0.785, 0.478), // Paha Kiri Luar Atas
  Offset(0.785, 0.719), // Paha Kiri Luar Bawah
  Offset(0.787, 0.718), // Betis Kiri Luar Atas
  Offset(0.742, 0.911), // Betis Kiri Luar Bawah
  Offset(0.908, 0.996), // Kaki Kiri Ujung Luar
  Offset(0.591, 0.996), // Kaki Kiri Ujung Dalam
  Offset(0.497, 0.719), // Selangkangan
  Offset(0.397, 0.996), // Kaki Kanan Ujung Dalam
  Offset(0.080, 0.996), // Kaki Kanan Ujung Luar
  Offset(0.248, 0.908), // Betis Kanan Luar Bawah
  Offset(0.196, 0.719), // Betis Kanan Luar Atas
  Offset(0.196, 0.718), // Paha Kanan Luar Bawah
  Offset(0.196, 0.477), // Paha Kanan Luar Atas
  Offset(0.117, 0.476), // Lengan Bawah Kanan Dalam
  Offset(0.031, 0.476), // Lengan Bawah Kanan Bawah Luar
  Offset(0.015, 0.342), // Lengan Bawah Kanan Atas Luar
  Offset(0.012, 0.341), // Lengan Atas Kanan Luar
  Offset(0.098, 0.168), // Ujung Luar Bahu Kanan
  Offset(0.217, 0.125), // Puncak Bahu Kanan
  Offset(0.350, 0.164), // Pangkal Bahu Kiri (Layar)
  Offset(0.385, 0.114), // Leher Kiri
  Offset(0.424, 0.117), // Kiri Bawah Kepala
  Offset(0.359, 0.061), // Kiri Kepala
];

const _outlineMaleBack = <Offset>[
  Offset(0.500, 0.001),
  Offset(0.643, 0.057),
  Offset(0.579, 0.113),
  Offset(0.591, 0.114),
  Offset(0.707, 0.165),
  Offset(0.774, 0.121),
  Offset(0.884, 0.165),
  Offset(0.981, 0.338),
  Offset(0.969, 0.345),
  Offset(0.975, 0.395),
  Offset(0.957, 0.471),
  Offset(0.871, 0.471),
  Offset(0.810, 0.408),
  Offset(0.810, 0.465),
  Offset(0.884, 0.465),
  Offset(0.945, 0.570),
  Offset(0.853, 0.718),
  Offset(0.826, 0.718),
  Offset(0.865, 0.792),
  Offset(0.798, 0.910),
  Offset(0.847, 0.910),
  Offset(0.847, 0.995),
  Offset(0.640, 0.995),
  Offset(0.682, 0.932),
  Offset(0.621, 0.910),
  Offset(0.621, 0.718),
  Offset(0.621, 0.465),
  Offset(0.365, 0.465),
  Offset(0.365, 0.718),
  Offset(0.365, 0.910),
  Offset(0.301, 0.932),
  Offset(0.341, 0.995),
  Offset(0.143, 0.995),
  Offset(0.143, 0.910),
  Offset(0.193, 0.910),
  Offset(0.126, 0.792),
  Offset(0.167, 0.718),
  Offset(0.141, 0.718),
  Offset(0.053, 0.570),
  Offset(0.107, 0.465),
  Offset(0.176, 0.465),
  Offset(0.176, 0.408),
  Offset(0.116, 0.471),
  Offset(0.030, 0.471),
  Offset(0.015, 0.395),
  Offset(0.021, 0.345),
  Offset(0.006, 0.338),
  Offset(0.097, 0.165),
  Offset(0.213, 0.121),
  Offset(0.347, 0.165),
  Offset(0.382, 0.114),
  Offset(0.421, 0.113),
  Offset(0.359, 0.057),
];

const _outlineFemaleFront = <Offset>[
  Offset(0.507, 0.020), // Puncak Kepala
  Offset(0.670, 0.071), // Sisi Kanan Kepala
  Offset(0.873, 0.200), // Ujung Bahu Kiri
  Offset(0.942, 0.355), // Lengan Atas Kiri Luar
  Offset(0.989, 0.400), // Lengan Bawah Kiri Luar
  Offset(0.829, 0.450), // Pinggul Kiri
  Offset(0.840, 0.488), // Paha Kiri Luar
  Offset(0.739, 0.717), // Betis Kiri Luar
  Offset(0.840, 0.993), // Kaki Kiri Ujung Luar
  Offset(0.561, 0.930), // Kaki Kiri Dalam
  Offset(0.514, 0.526), // Selangkangan
  Offset(0.445, 0.930), // Kaki Kanan Dalam
  Offset(0.166, 0.993), // Kaki Kanan Ujung Luar
  Offset(0.257, 0.717), // Betis Kanan Luar
  Offset(0.163, 0.488), // Paha Kanan Luar
  Offset(0.173, 0.450), // Pinggul Kanan
  Offset(0.010, 0.400), // Lengan Bawah Kanan Luar
  Offset(0.054, 0.355), // Lengan Atas Kanan Luar
  Offset(0.123, 0.200), // Ujung Bahu Kanan
  Offset(0.344, 0.071), // Sisi Kiri Kepala
];

const _outlineFemaleBack = <Offset>[
  // Outline ini digunakan sebagai referensi bounding box
  Offset(0.503, 0.032), // Puncak Kepala
  Offset(0.653, 0.076), // Kanan Kepala
  Offset(0.867, 0.208), // Bahu Kanan (Layar Kanan)
  Offset(0.935, 0.364), // Lengan Atas Kanan
  Offset(0.985, 0.405), // Lengan Bawah Kanan
  Offset(0.835, 0.456), // Pinggul Kanan
  Offset(0.835, 0.495), // Paha Kanan
  Offset(0.742, 0.718), // Betis Kanan
  Offset(0.835, 0.995), // Kaki Kanan Luar
  Offset(0.564, 0.941), // Kaki Kanan Dalam
  Offset(0.514, 0.527), // Selangkangan
  Offset(0.442, 0.941), // Kaki Kiri Dalam
  Offset(0.171, 0.995), // Kaki Kiri Luar
  Offset(0.264, 0.718), // Betis Kiri
  Offset(0.171, 0.495), // Paha Kiri
  Offset(0.171, 0.456), // Pinggul Kiri
  Offset(0.014, 0.402), // Lengan Bawah Kiri
  Offset(0.071, 0.364), // Lengan Atas Kiri
  Offset(0.139, 0.208), // Bahu Kiri
  Offset(0.353, 0.076), // Kiri Kepala
];

// ═══════════════════════════════════════════════════════════
// ZONE MODEL
// ═══════════════════════════════════════════════════════════

const _cBg = Color(0xFFF8F7F2); // surface
const _cSurface = Color(0xFFFFFFFF); // surface-container-lowest
const _cBorder = Color(0xFFC4C8BC); // outline-variant
const _cText = Color(0xFF1A1C1A); // on-surface
const _cTextSub = Color(0xFF44483F); // on-surface-variant
const _cTextMuted = Color(0xFF757871); // outline
const _cAccent = Color(0xFF3F6B53); // primary
const _cAccentLite = Color(0xFFC0EAD3); // primary-container
const _cFocus = Color(0xFF3A9E68);
const _cFocusLite = Color(0xFFE4F5EC);
const _cAvoid = Color(0xFFCC3D37);
const _cAvoidLite = Color(0xFFFAEBEA);
const _cCanvas = Color(0xFF2F312D); // inverse-surface

// ═══════════════════════════════════════════════════════════
// MAIN WIDGET

// ═══════════════════════════════════════════════════════════
// MAIN WIDGET (ported from FF custom widget)
// ═══════════════════════════════════════════════════════════

class BodyPreference extends StatefulWidget {
  const BodyPreference({
    super.key,
    this.width,
    this.height,
    this.memberName,
    this.onSaved,
  });

  final double? width;
  final double? height;
  final String? memberName;
  final Future<dynamic> Function(BodyPreferenceData data)? onSaved;

  @override
  State<BodyPreference> createState() => _BodyPreferenceState();
}

class _BodyPreferenceState extends State<BodyPreference>
    with SingleTickerProviderStateMixin {
  _TouchMode _mode = _TouchMode.focus;
  _BodyView _view = _BodyView.front;
  _Gender _gender = _Gender.male;
  int _pressureIdx = 1;
  String? _tooltipText;
  bool _isSaving = false;

  final TextEditingController _notesCtrl = TextEditingController();
  late AnimationController _pulse;

  late final List<BodyZone> _mfZones = makeMaleFrontZones();
  late final List<BodyZone> _mbZones = makeMaleBackZones();
  late final List<BodyZone> _ffZones = makeFemaleFrontZones();
  late final List<BodyZone> _fbZones = makeFemaleBackZones();

  // ── helpers ─────────────────────────────────────────────

  _SvgViewBox get _vb {
    if (_gender == _Gender.male)
      return _view == _BodyView.front ? _vbMaleFront : _vbMaleBack;
    return _view == _BodyView.front ? _vbFemaleFront : _vbFemaleBack;
  }

  String get _svgUrl {
    if (_gender == _Gender.male) {
      return _view == _BodyView.front
          ? 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/m8ukl2ycttuy/body_male_front.svg'
          : 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/x4exzqwduuee/body_male_back.svg';
    }
    return _view == _BodyView.front
        ? 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/6puj4ji0o389/body_female_front.svg'
        : 'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/the-green-spa-terapis-ygo28b/assets/f5rahth808ut/body_female_back.svg';
  }

  List<BodyZone> get _zones {
    if (_gender == _Gender.male)
      return _view == _BodyView.front ? _mfZones : _mbZones;
    return _view == _BodyView.front ? _ffZones : _fbZones;
  }

  List<Offset> get _outline {
    if (_gender == _Gender.male)
      return _view == _BodyView.front ? _outlineMaleFront : _outlineMaleBack;
    return _view == _BodyView.front ? _outlineFemaleFront : _outlineFemaleBack;
  }

  List<BodyZone> get _all =>
      [..._mfZones, ..._mbZones, ..._ffZones, ..._fbZones];
  List<BodyZone> get _focusZones =>
      _all.where((z) => z.state == ZoneState.focus).toList();
  List<BodyZone> get _avoidZones =>
      _all.where((z) => z.state == ZoneState.avoid).toList();

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    _pulse.dispose();
    super.dispose();
  }

  // ── tap ─────────────────────────────────────────────────

  void _onTap(TapDownDetails d, double w, double h) {
    for (final zone in _zones.reversed) {
      if (!zone.contains(d.localPosition, w, h)) continue;
      setState(() {
        if (_mode == _TouchMode.clear) {
          zone.state = ZoneState.normal;
          _tooltipText = null;
        } else if (_mode == _TouchMode.focus) {
          zone.state = zone.state == ZoneState.focus
              ? ZoneState.normal
              : ZoneState.focus;
          _tooltipText =
              zone.state == ZoneState.focus ? '✓ ${zone.label}' : null;
        } else {
          zone.state = zone.state == ZoneState.avoid
              ? ZoneState.normal
              : ZoneState.avoid;
          _tooltipText =
              zone.state == ZoneState.avoid ? '⊘ ${zone.label}' : null;
        }
      });
      if (_tooltipText != null) {
        Future.delayed(const Duration(milliseconds: 1600), () {
          if (mounted) setState(() => _tooltipText = null);
        });
      }
      return;
    }
  }

  // ── save ────────────────────────────────────────────────

  Future<void> _save() async {
    if (widget.onSaved == null) return;
    setState(() => _isSaving = true);

    try {
      final pressure = switch (_pressureIdx) {
        0 => 'Light',
        1 => 'Medium',
        2 => 'Strong',
        3 => 'Extra',
        _ => 'Medium',
      };

      final data = BodyPreferenceData(
        gender: _gender.name,
        focusZoneIds: _focusZones.map((z) => z.id).toList(),
        avoidZoneIds: _avoidZones.map((z) => z.id).toList(),
        focusLabels: _focusZones.map((z) => z.label).toList(),
        avoidLabels: _avoidZones.map((z) => z.label).toList(),
        pressure: pressure,
        notes:
            _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      );

      debugPrint('[BodyPreference] Saving: gender=${data.gender}, '
          'focus=${data.focusLabels}, avoid=${data.avoidLabels}, '
          'pressure=${data.pressure}');

      await widget.onSaved!(data);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  // ════════════════════════════════════════════════════════
  // BUILD & LAYOUTING
  // ════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final w = widget.width ?? MediaQuery.of(context).size.width;
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? double.infinity,
      color: _cBg,
      child: w < 600 ? _narrow() : _wide(),
    );
  }

  // ── Layout Mobile (Narrow) ───────────────────────────────
  Widget _narrow() => Column(
        children: [
          _header(),
          _flipBar(),
          _modeBar(),
          // Canvas akan memakan sisa ruang utama
          Expanded(flex: 6, child: _canvas()),
          // Sheet akan membesar seperlunya, maksimal 4/10 bagian layar
          Flexible(flex: 4, child: _sheet()),
        ],
      );

  // ── Layout Tablet/Web (Wide) ─────────────────────────────
  Widget _wide() => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              children: [
                _header(),
                _flipBar(),
                _modeBar(),
                Expanded(child: _canvas()),
              ],
            ),
          ),
          // Sidebar lebar tetap, menggunakan ulang UI _sheet
          Container(
            width: 320,
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: _cBorder, width: 1)),
            ),
            child: _sheet(),
          ),
        ],
      );

  // ════════════════════════════════════════════════════════
  // COMPONENTS
  // ════════════════════════════════════════════════════════

  // ── Header ───────────────────────────────────────────────
  Widget _header() => Container(
        color: _cSurface,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
        child: Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Body Preferences',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: _cText,
                    letterSpacing: -0.4)),
            if (widget.memberName != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(widget.memberName!,
                    style: const TextStyle(fontSize: 12, color: _cTextSub)),
              ),
          ]),
          const Spacer(),
          _legend(),
        ]),
      );

  Widget _legend() => Row(children: [
        _dot(_cFocus),
        const SizedBox(width: 5),
        const Text('Focus',
            style: TextStyle(
                fontSize: 11, color: _cTextSub, fontWeight: FontWeight.w500)),
        const SizedBox(width: 14),
        _dot(_cAvoid),
        const SizedBox(width: 5),
        const Text('Avoid',
            style: TextStyle(
                fontSize: 11, color: _cTextSub, fontWeight: FontWeight.w500)),
      ]);

  Widget _dot(Color c) => Container(
        width: 9,
        height: 9,
        decoration:
            BoxDecoration(color: c, borderRadius: BorderRadius.circular(3)),
      );

  // ── Flip / Gender Toggle ─────────────────────────────────
  Widget _flipBar() => Container(
        color: _cSurface,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Row(children: [
          _segGroup([
            _seg('Male', _gender == _Gender.male,
                () => setState(() => _gender = _Gender.male)),
            _seg('Female', _gender == _Gender.female,
                () => setState(() => _gender = _Gender.female)),
          ]),
          const SizedBox(width: 10),
          Container(width: 1, height: 26, color: _cBorder),
          const SizedBox(width: 10),
          _segGroup([
            _seg('Front', _view == _BodyView.front,
                () => setState(() => _view = _BodyView.front)),
            _seg('Back', _view == _BodyView.back,
                () => setState(() => _view = _BodyView.back)),
          ]),
        ]),
      );

  Widget _segGroup(List<Widget> children) => Container(
        decoration: BoxDecoration(
          color: _cBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _cBorder),
        ),
        child: Row(children: children),
      );

  Widget _seg(String label, bool active, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(
            color: active ? _cAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : _cTextSub,
              )),
        ),
      );

  // ── Mode Bar ─────────────────────────────────────────────
  Widget _modeBar() => Container(
        color: _cSurface,
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Row(children: [
          _modeChip('Focus', _TouchMode.focus, Icons.radio_button_checked,
              _cFocus, _cFocusLite),
          const SizedBox(width: 8),
          _modeChip(
              'Avoid', _TouchMode.avoid, Icons.block, _cAvoid, _cAvoidLite),
          const SizedBox(width: 8),
          _modeChip('Clear', _TouchMode.clear, Icons.close, _cTextSub, _cBg),
        ]),
      );

  Widget _modeChip(
      String label, _TouchMode mode, IconData icon, Color color, Color bg) {
    final active = _mode == mode;
    return GestureDetector(
      onTap: () => setState(() => _mode = mode),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? color : bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: active ? color : _cBorder, width: active ? 0 : 1),
          boxShadow: active
              ? [
                  BoxShadow(
                      color: color.withValues(alpha: .3),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ]
              : [],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 12, color: active ? Colors.white : color),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : color,
              )),
        ]),
      ),
    );
  }

  // ── Canvas Area ──────────────────────────────────────────
  Widget _canvas() => Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _cCanvas,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: .25),
                blurRadius: 24,
                offset: const Offset(0, 8)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LayoutBuilder(builder: (ctx, box) {
            final vb = _vb;
            final aspect = vb.w / vb.h;
            double cW, cH;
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
                child: Stack(children: [
                  Positioned.fill(
                    child: SvgPicture.network(
                      _svgUrl,
                      fit: BoxFit.fill,
                      placeholderBuilder: (_) => const Center(
                        child: CircularProgressIndicator(
                            color: Colors.white24, strokeWidth: 1.5),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTapDown: (d) => _onTap(d, cW, cH),
                    child: CustomPaint(
                      size: Size(cW, cH),
                      painter: _ZonePainter(zones: _zones, outline: _outline),
                    ),
                  ),
                  if (_tooltipText != null)
                    Positioned(
                      bottom: 14,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: AnimatedOpacity(
                          opacity: _tooltipText != null ? 1 : 0,
                          duration: const Duration(milliseconds: 200),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withValues(alpha: .15),
                                    blurRadius: 16,
                                    offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Text(_tooltipText!,
                                style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: _cText)),
                          ),
                        ),
                      ),
                    ),
                ]),
              ),
            );
          }),
        ),
      );

  // ── Sheet Area (Scrollable & Dynamic) ────────────────────
  Widget _sheet() => Container(
        decoration: const BoxDecoration(
          color: _cSurface,
          border: Border(top: BorderSide(color: _cBorder)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Kunci 1: Shrink-wrap konten
          children: [
            Flexible(
              // Kunci 2: Bisa mengecil jika isinya sedikit, tapi tertahan jika mentok parent
              child: SingleChildScrollView(
                // Kunci 3: Aktifkan scroll jika overflow
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _pressureSection(),
                    const SizedBox(height: 16),
                    _divider(),
                    const SizedBox(height: 16),
                    _zonesSection(),
                    const SizedBox(height: 16),
                    _divider(),
                    const SizedBox(height: 16),
                    _notesSection(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            _saveBtn(), // Terkunci rapi di bawah area scroll
          ],
        ),
      );

  // ── Pressure ─────────────────────────────────────────────

  Widget _pressureSection() {
    const labels = ['Light', 'Medium', 'Strong', 'Extra'];
    const icons = [
      Icons.air,
      Icons.pan_tool_outlined,
      Icons.fitness_center,
      Icons.local_fire_department,
    ];
    const descs = [
      'Gentle & relaxing',
      'Balanced',
      'Deep & intense',
      'Firmest pressure',
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionLabel('PRESSURE'),
      const SizedBox(height: 10),
      Row(
          children: List.generate(4, (i) {
        final active = i == _pressureIdx;
        return Expanded(
            child: GestureDetector(
          onTap: () => setState(() => _pressureIdx = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: active ? _cAccentLite : _cBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: active ? _cAccent : _cBorder,
                width: active ? 1.5 : 1,
              ),
            ),
            child: Column(children: [
              Icon(icons[i], size: 20, color: active ? _cAccent : _cTextSub),
              const SizedBox(height: 5),
              Text(labels[i],
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: active ? _cAccent : _cTextSub)),
              const SizedBox(height: 2),
              Text(descs[i],
                  style: const TextStyle(fontSize: 9, color: _cTextMuted),
                  textAlign: TextAlign.center),
            ]),
          ),
        ));
      })),
    ]);
  }

  // ── Zones ────────────────────────────────────────────────

  Widget _zonesSection() =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _sectionLabel('SELECTED ZONES'),
        const SizedBox(height: 10),
        if (_focusZones.isEmpty && _avoidZones.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: _cBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _cBorder),
            ),
            child: Row(children: const [
              Icon(Icons.touch_app_outlined, size: 16, color: _cTextMuted),
              SizedBox(width: 8),
              Expanded(
                  child: Text('Tap a body zone to select',
                      style: TextStyle(fontSize: 11, color: _cTextMuted))),
            ]),
          )
        else
          Wrap(spacing: 6, runSpacing: 6, children: [
            ..._focusZones.map((z) => _zonePill(z, _cFocus, _cFocusLite)),
            ..._avoidZones.map((z) => _zonePill(z, _cAvoid, _cAvoidLite)),
          ]),
      ]);

  Widget _zonePill(BodyZone zone, Color color, Color bg) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.fromLTRB(10, 5, 6, 5),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: .3)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(zone.label,
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600, color: color)),
          const SizedBox(width: 5),
          GestureDetector(
            onTap: () => setState(() => zone.state = ZoneState.normal),
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                  color: color.withValues(alpha: .12), shape: BoxShape.circle),
              child: Icon(Icons.close, size: 9, color: color),
            ),
          ),
        ]),
      );

  // ── Notes (catatan untuk therapist) ──────────────────────

  Widget _notesSection() =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _sectionLabel('NOTES TO YOUR THERAPIST · OPTIONAL'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: _cBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _cBorder),
          ),
          child: TextField(
            controller: _notesCtrl,
            maxLines: 3,
            minLines: 2,
            style: const TextStyle(fontSize: 13, color: _cText),
            decoration: const InputDecoration.collapsed(
              hintText: 'Slept badly — neck very stiff on the right side…',
              hintStyle: TextStyle(color: _cTextMuted, fontSize: 13),
            ),
          ),
        ),
      ]);

  // ── Clear all (reset zones + pressure + notes) ───────────

  void _clearAll() {
    setState(() {
      for (final z in _all) {
        z.state = ZoneState.normal;
      }
      _notesCtrl.clear();
      _pressureIdx = 1; // reset to Medium
      _tooltipText = null;
    });
  }

  // ── Save row (Clear all + Save) ──────────────────────────

  Widget _saveBtn() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextButton(
            onPressed: _isSaving ? null : _clearAll,
            style: TextButton.styleFrom(
              foregroundColor: _cTextSub,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: const Text(
              'Clear all',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          AnimatedOpacity(
            opacity: _isSaving ? .6 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: _cAccent,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28)),
                elevation: 0,
              ),
              child: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Save & begin treatment',
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 16),
                      ]),
            ),
          ),
        ],
      );

  // ── Utils ────────────────────────────────────────────────

  Widget _divider() => const Divider(color: Color(0xFFE6E5DE), height: 1); // surface-container-high

  Widget _sectionLabel(String t) => Text(t,
      style: const TextStyle(
          fontSize: 10,
          letterSpacing: 1.6,
          fontWeight: FontWeight.w700,
          color: _cTextMuted));
}

// ═══════════════════════════════════════════════════════════
// ZONE PAINTER (VERSI BERSIH - TANPA CLIPPING MASK)
// ═══════════════════════════════════════════════════════════


class _ZonePainter extends CustomPainter {
  final List<BodyZone> zones;
  final List<Offset>
      outline; // Biarkan variabel ini ada agar tidak error parameter

  const _ZonePainter({required this.zones, required this.outline});

  static const _focusFill = Color(0x553A9E68);
  static const _focusStk = Color(0xFF3A9E68);
  static const _avoidFill = Color(0x55CC3D37);
  static const _avoidStk = Color(0xFFCC3D37);
  static const _normFill = Color(0x10FFFFFF);
  static const _normStk = Color(0x35FFFFFF);

  @override
  void paint(Canvas canvas, Size size) {
    // 🌟 DI SINI KUNCI PERBAIKANNYA!
    // Blok kode canvas.clipPath() beserta outlinePath TELAH DIHAPUS TOTAL.
    // Jadi kanvas tidak akan menggunting (memotong) gambar Anda lagi.

    _drawZones(canvas, size);
    _drawLabels(canvas, size);
  }

  void _drawZones(Canvas canvas, Size size) {
    // Optimasi: Paint ditaruh di luar loop agar rendering lebih lancar (60fps)
    final fillPaint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;

    for (final zone in zones) {
      final path = zone.buildPath(size.width, size.height);

      switch (zone.state) {
        case ZoneState.focus:
          fillPaint.color = _focusFill;
          strokePaint.color = _focusStk;
          strokePaint.strokeWidth = 1.8;
          break;
        case ZoneState.avoid:
          fillPaint.color = _avoidFill;
          strokePaint.color = _avoidStk;
          strokePaint.strokeWidth = 1.8;
          break;
        case ZoneState.normal:
          fillPaint.color = _normFill;
          strokePaint.color = _normStk;
          strokePaint.strokeWidth = 0.6;
          break;
      }

      canvas.drawPath(path, fillPaint);
      canvas.drawPath(path, strokePaint);
    }
  }

  void _drawLabels(Canvas canvas, Size size) {
    for (final zone in zones) {
      if (zone.state == ZoneState.normal) continue;

      Offset centre;
      if (zone.isEllipse && zone.ellipseCenter != null) {
        centre = Offset(zone.ellipseCenter!.dx * size.width,
            zone.ellipseCenter!.dy * size.height);
      } else if (zone.points.isNotEmpty) {
        double sx = 0, sy = 0;
        for (final p in zone.points) {
          sx += p.dx;
          sy += p.dy;
        }
        centre = Offset(sx / zone.points.length * size.width,
            sy / zone.points.length * size.height);
      } else {
        continue;
      }

      final color = zone.state == ZoneState.focus ? _focusStk : _avoidStk;
      final raw = zone.label
          .replaceAll(' Kanan', '\nKanan')
          .replaceAll(' Kiri', '\nKiri');
      final parts = raw.split('\n');
      double yOff = centre.dy - (parts.length - 1) * 5.5;

      for (final part in parts) {
        final lbl = part.length > 10 ? '${part.substring(0, 9)}…' : part;
        final tp = TextPainter(
          text: TextSpan(
              text: lbl,
              style: TextStyle(
                fontSize: 7.5,
                color: color,
                fontWeight: FontWeight.w800,
                shadows: [
                  Shadow(color: Colors.black.withValues(alpha: .7), blurRadius: 4)
                ],
              )),
          textDirection: ui.TextDirection.ltr,
        )..layout();

        tp.paint(
            canvas, Offset(centre.dx - tp.width / 2, yOff - tp.height / 2));
        yOff += 11;
      }
    }
  }

  @override
  bool shouldRepaint(_ZonePainter old) =>
      old.zones != zones || old.outline != outline;
}

// ═══════════════════════════════════════════════════════════
// SCREEN WRAPPER (route target)
// ═══════════════════════════════════════════════════════════

/// Top-level routable screen. The BodyPreference widget above keeps its
/// FF-era signature (width/height/onSaved). This wrapper supplies a default
/// fullscreen container, navigates to /active-session on save, and exposes
/// a Scaffold for the route.
class BodyPreferenceScreen extends ConsumerStatefulWidget {
  const BodyPreferenceScreen({super.key});

  @override
  ConsumerState<BodyPreferenceScreen> createState() =>
      _BodyPreferenceScreenState();
}

class _BodyPreferenceScreenState extends ConsumerState<BodyPreferenceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cBg,
      body: SafeArea(
        child: BodyPreference(
          onSaved: (data) async {
            ref.read(bodyPreferenceProvider.notifier).state = data;
            if (mounted) {
              context.go('/active-session');
            }
          },
        ),
      ),
    );
  }
}
