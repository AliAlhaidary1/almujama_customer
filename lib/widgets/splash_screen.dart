import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// شاشة بداية واحدة فقط — خلفية كحلية سادة (نفس لون الـ Native)
/// شعار المجمع الأبيض بظهور بصري بسيط دون أي انتظار اصطناعي.
class BrandSplashScreen extends StatefulWidget {
  const BrandSplashScreen({super.key, this.onComplete});

  final VoidCallback? onComplete;

  @override
  State<BrandSplashScreen> createState() => _BrandSplashScreenState();
}

class _BrandSplashScreenState extends State<BrandSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fade = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
    );
    _scale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.0, 0.75, curve: Curves.easeOutCubic),
      ),
    );
    _c.forward();
    _c.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryNavy,
      body: Center(
        child: Semantics(
          label: 'المجمع',
          image: true,
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: const Image(
                image: AssetImage('assets/brand/al-majma-logo-white.png'),
                width: 260,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
