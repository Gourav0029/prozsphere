import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../constants/theme.dart';
import '../widgets/purple_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    if (_currentPage == 0) {
      _pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              // PAGE 1
              _buildPage(
                illustration: _buildPage1Illustration(),
                title: 'Discover Verified Experts Instantly',
                subtitle:
                    'CA, Lawyers, Doctors, Architects all in one place. Find trusted professionals in Finance, Legal, Healthcare & Infrastructure.',
              ),
              // PAGE 2
              _buildPage(
                illustration: _buildPage2Illustration(),
                title: 'Book Appointments, On Your Time',
                subtitle:
                    'Check real-time availability and book virtual or in-person appointments instantly.',
              ),
            ],
          ),
          Positioned(
            top: 50,
            right: 16,
            child: TextButton(
              onPressed: () => context.go('/login'),
              child: Text(
                'Skip',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textGrey,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _pageController,
                  count: 2,
                  effect: const WormEffect(
                    dotColor: AppTheme.accentColor,
                    activeDotColor: AppTheme.primaryColor,
                    dotHeight: 8,
                    dotWidth: 8,
                  ),
                ),
                const SizedBox(height: 24),
                PurpleButton(
                  label: _currentPage == 0 ? 'Next' : 'Get Started',
                  onPressed: _onNextPressed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage({
    required Widget illustration,
    required String title,
    required String subtitle,
  }) {
    return Column(
      children: [
        Container(
          height: 280,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppTheme.primaryColor, AppTheme.darkPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: SafeArea(
            child: Center(child: illustration),
          ),
        ),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.textGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPage1Illustration() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildAvatarCircle(Icons.medical_services, AppTheme.successGreen),
        const SizedBox(width: 8),
        _buildAvatarCircle(Icons.gavel, AppTheme.textDark),
        const SizedBox(width: 8),
        _buildAvatarCircle(Icons.calculate, AppTheme.primaryColor),
      ],
    );
  }

  Widget _buildPage2Illustration() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildAvatarCircle(Icons.calendar_month, AppTheme.accentColor),
        const SizedBox(width: 16),
        _buildAvatarCircle(Icons.access_time, AppTheme.accentColor),
      ],
    );
  }

  Widget _buildAvatarCircle(IconData icon, Color color) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: AppTheme.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.primaryColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowColorStrong,
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Icon(icon, color: color, size: 30),
    );
  }
}

