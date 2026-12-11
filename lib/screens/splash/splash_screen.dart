import 'dart:async';

import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/widgets/app_loading.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onCompleted,
  });

  final VoidCallback onCompleted;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.splashEntrance,
    );

    _opacity = _controller.drive(
      CurveTween(curve: Curves.easeOut),
    );

    _slide = _controller.drive(
      Tween<Offset>(
        begin: const Offset(0, 0.12),
        end: Offset.zero,
      ).chain(
        CurveTween(curve: Curves.easeOutCubic),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _start(),
    );
  }

  Future<void> _start() async {
    if (!mounted) return;

    try {
      await precacheImage(AppAssets.logoLongImage, context).timeout(
        const Duration(seconds: 2),
      );
    } catch (error) {
      debugPrint("Splash logo preload: $error");
    } finally {
      FlutterNativeSplash.remove();
    }

    if (!mounted) return;

    if (MediaQuery.of(context).disableAnimations) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }

    _timer = Timer(AppDurations.splashHold, () {
      if (mounted) widget.onCompleted();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.page,
                ),
                child: FadeTransition(
                  opacity: _opacity,
                  child: SlideTransition(
                    position: _slide,
                    child: Image(
                      image: AppAssets.logoLongImage,
                      width: 280,
                      fit: BoxFit.contain,
                      errorBuilder: (_, error, stack) => Text(
                        "SahaYatra",
                        style: textTheme.headlineMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: AppSpacing.xxl,
                ),
                child: FadeTransition(
                  opacity: _opacity,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 35,
                        height: 35,
                        child: AppLoadingM3E(),
                      ),

                      const SizedBox(height: AppSpacing.md),

                      Text(
                        "Getting things ready...",
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
