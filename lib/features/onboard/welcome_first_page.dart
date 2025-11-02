import 'package:flutter/material.dart';
import 'package:kangu/app/theme.dart';
import 'package:sizer/sizer.dart';

class WelcomeFirstPage extends StatefulWidget {
  const WelcomeFirstPage({super.key});

  @override
  State<WelcomeFirstPage> createState() => _WelcomeFirstPageState();
}

class _WelcomeFirstPageState extends State<WelcomeFirstPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.bounceOut,
      ),
    );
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
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 5.h,),
              AnimatedBuilder(
                animation: _scaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Image.asset("assets/images/Kangu_logo_no_bg.png"),
                  );
                },
              ),
              SizedBox(height: 5.h),
              Text(
                "¡Bienvenido/a a Kangu!",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2.h),
              Text(
                "Encuentra cuidadores de confianza para lo que más quieres. Fácil, rápido y seguro.",
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppTheme.offWhiteLogo,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}