import 'package:flutter/material.dart';
import 'package:kangu/core/services/shared_preferences_service.dart';

class WelcomeViewModel with ChangeNotifier {
  late PageController pageController = PageController();
  late TabController tabController;
  final SharedPreferencesService _prefsService;
  final int pageCount = 3;

  int get _currentPageIndex =>
      pageController.hasClients && pageController.page != null
      ? pageController.page!.round()
      : 0;

  bool get isOnFirstPage => _currentPageIndex == 0;
  bool get isOnLastPage => _currentPageIndex == pageCount - 1;

  WelcomeViewModel({required SharedPreferencesService prefsService})
    : _prefsService = prefsService;

  void init(TickerProvider vsync) {
    tabController = TabController(length: 3, vsync: vsync);
    pageController.addListener(() {
      final newPageIndex = pageController.page?.round() ?? 0;

      if (newPageIndex != tabController.index) {
        tabController.animateTo(newPageIndex);
      }

      notifyListeners();
    });
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
    tabController.dispose();
  }

  void onNextPressed() {
    if (_currentPageIndex < pageCount - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeIn,
      );
    }
  }

  void onBackPressed() {
    if (_currentPageIndex > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeIn,
      );
    }
  }

  void onContinuePress(){
    _prefsService.setCompletedWelcomeOnBoarding();
  }
}
