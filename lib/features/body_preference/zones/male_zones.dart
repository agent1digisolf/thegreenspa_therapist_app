// Ported from FF widget `body_preference_male_zones.dart` (mobile-therapist-002 split).
// Pure Dart data — no FF dependencies. Zone factory closures use normalized
// 0..1 coordinates that scale to the silhouette canvas at paint time.

import 'package:flutter/material.dart';

import 'body_zone.dart';

List<BodyZone> makeMaleFrontZones() => [
      // ── BAHU KANAN (Kiri Layar - path_0) ─────────────────────
      BodyZone(
        id: 'mf-shoulder-r',
        label: 'Bahu Kanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(65.5016 * sx, 65.2059 * sy)
            ..lineTo(65.5016 * sx, 54.6726 * sy)
            ..cubicTo(38.2918 * sx, 67.4322 * sy, 17.6428 * sx, 74.2009 * sy,
                18.7851 * sx, 86.2724 * sy)
            ..lineTo(27.9253 * sx, 84.2661 * sy)
            ..cubicTo(48.1242 * sx, 77.2764 * sy, 66.8794 * sx, 73.9679 * sy,
                65.5016 * sx, 65.2059 * sy)
            ..close();
        },
      ),

      // ── BAHU KIRI (Kanan Layar - path_1) ─────────────────────
      BodyZone(
        id: 'mf-shoulder-l',
        label: 'Bahu Kiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(99.0872 * sx, 65.7075 * sy)
            ..lineTo(99.0872 * sx, 54.6726 * sy)
            ..cubicTo(126.297 * sx, 67.4322 * sy, 147.382 * sx, 74.2009 * sy,
                146.24 * sx, 86.2724 * sy)
            ..lineTo(135.069 * sx, 83.7645 * sy)
            ..cubicTo(114.87 * sx, 76.7748 * sy, 97.7094 * sx, 74.4695 * sy,
                99.0872 * sx, 65.7075 * sy)
            ..close();
        },
      ),

      // ── PINGGUL (path_2) ─────────────────────────────────────
      BodyZone(
        id: 'mf-hips',
        label: 'Pinggul',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(128.975 * sx, 199.129 * sy)
            ..lineTo(35.0343 * sx, 199.129 * sy)
            ..lineTo(35.0343 * sx, 216.183 * sy)
            ..cubicTo(33.4425 * sx, 222.783 * sy, 32.5462 * sx, 227.198 * sy,
                31.977 * sx, 230.729 * sy)
            ..cubicTo(31.1624 * sx, 235.782 * sy, 31.0181 * sx, 239.024 * sy,
                30.4642 * sx, 244.271 * sy)
            ..lineTo(133.545 * sx, 244.271 * sy)
            ..cubicTo(132.654 * sx, 234.63 * sy, 132.266 * sx, 229.391 * sy,
                128.975 * sx, 216.183 * sy)
            ..lineTo(128.975 * sx, 199.129 * sy)
            ..close();
        },
      ),

      // ── KEPALA (path_3) ──────────────────────────────────────
      BodyZone(
        id: 'mf-head',
        label: 'Kepala',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(82.2589 * sx, 0.5 * sy)
            ..cubicTo(95.7023 * sx, 0.500122 * sy, 106.641 * sx, 11.931 * sy,
                106.641 * sx, 26.082 * sy)
            ..cubicTo(106.641 * sx, 40.2332 * sy, 95.7024 * sx, 51.6649 * sy,
                82.2589 * sx, 51.665 * sy)
            ..cubicTo(68.8152 * sx, 51.665 * sy, 57.877 * sx, 40.2333 * sy,
                57.877 * sx, 26.082 * sy)
            ..cubicTo(57.8772 * sx, 11.931 * sy, 68.8153 * sx, 0.5 * sy,
                82.2589 * sx, 0.5 * sy)
            ..close();
        },
      ),

      // ── LEHER (path_4) ───────────────────────────────────────
      BodyZone(
        id: 'mf-neck',
        label: 'Leher',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(66.0094 * sx, 66.2091 * sy)
            ..lineTo(66.0094 * sx, 55.6758 * sy)
            ..lineTo(70.5795 * sx, 60.6917 * sy)
            ..lineTo(76.673 * sx, 64.7043 * sy)
            ..cubicTo(82.2287 * sx, 64.9096 * sy, 84.0961 * sx, 64.8636 * sy,
                86.8287 * sx, 64.7043 * sy)
            ..cubicTo(89.0838 * sx, 63.7941 * sy, 90.0567 * sx, 63.2407 * sy,
                91.3988 * sx, 62.1964 * sy)
            ..cubicTo(95.1387 * sx, 60.3791 * sy, 96.5428 * sx, 58.836 * sy,
                98.5079 * sx, 55.6758 * sy)
            ..lineTo(98.5079 * sx, 66.2091 * sy)
            ..cubicTo(99.5486 * sx, 70.4991 * sy, 102.203 * sx, 71.9135 * sy,
                107.14 * sx, 73.7328 * sy)
            ..lineTo(57.8848 * sx, 73.7328 * sy)
            ..cubicTo(63.3614 * sx, 71.3402 * sy, 65.0321 * sx, 69.5828 * sy,
                66.0094 * sx, 66.2091 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KANAN (Kiri Layar - path_5) ──────────────
      BodyZone(
        id: 'mf-arm-ru',
        label: 'Lengan Atas\nKanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(37.0655 * sx, 81.7582 * sy)
            ..lineTo(37.0655 * sx, 134.926 * sy)
            ..lineTo(36.0499 * sx, 142.951 * sy)
            ..lineTo(33.0032 * sx, 163.015 * sy)
            ..lineTo(3.55147 * sx, 163.015 * sy)
            ..cubicTo(4.21341 * sx, 160.254 * sy, 3.49684 * sx, 154.26 * sy,
                3.04369 * sx, 142.951 * sy)
            ..lineTo(4.56705 * sx, 113.86 * sy)
            ..cubicTo(6.62187 * sx, 100.279 * sy, 8.69111 * sx, 93.5537 * sy,
                17.7695 * sx, 86.774 * sy)
            ..lineTo(37.0655 * sx, 81.7582 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KIRI (Kanan Layar - path_6) ──────────────
      BodyZone(
        id: 'mf-arm-lu',
        label: 'Lengan Atas\nKiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(127.452 * sx, 81.2566 * sy)
            ..lineTo(127.452 * sx, 134.424 * sy)
            ..lineTo(128.467 * sx, 142.45 * sy)
            ..lineTo(131.514 * sx, 162.513 * sy)
            ..lineTo(160.966 * sx, 162.513 * sy)
            ..cubicTo(160.304 * sx, 159.752 * sy, 161.02 * sx, 153.759 * sy,
                161.474 * sx, 142.45 * sy)
            ..lineTo(159.95 * sx, 113.358 * sy)
            ..cubicTo(157.895 * sx, 99.7779 * sy, 154.811 * sx, 93.0521 * sy,
                145.732 * sx, 86.2724 * sy)
            ..lineTo(127.452 * sx, 81.2566 * sy)
            ..close();
        },
      ),

      // ── DADA (path_7) ────────────────────────────────────────
      BodyZone(
        id: 'mf-chest',
        label: 'Dada',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(37.5733 * sx, 137.434 * sy)
            ..lineTo(37.5733 * sx, 81.7582 * sy)
            ..lineTo(57.8848 * sx, 74.2344 * sy)
            ..lineTo(106.632 * sx, 74.2344 * sy)
            ..lineTo(126.944 * sx, 81.7582 * sy)
            ..lineTo(126.944 * sx, 137.434 * sy)
            ..lineTo(125.421 * sx, 152.983 * sy)
            ..lineTo(39.0966 * sx, 152.983 * sy)
            ..lineTo(37.5733 * sx, 137.434 * sy)
            ..close();
        },
      ),

      // ── PERUT (path_8) ───────────────────────────────────────
      BodyZone(
        id: 'mf-abdomen',
        label: 'Perut',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(41.1278 * sx, 168.532 * sy)
            ..cubicTo(41.138 * sx, 165.748 * sy, 41.0176 * sx, 163.797 * sy,
                38.5889 * sx, 153.485 * sy)
            ..lineTo(125.928 * sx, 153.485 * sy)
            ..cubicTo(123.713 * sx, 162.702 * sy, 123.241 * sx, 165.362 * sy,
                122.882 * sx, 168.532 * sy)
            ..cubicTo(127.214 * sx, 177.01 * sy, 128.289 * sx, 180.639 * sy,
                128.975 * sx, 186.088 * sy)
            ..lineTo(128.975 * sx, 198.627 * sy)
            ..lineTo(35.5421 * sx, 198.627 * sy)
            ..lineTo(35.5421 * sx, 186.088 * sy)
            ..cubicTo(35.9924 * sx, 181.445 * sy, 37.2524 * sx, 177.608 * sy,
                41.1278 * sx, 168.532 * sy)
            ..close();
        },
      ),

      // ── PAHA KANAN (Kiri Layar - path_9) ─────────────────────
      BodyZone(
        id: 'mf-thigh-r',
        label: 'Paha Kanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(80.7353 * sx, 254.303 * sy)
            ..lineTo(33.511 * sx, 225.211 * sy)
            ..cubicTo(30.9152 * sx, 236.957 * sy, 30.2398 * sx, 242.034 * sy,
                29.9565 * sx, 250.792 * sy)
            ..lineTo(29.9565 * sx, 306.468 * sy)
            ..lineTo(33.511 * sx, 343.585 * sy)
            ..lineTo(67.025 * sx, 348.601 * sy)
            ..cubicTo(68.0121 * sx, 339.234 * sy, 74.0804 * sx, 324.504 * sy,
                79.7197 * sx, 296.436 * sy)
            ..lineTo(80.7353 * sx, 254.303 * sy)
            ..close();
        },
      ),

      // ── PAHA KIRI (Kanan Layar - path_10) ────────────────────
      BodyZone(
        id: 'mf-thigh-l',
        label: 'Paha Kiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(83.782 * sx, 255.306 * sy)
            ..lineTo(131.514 * sx, 225.713 * sy)
            ..cubicTo(134.11 * sx, 237.459 * sy, 134.785 * sx, 242.535 * sy,
                135.069 * sx, 251.294 * sy)
            ..lineTo(135.069 * sx, 306.969 * sy)
            ..lineTo(131.514 * sx, 344.087 * sy)
            ..lineTo(97.4923 * sx, 349.604 * sy)
            ..cubicTo(96.5051 * sx, 340.238 * sy, 89.3677 * sx, 326.03 * sy,
                85.3054 * sx, 296.938 * sy)
            ..cubicTo(81.2431 * sx, 267.846 * sy, 83.782 * sx, 255.306 * sy,
                83.782 * sx, 255.306 * sy)
            ..close();
        },
      ),

      // ── BETIS KANAN (Kiri Layar - path_11) ───────────────────
      BodyZone(
        id: 'mf-calf-r',
        label: 'Betis Kanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(36.5577 * sx, 362.645 * sy)
            ..lineTo(33.511 * sx, 343.585 * sy)
            ..lineTo(66.5172 * sx, 348.601 * sy)
            ..lineTo(69.5639 * sx, 362.645 * sy)
            ..cubicTo(72.0188 * sx, 377.665 * sy, 73.4954 * sx, 386.19 * sy,
                72.6107 * sx, 397.756 * sy)
            ..cubicTo(68.4695 * sx, 423.28 * sy, 62.6836 * sx, 436.282 * sy,
                62.4549 * sx, 440.892 * sy)
            ..lineTo(42.1434 * sx, 441.895 * sy)
            ..lineTo(37.5733 * sx, 397.756 * sy)
            ..lineTo(36.5577 * sx, 362.645 * sy)
            ..close();
        },
      ),

      // ── BETIS KIRI (Kanan Layar - path_12) ───────────────────
      BodyZone(
        id: 'mf-calf-l',
        label: 'Betis Kiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(128.218 * sx, 363.147 * sy)
            ..lineTo(131.006 * sx, 343.585 * sy)
            ..lineTo(96.9845 * sx, 349.102 * sy)
            ..lineTo(95.2119 * sx, 363.147 * sy)
            ..cubicTo(92.757 * sx, 378.167 * sy, 91.5297 * sx, 388.697 * sy,
                92.4144 * sx, 400.264 * sy)
            ..cubicTo(96.5556 * sx, 425.788 * sy, 102.092 * sx, 436.784 * sy,
                102.321 * sx, 441.394 * sy)
            ..lineTo(122.632 * sx, 442.397 * sy)
            ..lineTo(127.203 * sx, 398.258 * sy)
            ..lineTo(128.218 * sx, 363.147 * sy)
            ..close();
        },
      ),

      // ── KAKI KANAN (Kiri Layar - path_13) ────────────────────
      BodyZone(
        id: 'mf-foot-r',
        label: 'Kaki Kanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(41.6356 * sx, 452.93 * sy)
            ..lineTo(41.6356 * sx, 442.397 * sy)
            ..lineTo(62.4549 * sx, 441.394 * sy)
            ..lineTo(62.4549 * sx, 446.911 * sy)
            ..lineTo(63.4705 * sx, 450.422 * sy)
            ..lineTo(62.4549 * sx, 456.441 * sy)
            ..lineTo(66.0094 * sx, 466.975 * sy)
            ..cubicTo(66.143 * sx, 472.073 * sy, 65.562 * sx, 474.375 * sy,
                60.4238 * sx, 475 * sy)
            ..lineTo(13.7072 * sx, 475 * sy)
            ..lineTo(33.511 * sx, 463.464 * sy)
            ..cubicTo(39.3427 * sx, 460.87 * sy, 41.3502 * sx, 458.694 * sy,
                41.6356 * sx, 452.93 * sy)
            ..close();
        },
      ),

      // ── KAKI KIRI (Kanan Layar - path_14) ────────────────────
      BodyZone(
        id: 'mf-foot-l',
        label: 'Kaki Kiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(122.882 * sx, 452.93 * sy)
            ..lineTo(122.882 * sx, 441.895 * sy)
            ..lineTo(102.587 * sx, 441.394 * sy)
            ..lineTo(102.587 * sx, 446.911 * sy)
            ..lineTo(101.047 * sx, 451.927 * sy)
            ..lineTo(102.587 * sx, 456.441 * sy)
            ..lineTo(99.032 * sx, 466.975 * sy)
            ..cubicTo(98.8984 * sx, 472.073 * sy, 99.4795 * sx, 474.375 * sy,
                104.618 * sx, 475 * sy)
            ..lineTo(151.334 * sx, 475 * sy)
            ..lineTo(131.53 * sx, 463.464 * sy)
            ..cubicTo(125.699 * sx, 460.87 * sy, 123.167 * sx, 458.694 * sy,
                122.882 * sx, 452.93 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KANAN (Kiri Layar - path_15) ────────────
      BodyZone(
        id: 'mf-arm-rl',
        label: 'Lengan Bawah\nKanan',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(33.0032 * sx, 163.516 * sy)
            ..lineTo(3.04369 * sx, 163.516 * sy)
            ..lineTo(0.504745 * sx, 173.548 * sy)
            ..lineTo(2.02811 * sx, 193.611 * sy)
            ..lineTo(5.58263 * sx, 225.713 * sy)
            ..lineTo(19.8007 * sx, 225.713 * sy)
            ..cubicTo(22.1115 * sx, 214.822 * sy, 24.9984 * sx, 207.134 * sy,
                29.9565 * sx, 193.611 * sy)
            ..lineTo(31.9876 * sx, 180.57 * sy)
            ..cubicTo(30.972 * sx, 174.551 * sy, 32.0969 * sx, 169.169 * sy,
                33.0032 * sx, 163.516 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KIRI (Kanan Layar - path_16) ────────────
      BodyZone(
        id: 'mf-arm-ll',
        label: 'Lengan Bawah\nKiri',
        customPath: (w, h) {
          final double sx = w / 164.0;
          final double sy = h / 476.0;
          return Path()
            ..moveTo(131.514 * sx, 163.516 * sy)
            ..lineTo(160.966 * sx, 163.516 * sy)
            ..lineTo(163.505 * sx, 174.551 * sy)
            ..lineTo(162.489 * sx, 193.611 * sy)
            ..lineTo(158.935 * sx, 225.713 * sy)
            ..lineTo(144.717 * sx, 225.713 * sy)
            ..cubicTo(142.406 * sx, 214.822 * sy, 139.519 * sx, 207.134 * sy,
                134.561 * sx, 193.611 * sy)
            ..lineTo(132.53 * sx, 180.57 * sy)
            ..cubicTo(133.545 * sx, 174.551 * sy, 132.42 * sx, 169.169 * sy,
                131.514 * sx, 163.516 * sy)
            ..close();
        },
      ),
    ];

// ═══════════════════════════════════════════════════════════
// ZONE DEFINITIONS — MALE BACK
// ═══════════════════════════════════════════════════════════

List<BodyZone> makeMaleBackZones() => [
      // ── PUNGGUNG ATAS (path_0) ───────────────────────────────
      BodyZone(
        id: 'mb-upper-back',
        label: 'Punggung\nAtas',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(64.3515 * sx, 63.5332 * sy)
            ..lineTo(64.3515 * sx, 53 * sy)
            ..cubicTo(37.9622 * sx, 65.7595 * sy, 17.936 * sx, 72.5281 * sy,
                19.0438 * sx, 84.5996 * sy)
            ..lineTo(27.9084 * sx, 82.5933 * sy)
            ..cubicTo(47.4981 * sx, 75.6036 * sy, 65.6877 * sx, 72.2951 * sy,
                64.3515 * sx, 63.5332 * sy)
            ..close();
        },
      ),

      // ── KEPALA BELAKANG (path_3) ─────────────────────────────
      BodyZone(
        id: 'mb-head',
        label: 'Kepala\nBelakang',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(81.791 * sx, 2.5 * sy)
            ..cubicTo(94.0878 * sx, 2.5 * sy, 104.083 * sx, 12.783 * sy,
                104.083 * sx, 25.5 * sy)
            ..cubicTo(104.083 * sx, 38.2169 * sy, 94.0878 * sx, 48.5 * sy,
                81.791 * sx, 48.5 * sy)
            ..cubicTo(69.4944 * sx, 48.4998 * sy, 59.5001 * sx, 38.2168 * sy,
                59.5 * sx, 25.5 * sy)
            ..cubicTo(59.5 * sx, 12.7831 * sy, 69.4943 * sx, 2.50016 * sy,
                81.791 * sx, 2.5 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KIRI (Kiri Layar - path_4) ───────────────
      BodyZone(
        id: 'mb-arm-lu',
        label: 'Lengan\nAtas Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(36.9958 * sx, 80 * sy)
            ..lineTo(36.9958 * sx, 133.168 * sy)
            ..lineTo(36.9958 * sx, 143.694 * sy)
            ..lineTo(33.056 * sx, 161.256 * sy)
            ..lineTo(4.49247 * sx, 161.256 * sy)
            ..cubicTo(5.13444 * sx, 158.495 * sy, 4.43948 * sx, 152.502 * sy,
                4 * sx, 141.193 * sy)
            ..lineTo(5.47742 * sx, 112.101 * sy)
            ..cubicTo(7.47027 * sx, 98.5212 * sy, 9.47711 * sx, 91.7954 * sy,
                18.2818 * sx, 85.0158 * sy)
            ..lineTo(36.9958 * sx, 80 * sy)
            ..close();
        },
      ),

      // ── LENGAN ATAS KANAN (Kanan Layar - path_5) ─────────────
      BodyZone(
        id: 'mb-arm-ru',
        label: 'Lengan\nAtas Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(127 * sx, 80 * sy)
            ..lineTo(127 * sx, 133.168 * sy)
            ..lineTo(128.5 * sx, 141.193 * sy)
            ..lineTo(128.5 * sx, 150 * sy)
            ..lineTo(130.94 * sx, 161.256 * sy)
            ..lineTo(159.503 * sx, 161.256 * sy)
            ..cubicTo(158.861 * sx, 158.495 * sy, 159.556 * sx, 152.502 * sy,
                159.996 * sx, 141.193 * sy)
            ..lineTo(158.518 * sx, 112.101 * sy)
            ..cubicTo(156.526 * sx, 98.5212 * sy, 153.534 * sx, 91.7954 * sy,
                144.729 * sx, 85.0158 * sy)
            ..lineTo(127 * sx, 80 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KIRI (Kiri Layar - path_14) ──────────────
      BodyZone(
        id: 'mb-arm-ll',
        label: 'Lengan\nBawah Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(33.5184 * sx, 162 * sy)
            ..lineTo(4.46237 * sx, 162 * sy)
            ..lineTo(2 * sx, 172.032 * sy)
            ..lineTo(3.47742 * sx, 192.095 * sy)
            ..lineTo(6.92475 * sx, 224.196 * sy)
            ..lineTo(20.714 * sx, 224.196 * sy)
            ..cubicTo(22.9551 * sx, 213.306 * sy, 25.755 * sx, 205.618 * sy,
                30.5635 * sx, 192.095 * sy)
            ..lineTo(32.5334 * sx, 179.054 * sy)
            ..cubicTo(31.5485 * sx, 173.035 * sy, 32.6395 * sx, 167.652 * sy,
                33.5184 * sx, 162 * sy)
            ..close();
        },
      ),

      // ── LENGAN BAWAH KANAN (Kanan Layar - path_15) ────────────
      BodyZone(
        id: 'mb-arm-rl',
        label: 'Lengan\nBawah Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(131 * sx, 162 * sy)
            ..lineTo(159.564 * sx, 162 * sy)
            ..lineTo(162.026 * sx, 173.035 * sy)
            ..lineTo(161.041 * sx, 192.095 * sy)
            ..lineTo(157.594 * sx, 224.196 * sy)
            ..lineTo(143.804 * sx, 224.196 * sy)
            ..cubicTo(141.563 * sx, 213.306 * sy, 138.763 * sx, 205.618 * sy,
                133.955 * sx, 192.095 * sy)
            ..lineTo(131.985 * sx, 179.054 * sy)
            ..cubicTo(132.97 * sx, 173.035 * sy, 131.879 * sx, 167.652 * sy,
                131 * sx, 162 * sy)
            ..close();
        },
      ),

      // ── PUNGGUNG BAWAH (path_7) ─────────────────────────────
      BodyZone(
        id: 'mb-lower-back',
        label: 'Punggung\nBawah',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(41.4172 * sx, 167.047 * sy)
            ..cubicTo(41.4271 * sx, 164.263 * sy, 40.8555 * sx, 162.313 * sy,
                38.5 * sx, 152 * sy)
            ..lineTo(125.138 * sx, 152 * sy)
            ..cubicTo(122.989 * sx, 161.217 * sy, 123.348 * sx, 162.83 * sy,
                123 * sx, 166 * sy)
            ..cubicTo(127.202 * sx, 174.478 * sy, 127.428 * sx, 180.157 * sy,
                128.093 * sx, 185.606 * sy)
            ..lineTo(128.093 * sx, 197.142 * sy)
            ..lineTo(36 * sx, 197.142 * sy)
            ..lineTo(36 * sx, 184.603 * sy)
            ..cubicTo(36.4367 * sx, 179.961 * sy, 37.6587 * sx, 176.123 * sy,
                41.4172 * sx, 167.047 * sy)
            ..close();
        },
      ),

      // ── BAHU KIRI (Kiri Layar - path_6) ──────────────────────
      BodyZone(
        id: 'mb-shoulder-l',
        label: 'Bahu Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(37 * sx, 136.199 * sy)
            ..lineTo(37 * sx, 80.5237 * sy)
            ..lineTo(56.699 * sx, 73 * sy)
            ..lineTo(109 * sx, 73 * sy)
            ..lineTo(127.5 * sx, 80.5237 * sy)
            ..lineTo(127.5 * sx, 132.5 * sy)
            ..lineTo(125.153 * sx, 151.748 * sy)
            ..lineTo(38.4774 * sx, 151.748 * sy)
            ..lineTo(37 * sx, 136.199 * sy)
            ..close();
        },
      ),

      // ── BAHU KANAN (Kanan Layar - path_1) ────────────────────
      BodyZone(
        id: 'mb-shoulder-r',
        label: 'Bahu Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(99.0753 * sx, 64.0348 * sy)
            ..lineTo(99.0753 * sx, 53 * sy)
            ..cubicTo(125.465 * sx, 65.7595 * sy, 145.914 * sx, 72.5281 * sy,
                144.806 * sx, 84.5996 * sy)
            ..lineTo(133.972 * sx, 82.0917 * sy)
            ..cubicTo(114.382 * sx, 75.102 * sy, 97.7391 * sx, 72.7967 * sy,
                99.0753 * sx, 64.0348 * sy)
            ..close();
        },
      ),

      // ── BOKONG / PINGGUL (path_2) ────────────────────────────
      BodyZone(
        id: 'mb-hips',
        label: 'Bokong',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(128.478 * sx, 197 * sy)
            ..lineTo(35.5222 * sx, 197 * sy)
            ..lineTo(35.5222 * sx, 214 * sy)
            ..cubicTo(33.947 * sx, 220.58 * sy, 33.0601 * sx, 224.981 * sy,
                32.4969 * sx, 228.5 * sy)
            ..cubicTo(31.6908 * sx, 233.537 * sy, 31.548 * sx, 236.769 * sy,
                31 * sx, 242 * sy)
            ..lineTo(133 * sx, 242 * sy)
            ..cubicTo(132.118 * sx, 232.389 * sy, 131.735 * sx, 227.167 * sy,
                128.478 * sx, 214 * sy)
            ..lineTo(128.478 * sx, 197 * sy)
            ..close();
        },
      ),

      // ── PAHA KIRI (Kiri Layar - path_8) ────────────────────
      BodyZone(
        id: 'mb-thigh-l',
        label: 'Paha Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(80.2324 * sx, 249.092 * sy)
            ..lineTo(34.4323 * sx, 220 * sy)
            ..cubicTo(31.9147 * sx, 231.746 * sy, 30.2748 * sx, 240.333 * sy,
                30 * sx, 249.092 * sy)
            ..lineTo(30 * sx, 274.672 * sy)
            ..lineTo(30 * sx, 299.751 * sy)
            ..lineTo(33.4473 * sx, 337.871 * sy)
            ..lineTo(66.9356 * sx, 343.389 * sy)
            ..cubicTo(67.893 * sx, 334.022 * sy, 73.7782 * sx, 319.292 * sy,
                79.2474 * sx, 291.224 * sy)
            ..lineTo(80.2324 * sx, 249.092 * sy)
            ..close();
        },
      ),

      // ── PAHA KANAN (Kanan Layar - path_9) ──────────────────
      BodyZone(
        id: 'mb-thigh-r',
        label: 'Paha Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(84.76 * sx, 249.593 * sy)
            ..lineTo(131.053 * sx, 220 * sy)
            ..cubicTo(133.57 * sx, 231.746 * sy, 134.225 * sx, 236.822 * sy,
                134.5 * sx, 245.581 * sy)
            ..lineTo(134.5 * sx, 301.256 * sy)
            ..lineTo(131.053 * sx, 338.373 * sy)
            ..lineTo(98.0568 * sx, 343.89 * sy)
            ..cubicTo(97.0994 * sx, 334.524 * sy, 90.1772 * sx, 320.316 * sy,
                86.2374 * sx, 291.224 * sy)
            ..cubicTo(82.2976 * sx, 262.133 * sy, 84.76 * sx, 249.593 * sy,
                84.76 * sx, 249.593 * sy)
            ..close();
        },
      ),

      // ── BETIS KIRI (Kiri Layar - path_10) ──────────────────
      BodyZone(
        id: 'mb-calf-l',
        label: 'Betis Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(35.9548 * sx, 358.06 * sy)
            ..lineTo(33 * sx, 339 * sy)
            ..lineTo(65.0108 * sx, 344.016 * sy)
            ..lineTo(67.9657 * sx, 358.06 * sy)
            ..cubicTo(70.3465 * sx, 373.08 * sy, 71.7786 * sx, 381.604 * sy,
                70.9205 * sx, 393.171 * sy)
            ..cubicTo(71.7147 * sx, 407.614 * sy, 62.7908 * sx, 427.898 * sy,
                61.5635 * sx, 438.815 * sy)
            ..lineTo(40.8796 * sx, 438.815 * sy)
            ..lineTo(36.9398 * sx, 393.171 * sy)
            ..lineTo(35.9548 * sx, 358.06 * sy)
            ..close();
        },
      ),

      // ── BETIS KANAN (Kanan Layar - path_11) ────────────────
      BodyZone(
        id: 'mb-calf-r',
        label: 'Betis Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(128.162 * sx, 358.562 * sy)
            ..lineTo(130.866 * sx, 339 * sy)
            ..lineTo(97.8702 * sx, 344.517 * sy)
            ..lineTo(96.1511 * sx, 358.562 * sy)
            ..cubicTo(93.7702 * sx, 373.581 * sy, 91.3169 * sx, 384.614 * sy,
                92.175 * sx, 396.18 * sy)
            ..cubicTo(96.3121 * sx, 420.281 * sy, 102.34 * sx, 432.988 * sy,
                102.517 * sx, 439.818 * sy)
            ..lineTo(122.216 * sx, 439.818 * sy)
            ..lineTo(127.177 * sx, 393.672 * sy)
            ..lineTo(128.162 * sx, 358.562 * sy)
            ..close();
        },
      ),

      // ── KAKI KIRI (Kiri Layar - path_12) ───────────────────
      BodyZone(
        id: 'mb-foot-l',
        label: 'Kaki Kiri',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(41.2342 * sx, 451.618 * sy)
            ..lineTo(41.2342 * sx, 439 * sy)
            ..lineTo(61.536 * sx, 439 * sy)
            ..lineTo(61.536 * sx, 444.824 * sy)
            ..lineTo(62.5264 * sx, 449.5 * sy)
            ..lineTo(61.536 * sx, 455.5 * sy)
            ..lineTo(64.9925 * sx, 465.206 * sy)
            ..cubicTo(65.1229 * sx, 470.139 * sy, 61.5105 * sx, 471.395 * sy,
                56.5 * sx, 472 * sy)
            ..lineTo(14 * sx, 472 * sy)
            ..lineTo(33.3115 * sx, 460.838 * sy)
            ..cubicTo(38.9983 * sx, 458.329 * sy, 40.9559 * sx, 457.194 * sy,
                41.2342 * sx, 451.618 * sy)
            ..close();
        },
      ),

      // ── KAKI KANAN (Kanan Layar - path_13) ─────────────────
      BodyZone(
        id: 'mb-foot-r',
        label: 'Kaki Kanan',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(122.273 * sx, 450.985 * sy)
            ..lineTo(122.273 * sx, 440.478 * sy)
            ..lineTo(102.495 * sx, 440 * sy)
            ..lineTo(102.495 * sx, 445.254 * sy)
            ..lineTo(100.994 * sx, 450.03 * sy)
            ..lineTo(102.495 * sx, 454.328 * sy)
            ..lineTo(99.0309 * sx, 464.358 * sy)
            ..cubicTo(98.9007 * sx, 469.213 * sy, 98.9561 * sx, 471.405 * sy,
                103.963 * sx, 472 * sy)
            ..lineTo(150 * sx, 472 * sy)
            ..lineTo(130.701 * sx, 461.015 * sy)
            ..cubicTo(125.018 * sx, 458.545 * sy, 122.551 * sx, 456.473 * sy,
                122.273 * sx, 450.985 * sy)
            ..close();
        },
      ),

      // ── TENGKUK / LEHER (path_16) ──────────────────────────
      BodyZone(
        id: 'mb-neck',
        label: 'Tengkuk',
        customPath: (w, h) {
          final double sx = w / 163.0;
          final double sy = h / 475.0;
          return Path()
            ..moveTo(64.5 * sx, 63 * sy)
            ..lineTo(65 * sx, 41 * sy)
            ..lineTo(69.5 * sx, 50.5 * sy)
            ..lineTo(93 * sx, 50.5 * sy)
            ..lineTo(98 * sx, 44 * sy)
            ..lineTo(99 * sx, 63.5 * sy)
            ..cubicTo(98.7628 * sx, 68.3099 * sy, 100.757 * sx, 69.8783 * sy,
                107.5 * sx, 72 * sy)
            ..lineTo(117 * sx, 76 * sy)
            ..lineTo(47 * sx, 76 * sy)
            ..lineTo(56 * sx, 72.5 * sy)
            ..cubicTo(62.5881 * sx, 70.6366 * sy, 64.5339 * sx, 68.2062 * sy,
                64.5 * sx, 63 * sy)
            ..close();
        },
      ),
    ];

// ═══════════════════════════════════════════════════════════
// ZONE DEFINITIONS — FEMALE FRONT
// ═══════════════════════════════════════════════════════════

