import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kangu/app/theme.dart';
import 'package:kangu/features/auth/register_view_model.dart';
import 'package:kangu/shared_widgets/buttons/animated_outline_button.dart';
import 'package:kangu/shared_widgets/linear_divider.dart';
import 'package:kangu/shared_widgets/rectangular_text_form_field.dart';
import 'package:kangu/shared_widgets/snackbars/error_snackbars.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
            child: Consumer<RegisterViewModel>(
              builder: (context, viewmodel, child) {
                if (viewmodel.succses) {
                  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                    context.go("/");
                  });
                }
                if (viewmodel.errorMessage != null) {
                  WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                    context.showErrorSnackBar(viewmodel.errorMessage!);
                  });
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/kangu_logo.png", height: 25.h),
                    SizedBox(height: 5.h),
                    Text(
                      "Crear una cuenta",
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
                        viewmodel.onRegisterButtonPressed(
                          _emailController.text,
                          _passwordController.text,
                        );
                      },
                      text: "Acceder",
                      width: 20.w,
                    ),
                    SizedBox(height: 4.h),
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
                          "¿Ya tienes una cuenta?",
                          style: theme.textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            context.go("/login");
                          },
                          child: Text("Acceder con una cuenta"),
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
