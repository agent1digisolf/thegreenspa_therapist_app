// Ported from FF widget `body_preference_female_zones.dart`.

import 'package:flutter/material.dart';

import 'body_zone.dart';

List<BodyZone> makeFemaleFrontZones() => [
      // ── KEPALA (path_16) ─────────────────────────────────────
      BodyZone(
        id: 'ff-head',
        label: 'Kepala',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(70 * sx, 9.5 * sy)
            ..cubicTo(82.388 * sx, 9.5 * sy, 92.5 * sx, 20.429 * sy, 92.5 * sx,
                34 * sy)
            ..cubicTo(92.5 * sx, 47.571 * sy, 82.388 * sx, 58.5 * sy, 70 * sx,
                58.5 * sy)
            ..cubicTo(57.612 * sx, 58.5 * sy, 47.5 * sx, 47.571 * sy, 47.5 * sx,
                34 * sy)
            ..cubicTo(47.5 * sx, 20.429 * sy, 57.612 * sx, 9.5 * sy, 70 * sx,
                9.5 * sy)
            ..close();
        },
      ),

      // ── LEHER (path_15) ──────────────────────────────────────
      BodyZone(
        id: 'ff-neck',
        label: 'Leher',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(57 * sx, 77.5 * sy)
            ..lineTo(57 * sx, 63.5 * sy)
            ..lineTo(65 * sx, 70 * sy)
            ..lineTo(69 * sx, 71 * sy)
            ..lineTo(73 * sx, 70 * sy)
            ..lineTo(81 * sx, 63.5 * sy)
            ..lineTo(81 * sx, 77.5 * sy)
            ..lineTo(85.5 * sx, 81.5 * sy)
            ..lineTo(52 * sx, 81.5 * sy)
            ..lineTo(57 * sx, 77.5 * sy)
            ..close();
        },
      ),

      // ── BAHU KANAN (path_0) ──────────────────────────────────
      BodyZone(
        id: 'ff-shoulder-r',
        label: 'Bahu Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(56.5 * sx, 78.5 * sy)
            ..lineTo(56.5 * sx, 68.5 * sy)
            ..cubicTo(33.7195 * sx, 79.5712 * sy, 14.1871 * sx, 86.2628 * sy,
                17 * sx, 95.5 * sy)
            ..cubicTo(46.7544 * sx, 88.3638 * sy, 45.038 * sx, 85.0014 * sy,
                56.5 * sx, 78.5 * sy)
            ..close();
        },
      ),

      // ── BAHU KIRI (path_1) ───────────────────────────────────
      BodyZone(
        id: 'ff-shoulder-l',
        label: 'Bahu Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(81 * sx, 78 * sy)
            ..lineTo(81 * sx, 68 * sy)
            ..cubicTo(103.781 * sx, 79.0712 * sy, 123.313 * sx, 85.7628 * sy,
                120.5 * sx, 95 * sy)
            ..cubicTo(90.7456 * sx, 87.8638 * sy, 92.462 * sx, 84.5014 * sy,
                81 * sx, 78 * sy)
            ..close();
        },
      ),

      // ── DADA (path_2) ────────────────────────────────────────
      BodyZone(
        id: 'ff-chest',
        label: 'Dada',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(31 * sx, 92.5 * sy)
            ..cubicTo(41.7435 * sx, 89.7363 * sy, 44.9414 * sx, 87.1472 * sy,
                51.5 * sx, 82 * sy)
            ..lineTo(85.5 * sx, 81.5 * sy)
            ..cubicTo(90.7427 * sx, 85.968 * sy, 95.4814 * sx, 88.3745 * sy,
                107 * sx, 92.5 * sy)
            ..lineTo(107 * sx, 127.5 * sy)
            ..lineTo(100 * sx, 156.5 * sy)
            ..lineTo(37.5 * sx, 156.5 * sy)
            ..lineTo(31 * sx, 127.5 * sy)
            ..lineTo(31 * sx, 92.5 * sy)
            ..close();
        },
      ),

      // ── PERUT (path_5) ───────────────────────────────────────
      BodyZone(
        id: 'ff-abdomen',
        label: 'Perut',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(39 * sx, 164 * sy)
            ..lineTo(37.5 * sx, 157 * sy)
            ..lineTo(100.5 * sx, 157 * sy)
            ..lineTo(98.5 * sx, 164 * sy)
            ..cubicTo(97.5408 * sx, 169.613 * sy, 97.6087 * sx, 172.545 * sy,
                98.5 * sx, 177.5 * sy)
            ..cubicTo(101.392 * sx, 183.399 * sy, 102.031 * sx, 186.722 * sy,
                106.5 * sx, 194 * sy)
            ..lineTo(31 * sx, 194 * sy)
            ..cubicTo(34.5656 * sx, 187.174 * sy, 36.1934 * sx, 183.669 * sy,
                39 * sx, 177.5 * sy)
            ..cubicTo(40.4665 * sx, 174.512 * sy, 40.2917 * sx, 171.284 * sy,
                39 * sx, 164 * sy)
            ..close();
        },
      ),

      // ── PINGGUL (path_6) ─────────────────────────────────────
      BodyZone(
        id: 'ff-hips',
        label: 'Pinggul',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(24 * sx, 214.5 * sy)
            ..cubicTo(24.49 * sx, 208.049 * sy, 26.3053 * sx, 203.409 * sy,
                30.5 * sx, 194.5 * sy)
            ..lineTo(107 * sx, 194.5 * sy)
            ..cubicTo(109.876 * sx, 198.853 * sy, 112.412 * sx, 205.042 * sy,
                114.5 * sx, 214.5 * sy)
            ..lineTo(114.5 * sx, 222 * sy)
            ..cubicTo(115.902 * sx, 234.412 * sy, 116.359 * sx, 240.383 * sy,
                116 * sx, 247.5 * sy)
            ..lineTo(22.5 * sx, 247.5 * sy)
            ..cubicTo(22.3294 * sx, 239.734 * sy, 22.3799 * sx, 234.957 * sy,
                24 * sx, 222 * sy)
            ..lineTo(24 * sx, 214.5 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KANAN (path_3) ───────────────────────────
      BodyZone(
        id: 'ff-arm-ru',
        label: 'Lengan\nAtas Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(16.5 * sx, 96 * sy)
            ..lineTo(30.5 * sx, 92.5 * sy)
            ..lineTo(30.5 * sx, 128 * sy)
            ..cubicTo(30.5623 * sx, 141.339 * sy, 30.0432 * sx, 148.265 * sy,
                28.5 * sx, 160 * sy)
            ..lineTo(25 * sx, 168.5 * sy)
            ..lineTo(7.5 * sx, 168.5 * sy)
            ..cubicTo(8.56175 * sx, 161.503 * sy, 8.62078 * sx, 157.866 * sy,
                8.5 * sx, 151.5 * sy)
            ..cubicTo(7.33153 * sx, 140.484 * sy, 7.12665 * sx, 134.219 * sy,
                9.5 * sx, 122.5 * sy)
            ..cubicTo(9.0313 * sx, 106.748 * sy, 10.6871 * sx, 101.154 * sy,
                16.5 * sx, 96 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KIRI (path_4) ────────────────────────────
      BodyZone(
        id: 'ff-arm-lu',
        label: 'Lengan\nAtas Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(120.5 * sx, 95.5 * sy)
            ..lineTo(107.005 * sx, 92.5 * sy)
            ..lineTo(107.005 * sx, 128.5 * sy)
            ..cubicTo(106.943 * sx, 141.839 * sy, 108.457 * sx, 148.765 * sy,
                110 * sx, 160.5 * sy)
            ..lineTo(111.5 * sx, 165 * sy)
            ..lineTo(114 * sx, 169.5 * sy)
            ..lineTo(130.005 * sx, 169 * sy)
            ..cubicTo(128.943 * sx, 162.003 * sy, 128.884 * sx, 158.366 * sy,
                129.005 * sx, 152 * sy)
            ..cubicTo(130.173 * sx, 140.984 * sy, 130.378 * sx, 134.719 * sy,
                128.005 * sx, 123 * sy)
            ..cubicTo(128.474 * sx, 107.248 * sy, 126.313 * sx, 100.654 * sy,
                120.5 * sx, 95.5 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KANAN (path_7) ──────────────────────────
      BodyZone(
        id: 'ff-arm-rl',
        label: 'Lengan\nBawah Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(25 * sx, 169 * sy)
            ..lineTo(8.22917 * sx, 169 * sy)
            ..lineTo(1.5 * sx, 189 * sy)
            ..lineTo(1.5 * sx, 203.276 * sy)
            ..lineTo(3 * sx, 231 * sy)
            ..lineTo(14.5 * sx, 231 * sy)
            ..cubicTo(17.5525 * sx, 221.84 * sy, 19.0616 * sx, 218.784 * sy,
                22.6042 * sx, 203.276 * sy)
            ..cubicTo(24.5861 * sx, 196.315 * sy, 24.8582 * sx, 190.943 * sy,
                24.0417 * sx, 179.081 * sy)
            ..cubicTo(23.7727 * sx, 174.973 * sy, 23.6652 * sx, 172.777 * sy,
                25 * sx, 169 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KIRI (path_8) ───────────────────────────
      BodyZone(
        id: 'ff-arm-ll',
        label: 'Lengan\nBawah Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(113.958 * sx, 169.5 * sy)
            ..lineTo(130.5 * sx, 169.5 * sy)
            ..lineTo(136.5 * sx, 190 * sy)
            ..lineTo(136.5 * sx, 204.276 * sy)
            ..lineTo(135 * sx, 232 * sy)
            ..lineTo(123.5 * sx, 232 * sy)
            ..cubicTo(120.448 * sx, 222.84 * sy, 118.938 * sx, 219.784 * sy,
                115.396 * sx, 204.276 * sy)
            ..cubicTo(113.414 * sx, 197.315 * sy, 113.142 * sx, 191.943 * sy,
                113.958 * sx, 180.081 * sy)
            ..cubicTo(114.227 * sx, 175.973 * sy, 115.293 * sx, 173.277 * sy,
                113.958 * sx, 169.5 * sy)
            ..close();
        },
      ),

      // ── PAHA KANAN (path_9) ──────────────────────────────────
      BodyZone(
        id: 'ff-thigh-r',
        label: 'Paha Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(67.5 * sx, 250 * sy)
            ..lineTo(22.5 * sx, 232 * sy)
            ..lineTo(22.5 * sx, 263 * sy)
            ..lineTo(25 * sx, 285.5 * sy)
            ..lineTo(35.5 * sx, 340.5 * sy)
            ..lineTo(59.5 * sx, 340.5 * sy)
            ..cubicTo(62.1133 * sx, 313.331 * sy, 61.338 * sx, 302.232 * sy,
                66.5 * sx, 266 * sy)
            ..lineTo(67.5 * sx, 250 * sy)
            ..close();
        },
      ),

      // ── PAHA KIRI (path_10) ──────────────────────────────────
      BodyZone(
        id: 'ff-thigh-l',
        label: 'Paha Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(71 * sx, 250 * sy)
            ..lineTo(116 * sx, 232 * sy)
            ..lineTo(116 * sx, 263 * sy)
            ..lineTo(113.5 * sx, 285.5 * sy)
            ..lineTo(103 * sx, 340.5 * sy)
            ..lineTo(79 * sx, 340.5 * sy)
            ..cubicTo(76.3867 * sx, 313.331 * sy, 77.162 * sx, 302.232 * sy,
                72 * sx, 266 * sy)
            ..lineTo(71 * sx, 250 * sy)
            ..close();
        },
      ),

      // ── BETIS KANAN (path_11) ────────────────────────────────
      BodyZone(
        id: 'ff-calf-r',
        label: 'Betis Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(65.5 * sx, 367.5 * sy)
            ..lineTo(59 * sx, 341 * sy)
            ..lineTo(35.5 * sx, 341 * sy)
            ..cubicTo(37.5235 * sx, 346.925 * sy, 38.427 * sx, 349.927 * sy,
                38.5 * sx, 355 * sy)
            ..cubicTo(38.4893 * sx, 372.397 * sy, 38.4885 * sx, 380.573 * sy,
                38.5 * sx, 391 * sy)
            ..cubicTo(43.5909 * sx, 424.886 * sy, 44.0407 * sx, 428.348 * sy,
                46 * sx, 442 * sy)
            ..lineTo(61 * sx, 442 * sy)
            ..cubicTo(61.63 * sx, 434.466 * sy, 61.3873 * sx, 430.252 * sy,
                64 * sx, 410.5 * sy)
            ..cubicTo(67.5739 * sx, 397.843 * sy, 68.6828 * sx, 387.301 * sy,
                65.5 * sx, 367.5 * sy)
            ..close();
        },
      ),

      // ── BETIS KIRI (path_12) ─────────────────────────────────
      BodyZone(
        id: 'ff-calf-l',
        label: 'Betis Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(71.7758 * sx, 368.59 * sy)
            ..lineTo(78.8063 * sx, 341 * sy)
            ..lineTo(102 * sx, 341 * sy)
            ..cubicTo(100.532 * sx, 345.122 * sy, 99.8678 * sx, 348.075 * sy,
                99.4108 * sx, 356.273 * sy)
            ..cubicTo(100.037 * sx, 367.931 * sy, 100.321 * sx, 375.798 * sy,
                98.5456 * sx, 392.239 * sy)
            ..cubicTo(94.6683 * sx, 418.239 * sy, 93.2958 * sx, 426.064 * sy,
                92.502 * sx, 442 * sy)
            ..lineTo(77.2041 * sx, 442 * sy)
            ..cubicTo(77.6334 * sx, 437.157 * sy, 78.5435 * sx, 437.073 * sy,
                73.2562 * sx, 410.961 * sy)
            ..cubicTo(70.867 * sx, 398.492 * sy, 70.3784 * sx, 388.105 * sy,
                71.7758 * sx, 368.59 * sy)
            ..close();
        },
      ),

      // ── KAKI KANAN (path_13) ─────────────────────────────────
      BodyZone(
        id: 'ff-foot-r',
        label: 'Kaki Kanan',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(46 * sx, 451 * sy)
            ..lineTo(46 * sx, 442 * sy)
            ..lineTo(61.5 * sx, 442 * sy)
            ..cubicTo(61.0502 * sx, 444.492 * sy, 61.2176 * sx, 446.751 * sy,
                63 * sx, 448.5 * sy)
            ..lineTo(62 * sx, 454.5 * sy)
            ..cubicTo(62.3147 * sx, 458.187 * sy, 64.2958 * sx, 461.459 * sy,
                66 * sx, 465.5 * sy)
            ..cubicTo(65.8994 * sx, 471.109 * sy, 64.8315 * sx, 472.832 * sy,
                60.5 * sx, 472.5 * sy)
            ..lineTo(23 * sx, 472.5 * sy)
            ..lineTo(43 * sx, 458.5 * sy)
            ..cubicTo(45.9188 * sx, 456.357 * sy, 46.1298 * sx, 454.515 * sy,
                46 * sx, 451 * sy)
            ..close();
        },
      ),

      // ── KAKI KIRI (path_14) ──────────────────────────────────
      BodyZone(
        id: 'ff-foot-l',
        label: 'Kaki Kiri',
        customPath: (w, h) {
          final double sx = w / 138.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(92 * sx, 452 * sy)
            ..lineTo(93 * sx, 442 * sy)
            ..lineTo(77.5 * sx, 442 * sy)
            ..cubicTo(77.9498 * sx, 444.53 * sy, 77.7824 * sx, 446.822 * sy,
                76 * sx, 448.598 * sy)
            ..lineTo(76 * sx, 456 * sy)
            ..cubicTo(75.6853 * sx, 459.743 * sy, 74.7042 * sx, 461.753 * sy,
                73 * sx, 465.855 * sy)
            ..cubicTo(73.1006 * sx, 471.548 * sy, 74.1685 * sx, 473.297 * sy,
                78.5 * sx, 472.96 * sy)
            ..lineTo(116 * sx, 472.96 * sy)
            ..lineTo(96 * sx, 458.749 * sy)
            ..cubicTo(93.0812 * sx, 456.574 * sy, 91.8702 * sx, 455.568 * sy,
                92 * sx, 452 * sy)
            ..close();
        },
      ),
    ];

// ═══════════════════════════════════════════════════════════
// ZONE DEFINITIONS — FEMALE BACK
// ═══════════════════════════════════════════════════════════

List<BodyZone> makeFemaleBackZones() => [
      // ── KEPALA BELAKANG (path_15) ────────────────────────────
      BodyZone(
        id: 'fb-head',
        label: 'Kepala\nBelakang',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(70.5 * sx, 15.5 * sy)
            ..cubicTo(82.098 * sx, 15.5 * sy, 91.5 * sx, 24.902 * sy, 91.5 * sx,
                36.5 * sy)
            ..cubicTo(91.5 * sx, 48.098 * sy, 82.098 * sx, 57.5 * sy, 70.5 * sx,
                57.5 * sy)
            ..cubicTo(58.902 * sx, 57.5 * sy, 49.5 * sx, 48.098 * sy, 49.5 * sx,
                36.5 * sy)
            ..cubicTo(49.5 * sx, 24.902 * sy, 58.902 * sx, 15.5 * sy, 70.5 * sx,
                15.5 * sy)
            ..close();
        },
      ),

      // ── TENGKUK / LEHER BELAKANG (path_16) ───────────────────
      BodyZone(
        id: 'fb-neck',
        label: 'Tengkuk',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(58 * sx, 82.5 * sy)
            ..lineTo(58 * sx, 57.5 * sy)
            ..cubicTo(67.3727 * sx, 61.0261 * sy, 72.6274 * sx, 61.2315 * sy,
                82 * sx, 57.5 * sy)
            ..lineTo(82 * sx, 82.5 * sy)
            ..lineTo(87.5 * sx, 87.5 * sy)
            ..lineTo(52 * sx, 87.5 * sy)
            ..lineTo(58 * sx, 82.5 * sy)
            ..close();
        },
      ),

      // ── BAHU KIRI (Kiri Layar - path_0) ──────────────────────
      BodyZone(
        id: 'fb-shoulder-l',
        label: 'Bahu Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(56.7705 * sx, 84 * sy)
            ..lineTo(56.7705 * sx, 74 * sy)
            ..cubicTo(33.99 * sx, 85.0712 * sy, 14.4577 * sx, 91.7628 * sy,
                17.2705 * sx, 101 * sy)
            ..cubicTo(47.0249 * sx, 93.8638 * sy, 45.3085 * sx, 90.5014 * sy,
                56.7705 * sx, 84 * sy)
            ..close();
        },
      ),

      // ── BAHU KANAN (Kanan Layar - path_1) ────────────────────
      BodyZone(
        id: 'fb-shoulder-r',
        label: 'Bahu Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(82 * sx, 83 * sy)
            ..lineTo(82 * sx, 73 * sy)
            ..cubicTo(104.781 * sx, 84.0712 * sy, 124.313 * sx, 90.7628 * sy,
                121.5 * sx, 100 * sy)
            ..cubicTo(91.7456 * sx, 92.8638 * sy, 93.462 * sx, 89.5014 * sy,
                82 * sx, 83 * sy)
            ..close();
        },
      ),

      // ── PUNGGUNG ATAS (path_2) ───────────────────────────────
      BodyZone(
        id: 'fb-upper-back',
        label: 'Punggung\nAtas',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(32 * sx, 97 * sy)
            ..cubicTo(42.7435 * sx, 94.2363 * sy, 45.9414 * sx, 91.6472 * sy,
                52.5 * sx, 86.5 * sy)
            ..lineTo(86.5 * sx, 86 * sy)
            ..cubicTo(91.7427 * sx, 90.468 * sy, 96.4814 * sx, 92.8745 * sy,
                108 * sx, 97 * sy)
            ..lineTo(108 * sx, 132 * sy)
            ..lineTo(101 * sx, 161 * sy)
            ..lineTo(38.5 * sx, 161 * sy)
            ..lineTo(32 * sx, 132 * sy)
            ..lineTo(32 * sx, 97 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KIRI (Kiri Layar - path_3) ───────────────
      BodyZone(
        id: 'fb-arm-lu',
        label: 'Lengan\nAtas Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(18 * sx, 100.5 * sy)
            ..lineTo(32 * sx, 97 * sy)
            ..lineTo(32 * sx, 132.5 * sy)
            ..cubicTo(32.0623 * sx, 145.839 * sy, 31.5432 * sx, 152.765 * sy,
                30 * sx, 164.5 * sy)
            ..lineTo(26.5 * sx, 173 * sy)
            ..lineTo(9 * sx, 173 * sy)
            ..cubicTo(10.0617 * sx, 166.003 * sy, 10.1208 * sx, 162.366 * sy,
                10 * sx, 156 * sy)
            ..cubicTo(8.83153 * sx, 144.984 * sy, 8.62665 * sx, 138.719 * sy,
                11 * sx, 127 * sy)
            ..cubicTo(10.5313 * sx, 111.248 * sy, 12.1871 * sx, 105.654 * sy,
                18 * sx, 100.5 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KANAN (Kanan Layar - path_4) ─────────────
      BodyZone(
        id: 'fb-arm-ru',
        label: 'Lengan\nAtas Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(121.497 * sx, 100 * sy)
            ..lineTo(108.002 * sx, 97 * sy)
            ..lineTo(108.002 * sx, 133 * sy)
            ..cubicTo(107.94 * sx, 146.339 * sy, 109.454 * sx, 153.265 * sy,
                110.997 * sx, 165 * sy)
            ..lineTo(112.497 * sx, 169.5 * sy)
            ..lineTo(114.997 * sx, 174 * sy)
            ..lineTo(131.002 * sx, 173.5 * sy)
            ..cubicTo(129.94 * sx, 166.503 * sy, 129.881 * sx, 162.866 * sy,
                130.002 * sx, 156.5 * sy)
            ..cubicTo(131.17 * sx, 145.484 * sy, 131.375 * sx, 139.219 * sy,
                129.002 * sx, 127.5 * sy)
            ..cubicTo(129.471 * sx, 111.748 * sy, 127.31 * sx, 105.154 * sy,
                121.497 * sx, 100 * sy)
            ..close();
        },
      ),

      // ── PUNGGUNG BAWAH (path_5) ─────────────────────────────
      BodyZone(
        id: 'fb-lower-back',
        label: 'Punggung\nBawah',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(40 * sx, 169 * sy)
            ..lineTo(38.5 * sx, 162 * sy)
            ..lineTo(101.5 * sx, 162 * sy)
            ..lineTo(99.5 * sx, 169 * sy)
            ..cubicTo(98.5408 * sx, 174.613 * sy, 98.6087 * sx, 177.545 * sy,
                99.5 * sx, 182.5 * sy)
            ..cubicTo(102.392 * sx, 188.399 * sy, 103.031 * sx, 191.722 * sy,
                107.5 * sx, 199 * sy)
            ..lineTo(32 * sx, 199 * sy)
            ..cubicTo(35.5656 * sx, 192.174 * sy, 37.1934 * sx, 188.669 * sy,
                40 * sx, 182.5 * sy)
            ..cubicTo(41.4665 * sx, 179.512 * sy, 41.2917 * sx, 176.284 * sy,
                40 * sx, 169 * sy)
            ..close();
        },
      ),

      // ── PINGGUL / BOKONG (path_6) ────────────────────────────
      BodyZone(
        id: 'fb-hips',
        label: 'Bokong',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(25.5662 * sx, 220 * sy)
            ..cubicTo(26.0562 * sx, 213.549 * sy, 27.8715 * sx, 208.909 * sy,
                32.0662 * sx, 200 * sy)
            ..lineTo(108.566 * sx, 200 * sy)
            ..cubicTo(111.443 * sx, 204.353 * sy, 113.979 * sx, 210.542 * sy,
                116.066 * sx, 220 * sy)
            ..lineTo(116.066 * sx, 227.5 * sy)
            ..cubicTo(117.468 * sx, 239.912 * sy, 117.926 * sx, 245.883 * sy,
                117.566 * sx, 253 * sy)
            ..lineTo(24.0662 * sx, 253 * sy)
            ..cubicTo(23.8956 * sx, 245.234 * sy, 23.9462 * sx, 240.457 * sy,
                25.5662 * sx, 227.5 * sy)
            ..lineTo(25.5662 * sx, 220 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KIRI (Kiri Layar - path_7) ──────────────
      BodyZone(
        id: 'fb-arm-ll',
        label: 'Lengan\nBawah Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(25.5 * sx, 173 * sy)
            ..lineTo(8.72917 * sx, 173 * sy)
            ..lineTo(2 * sx, 193 * sy)
            ..lineTo(2 * sx, 207.276 * sy)
            ..lineTo(3.5 * sx, 235 * sy)
            ..lineTo(15 * sx, 235 * sy)
            ..cubicTo(18.0525 * sx, 225.84 * sy, 19.5616 * sx, 222.784 * sy,
                23.1042 * sx, 207.276 * sy)
            ..cubicTo(25.0861 * sx, 200.315 * sy, 25.3582 * sx, 194.943 * sy,
                24.5417 * sx, 183.081 * sy)
            ..cubicTo(24.2727 * sx, 178.973 * sy, 24.1652 * sx, 176.777 * sy,
                25.5 * sx, 173 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KANAN (Kanan Layar - path_8) ────────────
      BodyZone(
        id: 'fb-arm-rl',
        label: 'Lengan\nBawah Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(114.5 * sx, 174 * sy)
            ..lineTo(131 * sx, 174 * sy)
            ..lineTo(137.973 * sx, 194.5 * sy)
            ..lineTo(137.973 * sx, 208.776 * sy)
            ..lineTo(136 * sx, 236.5 * sy)
            ..lineTo(124.973 * sx, 236.5 * sy)
            ..cubicTo(121.92 * sx, 227.34 * sy, 120.411 * sx, 224.284 * sy,
                116.868 * sx, 208.776 * sy)
            ..cubicTo(114.887 * sx, 201.815 * sy, 114.614 * sx, 196.443 * sy,
                115.431 * sx, 184.581 * sy)
            ..cubicTo(115.7 * sx, 180.473 * sy, 115.835 * sx, 177.777 * sy,
                114.5 * sx, 174 * sy)
            ..close();
        },
      ),

      // ── PAHA KIRI BELAKANG (Kiri Layar - path_9) ─────────────
      BodyZone(
        id: 'fb-thigh-l',
        label: 'Paha Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(68 * sx, 255 * sy)
            ..lineTo(24 * sx, 237.5 * sy)
            ..lineTo(23 * sx, 268 * sy)
            ..lineTo(25.5 * sx, 290.5 * sy)
            ..lineTo(36.5 * sx, 344 * sy)
            ..lineTo(60 * sx, 345 * sy)
            ..cubicTo(62.6133 * sx, 317.831 * sy, 61.838 * sx, 307.232 * sy,
                67 * sx, 271 * sy)
            ..lineTo(68 * sx, 255 * sy)
            ..close();
        },
      ),

      // ── PAHA KANAN BELAKANG (Kanan Layar - path_10) ──────────
      BodyZone(
        id: 'fb-thigh-r',
        label: 'Paha Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(72 * sx, 255 * sy)
            ..lineTo(117 * sx, 237 * sy)
            ..lineTo(117 * sx, 268 * sy)
            ..lineTo(114.5 * sx, 290.5 * sy)
            ..lineTo(104 * sx, 345.5 * sy)
            ..lineTo(80 * sx, 345.5 * sy)
            ..cubicTo(77.3867 * sx, 318.331 * sy, 78.162 * sx, 307.232 * sy,
                73 * sx, 271 * sy)
            ..lineTo(72 * sx, 255 * sy)
            ..close();
        },
      ),

      // ── BETIS KIRI (Kiri Layar - path_11) ────────────────────
      BodyZone(
        id: 'fb-calf-l',
        label: 'Betis Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(67 * sx, 372.5 * sy)
            ..lineTo(60.5 * sx, 345.5 * sy)
            ..lineTo(36.5 * sx, 344 * sy)
            ..cubicTo(38.5235 * sx, 349.925 * sy, 39.927 * sx, 355.927 * sy,
                40 * sx, 361 * sy)
            ..cubicTo(39.9893 * sx, 378.397 * sy, 39.9885 * sx, 386.573 * sy,
                40 * sx, 397 * sy)
            ..cubicTo(45.0909 * sx, 430.886 * sy, 44.5407 * sx, 432.348 * sy,
                46.5 * sx, 446 * sy)
            ..lineTo(61.5 * sx, 446 * sy)
            ..cubicTo(62.13 * sx, 438.466 * sy, 62.8873 * sx, 435.252 * sy,
                65.5 * sx, 415.5 * sy)
            ..cubicTo(69.0739 * sx, 402.843 * sy, 70.1828 * sx, 392.301 * sy,
                67 * sx, 372.5 * sy)
            ..close();
        },
      ),

      // ── BETIS KANAN (Kanan Layar - path_12) ──────────────────
      BodyZone(
        id: 'fb-calf-r',
        label: 'Betis Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(72.7758 * sx, 373.59 * sy)
            ..lineTo(79.8063 * sx, 346 * sy)
            ..lineTo(103 * sx, 346 * sy)
            ..cubicTo(101.532 * sx, 350.122 * sy, 100.868 * sx, 353.075 * sy,
                100.411 * sx, 361.273 * sy)
            ..cubicTo(101.037 * sx, 372.931 * sy, 101.321 * sx, 380.798 * sy,
                99.5456 * sx, 397.239 * sy)
            ..cubicTo(95.6683 * sx, 423.239 * sy, 94.2958 * sx, 431.064 * sy,
                93.502 * sx, 447 * sy)
            ..lineTo(78.2041 * sx, 447 * sy)
            ..cubicTo(78.6334 * sx, 442.157 * sy, 79.5435 * sx, 442.073 * sy,
                74.2562 * sx, 415.961 * sy)
            ..cubicTo(71.867 * sx, 403.492 * sy, 71.3784 * sx, 393.105 * sy,
                72.7758 * sx, 373.59 * sy)
            ..close();
        },
      ),

      // ── KAKI KIRI (Kiri Layar - path_13) ─────────────────────
      BodyZone(
        id: 'fb-foot-l',
        label: 'Kaki Kiri',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(47 * sx, 456 * sy)
            ..lineTo(47 * sx, 447 * sy)
            ..lineTo(62.5 * sx, 447 * sy)
            ..cubicTo(62.0502 * sx, 449.492 * sy, 62.2176 * sx, 451.751 * sy,
                64 * sx, 453.5 * sy)
            ..lineTo(63 * sx, 459.5 * sy)
            ..cubicTo(63.3147 * sx, 463.187 * sy, 65.2958 * sx, 466.459 * sy,
                67 * sx, 470.5 * sy)
            ..cubicTo(66.8994 * sx, 476.109 * sy, 65.8315 * sx, 477.832 * sy,
                61.5 * sx, 477.5 * sy)
            ..lineTo(24 * sx, 477.5 * sy)
            ..lineTo(44 * sx, 463.5 * sy)
            ..cubicTo(46.9188 * sx, 461.357 * sy, 47.1298 * sx, 459.515 * sy,
                47 * sx, 456 * sy)
            ..close();
        },
      ),

      // ── KAKI KANAN (Kanan Layar - path_14) ───────────────────
      BodyZone(
        id: 'fb-foot-r',
        label: 'Kaki Kanan',
        customPath: (w, h) {
          final double sx = w / 140.0;
          final double sy = h / 480.0;
          return Path()
            ..moveTo(93 * sx, 457 * sy)
            ..lineTo(94 * sx, 447 * sy)
            ..lineTo(78 * sx, 447 * sy)
            ..cubicTo(78.4498 * sx, 449.53 * sy, 78.7824 * sx, 451.822 * sy,
                77 * sx, 453.598 * sy)
            ..lineTo(77 * sx, 461 * sy)
            ..cubicTo(76.6853 * sx, 464.743 * sy, 75.7042 * sx, 466.753 * sy,
                74 * sx, 470.855 * sy)
            ..cubicTo(74.1006 * sx, 476.548 * sy, 75.1685 * sx, 478.297 * sy,
                79.5 * sx, 477.96 * sy)
            ..lineTo(117 * sx, 477.96 * sy)
            ..lineTo(99 * sx, 466 * sy)
            ..cubicTo(96.0812 * sx, 463.825 * sy, 92.8702 * sx, 460.568 * sy,
                93 * sx, 457 * sy)
            ..close();
        },
      ),
    ];

// ═══════════════════════════════════════════════════════════
