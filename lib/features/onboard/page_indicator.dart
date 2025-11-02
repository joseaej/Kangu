import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kangu/features/onboard/welcome_view_moder.dart';

class PageIndicatorWidget extends StatefulWidget {
  final WelcomeViewModel welcomeViewModel;
  const PageIndicatorWidget({super.key, required this.welcomeViewModel});

  @override
  State<PageIndicatorWidget> createState() => _PageIndicatorWidgetState();
}

class _PageIndicatorWidgetState extends State<PageIndicatorWidget> {
  @override
  void initState() {
    super.initState();
    widget.welcomeViewModel.addListener(_onViewModelUpdate);
  }

  @override
  void dispose() {
    widget.welcomeViewModel.removeListener(_onViewModelUpdate);
    super.dispose();
  }

  void _onViewModelUpdate() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool isOnFirstPage = widget.welcomeViewModel.isOnFirstPage;
    final bool isOnLastPage = widget.welcomeViewModel.isOnLastPage;

    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color borderColor = primaryColor.withValues(alpha:0.5);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedOpacity(
            opacity: isOnFirstPage ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 200),

            child: IgnorePointer(
              ignoring: isOnFirstPage,
              child: IconButton.outlined(
                onPressed: widget.welcomeViewModel.onBackPressed,
                icon: const Icon(Icons.arrow_back),
                style: IconButton.styleFrom(
                  foregroundColor: primaryColor,
                  side: BorderSide(style: BorderStyle.none, color: borderColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: TabPageSelector(
              controller: widget.welcomeViewModel.tabController,
              color: Colors.transparent,
              selectedColor: primaryColor,
              borderStyle: BorderStyle.solid,
              indicatorSize: 8.0,
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              AnimatedOpacity(
                opacity: isOnLastPage ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: IgnorePointer(
                  ignoring: isOnLastPage,
                  child: IconButton.outlined(
                    onPressed: widget.welcomeViewModel.onNextPressed,
                    icon: const Icon(Icons.arrow_forward),
                    style: IconButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: BorderSide(
                        style: BorderStyle.none,
                        color: borderColor,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),

              AnimatedOpacity(
                opacity: isOnLastPage ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: IgnorePointer(
                  ignoring: !isOnLastPage,
                  child: TextButton(
                    onPressed: () {
                      widget.welcomeViewModel.onContinuePress();
                      context.go("/login");
                    },
                    style: TextButton.styleFrom(foregroundColor: primaryColor),
                    child: const Text(
                      "Comenzar",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
