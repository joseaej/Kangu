import 'package:flutter/material.dart';
import 'package:kangu/core/services/service_locator.dart';
import 'package:kangu/features/onboard/page_indicator.dart';
import 'package:kangu/features/onboard/welcome_first_page.dart';
import 'package:kangu/features/onboard/welcome_second_page.dart';
import 'package:kangu/features/onboard/welcome_third_page.dart';
import 'package:kangu/features/onboard/welcome_view_moder.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with TickerProviderStateMixin {
  late WelcomeViewModel _welcomeViewModel;

  @override
  void initState() {
    super.initState();
    _welcomeViewModel = locator<WelcomeViewModel>();
    _welcomeViewModel.init(this);
  }

  @override
  void dispose() {
    _welcomeViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _welcomeViewModel.pageController,
              children: const [
                WelcomeFirstPage(),
                WelcomeSecondPage(),
                WelcomeThirdPage(),
              ],
            ),
          ),
          PageIndicatorWidget(welcomeViewModel: _welcomeViewModel),
        ],
      ),
    );
  }
}
