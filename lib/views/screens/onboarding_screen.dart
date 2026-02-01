import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<OnboardingPage> onboardingPages = [
    OnboardingPage(
      title: 'Fast Delivery',
      description:
          'Get your packages delivered quickly with our trusted delivery partners',
  icon: Icons.bolt,
      color: const Color(0xFF00D084),
    ),
    OnboardingPage(
      title: 'Real-time Tracking',
      description:
          'Track your delivery in real-time with live GPS updates and driver location',
      icon: Icons.location_on,
      color: const Color(0xFF0066FF),
    ),
    OnboardingPage(
      title: 'Affordable Pricing',
      description:
          'Competitive rates with transparent pricing, no hidden charges',
      icon: Icons.local_offer,
      color: const Color(0xFFFFA500),
    ),
    OnboardingPage(
      title: 'Safe & Secure',
      description:
          'Your packages are insured and handled with care by professionals',
      icon: Icons.verified_user,
      color: const Color(0xFF9B59B6),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToHome() {
  Get.offAllNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: onboardingPages.length,
              itemBuilder: (context, index) {
                return OnboardingPageWidget(
                  page: onboardingPages[index],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppTheme.xl),
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: onboardingPages.length,
                  effect: const ExpandingDotsEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    activeDotColor: AppTheme.accent,
                    dotColor: AppTheme.border,
                  ),
                ),
                const SizedBox(height: AppTheme.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentPage > 0)
                      TextButton(
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          'Back',
                          style: AppTheme.label.copyWith(
                            color: AppTheme.textLight,
                          ),
                        ),
                      )
                    else
                      const SizedBox(width: 60),
                    if (_currentPage < onboardingPages.length - 1)
                      ElevatedButton(
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.xl,
                            vertical: AppTheme.lg,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusMd),
                          ),
                        ),
                        child: Text(
                          'Next',
                          style: AppTheme.label.copyWith(
                            color: AppTheme.primary,
                          ),
                        ),
                      )
                    else
                      ElevatedButton(
                        onPressed: _navigateToHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppTheme.xl,
                            vertical: AppTheme.lg,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusMd),
                          ),
                        ),
                        child: Text(
                          'Get Started',
                          style: AppTheme.label.copyWith(
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class OnboardingPageWidget extends StatefulWidget {
  final OnboardingPage page;

  const OnboardingPageWidget({Key? key, required this.page}) : super(key: key);

  @override
  State<OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<OnboardingPageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0, end: 20).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _floatAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatAnimation.value),
                child: child,
              );
            },
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: widget.page.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              ),
              child: Center(
                child: Icon(
                  widget.page.icon,
                  size: 80,
                  color: widget.page.color,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppTheme.xxl),
          Text(
            widget.page.title,
            style: AppTheme.h2.copyWith(
              fontSize: 32,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.lg),
          Text(
            widget.page.description,
            style: AppTheme.body.copyWith(
              color: AppTheme.textLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
