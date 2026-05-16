import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/auth/device_token_repository.dart';
import '../../core/theme/app_text_styles.dart';

const _kVersion = 'V 2.0.1';

/// Splash screen — animated logo + auto-route based on device pairing state.
/// Ported from `lib/custom_code/widgets/splash_widget.dart` in the FF project.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introCtrl;
  late final AnimationController _pulseCtrl;
  late final AnimationController _logoPulseCtrl;
  late final AnimationController _exitCtrl;

  late final Animation<double> _logoAlpha;
  late final Animation<double> _logoScale;
  late final Animation<double> _groupAlpha;
  late final Animation<double> _groupY;
  late final Animation<double> _subAlpha;
  late final Animation<double> _r1Scale;
  late final Animation<double> _r1Alpha;
  late final Animation<double> _r2Scale;
  late final Animation<double> _r2Alpha;
  late final Animation<double> _overlayAlpha;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    _introCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _logoAlpha = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.00, 0.30, curve: Curves.easeInOutSine),
      ),
    );
    _logoScale = Tween<double>(begin: 0.92, end: 1.00).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.00, 0.35, curve: Curves.easeInOutCubic),
      ),
    );
    _groupAlpha = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.23, 0.50, curve: Curves.easeInOutSine),
      ),
    );
    _groupY = Tween<double>(begin: 12.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.23, 0.50, curve: Curves.easeOutCubic),
      ),
    );
    _subAlpha = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introCtrl,
        curve: const Interval(0.37, 0.57, curve: Curves.easeInOutSine),
      ),
    );

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    )..repeat(reverse: true);

    _r1Scale = Tween<double>(begin: 1.00, end: 1.07).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _r1Alpha = Tween<double>(begin: 0.15, end: 0.04).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _r2Scale = Tween<double>(begin: 1.00, end: 1.04).animate(
      CurvedAnimation(
        parent: _pulseCtrl,
        curve: const Interval(0.20, 1.0, curve: Curves.easeInOut),
      ),
    );
    _r2Alpha = Tween<double>(begin: 0.23, end: 0.07).animate(
      CurvedAnimation(
        parent: _pulseCtrl,
        curve: const Interval(0.20, 1.0, curve: Curves.easeInOut),
      ),
    );

    _logoPulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _exitCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _overlayAlpha = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _exitCtrl, curve: Curves.easeInCubic),
    );

    _introCtrl.forward().then((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      await _exitCtrl.forward();
      if (!mounted) return;
      await _routeNext();
    });
  }

  Future<void> _routeNext() async {
    final repo = await ref.read(deviceTokenRepositoryProvider.future);
    if (!mounted) return;
    context.go(repo.isPaired ? '/scanner' : '/pairing');
  }

  @override
  void dispose() {
    _introCtrl.dispose();
    _pulseCtrl.dispose();
    _logoPulseCtrl.dispose();
    _exitCtrl.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final sw = mq.size.width;
    final sh = mq.size.height;

    final ring1Sz = (sw * 1.08).clamp(300.0, 700.0);
    final ring2Sz = (sw * 0.76).clamp(220.0, 500.0);

    return SizedBox(
      width: sw,
      height: sh,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(painter: _BackgroundPainter()),
          AnimatedBuilder(
            animation: _pulseCtrl,
            builder: (_, __) => Stack(
              alignment: Alignment.center,
              children: [
                _Ring(
                  size: ring1Sz,
                  scale: _r1Scale.value,
                  alpha: _r1Alpha.value,
                  stroke: 1.0,
                ),
                _Ring(
                  size: ring2Sz,
                  scale: _r2Scale.value,
                  alpha: _r2Alpha.value,
                  stroke: 1.2,
                ),
              ],
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _introCtrl,
              builder: (_, __) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _logoPulseCtrl,
                    builder: (_, __) {
                      final scale =
                          _logoScale.value * (1.0 + 0.04 * _logoPulseCtrl.value);
                      return Transform.scale(
                        scale: scale,
                        child: Opacity(
                          opacity: _logoAlpha.value.clamp(0.0, 1.0),
                          child: SvgPicture.asset(
                            'assets/svg/logo-mark.svg',
                            width: 96,
                            height: 96,
                            colorFilter: const ColorFilter.mode(
                              Colors.white70,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  Transform.translate(
                    offset: Offset(0, _groupY.value),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Opacity(
                          opacity: _groupAlpha.value.clamp(0.0, 1.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'THE',
                                style: AppTextStyles.displayMd.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                'GREEN',
                                style: AppTextStyles.displayMd.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Opacity(
                          opacity: _subAlpha.value.clamp(0.0, 1.0),
                          child: Text(
                            'Initialising treatment companion',
                            style: AppTextStyles.bodyMd.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Opacity(
                          opacity: _subAlpha.value.clamp(0.0, 1.0),
                          child: const SizedBox(
                            width: 120,
                            height: 2,
                            child: LinearProgressIndicator(
                              value: null,
                              backgroundColor: Colors.white24,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _introCtrl,
              builder: (_, __) => Opacity(
                opacity: _subAlpha.value.clamp(0.0, 1.0),
                child: Text(
                  '$_kVersion · THERAPIST TABLET',
                  style: AppTextStyles.labelSm.copyWith(
                    color: Colors.white54,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _overlayAlpha,
            builder: (_, __) {
              final a = _overlayAlpha.value;
              if (a <= 0.001) return const SizedBox.shrink();
              return ColoredBox(
                color: const Color(0xFF1A2620).withValues(alpha: a),
                child: const SizedBox.expand(),
              );
            },
          ),
          if (kDebugMode)
            Positioned(
              right: 16,
              bottom: 16,
              child: Row(
                children: [
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white70,
                      backgroundColor: Colors.black.withValues(alpha: 0.35),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                    onPressed: _devSkipToScanner,
                    icon: const Icon(Icons.developer_mode, size: 16),
                    label: const Text('Dev · skip to Scanner'),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white70,
                      backgroundColor: Colors.black.withValues(alpha: 0.35),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                    onPressed: () => context.go('/active-session'),
                    icon: const Icon(Icons.developer_mode, size: 16),
                    label: const Text('Dev · ActiveSession'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _devSkipToScanner() async {
    final repo = await ref.read(deviceTokenRepositoryProvider.future);
    await repo.save('DEV-DUMMY-DEVICE-TOKEN');
    ref.read(apiClientProvider).deviceToken = 'DEV-DUMMY-DEVICE-TOKEN';
    if (!mounted) return;
    context.go('/scanner');
  }
}

class _Ring extends StatelessWidget {
  const _Ring({
    required this.size,
    required this.scale,
    required this.alpha,
    required this.stroke,
  });

  final double size;
  final double scale;
  final double alpha;
  final double stroke;

  @override
  Widget build(BuildContext context) => Transform.scale(
        scale: scale,
        child: SizedBox(
          width: size,
          height: size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: alpha),
                width: stroke,
              ),
            ),
          ),
        ),
      );
}

class _BackgroundPainter extends CustomPainter {
  const _BackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A2620), Color(0xFF2D5548), Color(0xFF3F6B53)],
          stops: [0.0, 0.52, 1.0],
        ).createShader(rect),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment.center,
          radius: 1.05,
          colors: [Colors.transparent, Color(0x44000000)],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
