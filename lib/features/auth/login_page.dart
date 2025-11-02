import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kangu/app/theme.dart';
import 'package:kangu/features/auth/login_view_model.dart';
import 'package:kangu/shared_widgets/buttons/animated_outline_button.dart';
import 'package:kangu/shared_widgets/linear_divider.dart';
import 'package:kangu/shared_widgets/rectangular_text_form_field.dart';
import 'package:kangu/shared_widgets/snackbars/error_snackbars.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: 100.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Consumer<LoginViewModel>(
              builder: (context, viewModel, child) {
                if (viewModel.succses) {
                  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                    context.go("/");
                  });
                }
                if (viewModel.errorMessage!=null) {
                  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                    context.showErrorSnackBar(viewModel.errorMessage!);
                  });
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/kangu_logo.png", height: 25.h),
                    SizedBox(height: 5.h),
                    Text(
                      "Incia sesión con tu cuenta",
                      textAlign: TextAlign.left,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    rectangularTextField(controller: _emailController),
                    SizedBox(height: 2.h),
                    RectangularPasswordTextFormField(
                      controller: _passwordController,
                    ),
                    SizedBox(height: 1.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text("¿Olvidaste tu contraseña?"),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    MinimalistOutlineButton(
                      onPressed: () {
                        viewModel.onLoginButtonPressed(
                          _emailController.text,
                          _passwordController.text,
                        );
                      },
                      text: "Acceder",
                      width: 20.w,
                    ),
                    SizedBox(height: 3.h),
                    lineWithText(text: "o"),
                    SizedBox(height: 2.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 5.w,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 15.w,
                            height: 5.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.0),
                            decoration: BoxDecoration(
                              color: AppTheme.secundayAppColor.withValues(
                                alpha: 0.9,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Image.asset(
                              "assets/icons/google_icon_no_bg.png",
                              height: 3.h,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 15.w,
                            height: 5.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.0),
                            decoration: BoxDecoration(
                              color: AppTheme.secundayAppColor.withValues(
                                alpha: 0.9,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Image.asset(
                              "assets/icons/google_icon_no_bg.png",
                              height: 3.h,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 15.w,
                            height: 5.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.0),
                            decoration: BoxDecoration(
                              color: AppTheme.secundayAppColor.withValues(
                                alpha: 0.9,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Image.asset(
                              "assets/icons/google_icon_no_bg.png",
                              height: 3.h,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "¿No tienes una cuenta?",
                          style: theme.textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            context.go("/register");
                          },
                          child: Text("Regístrate aquí"),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
