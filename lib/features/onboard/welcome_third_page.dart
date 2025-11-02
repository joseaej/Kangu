import 'package:flutter/material.dart';
import 'package:kangu/app/theme.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

class WelcomeThirdPage extends StatefulWidget {
  const WelcomeThirdPage({super.key});

  @override
  State<WelcomeThirdPage> createState() => _WelcomeThirdPageState();
}

class _WelcomeThirdPageState extends State<WelcomeThirdPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.bounceOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Lottie.asset(
                    'assets/lottie/verify.json',
                    alignment: Alignment.center,
                    width: 90.w
                  ),
                );
              },
            ),
            SizedBox(height: 5.h),
            Text(
              "Reserva con total tranquilidad",
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              "Perfiles verificados, valoraciones reales y un sistema de reservas claro. ¡Empezamos!",
              style: TextStyle(fontSize: 16.sp, color: AppTheme.offWhiteLogo),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
