import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _currentPage = 0;

  final _pages = const [
    _OnboardingData(
      emoji: '🔬',
      title: 'AI Crop Scanner',
      description: 'Instantly detect crop diseases, pests, and nutrient deficiency using advanced AI models',
      color: Color(0xFF2E7D32),
    ),
    _OnboardingData(
      emoji: '🌦️',
      title: 'Smart Forecasting',
      description: 'Predict disease outbreaks 3-10 days in advance based on weather and soil analysis',
      color: Color(0xFF1E88E5),
    ),
    _OnboardingData(
      emoji: '🗣️',
      title: 'AI Voice Assistant',
      description: 'Ask farming questions in your language and get instant expert guidance',
      color: Color(0xFFFFA726),
    ),
    _OnboardingData(
      emoji: '🛒',
      title: 'Agri Marketplace',
      description: 'Buy fertilizers, pesticides, and seeds directly from trusted suppliers',
      color: Color(0xFF43A047),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF5F9F5), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Skip', style: TextStyle(
                      fontFamily: 'Poppins', fontSize: 15, fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    )),
                  ),
                ),
              ),

              // Pages
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Emoji with colored circle
                          Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: page.color.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(page.emoji, style: const TextStyle(fontSize: 64)),
                            ),
                          ),
                          const SizedBox(height: 48),
                          Text(
                            page.title,
                            style: const TextStyle(
                              fontFamily: 'Poppins', fontSize: 28,
                              fontWeight: FontWeight.w800, color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            page.description,
                            style: const TextStyle(
                              fontFamily: 'Poppins', fontSize: 15,
                              color: AppColors.textSecondary, height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Indicators + Button
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: Column(
                  children: [
                    // Dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: index == _currentPage ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: index == _currentPage
                                ? AppColors.primary
                                : AppColors.border,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 32),

                    // Action Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_currentPage < _pages.length - 1) {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutCubic,
                            );
                          } else {
                            context.go('/login');
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          _currentPage == _pages.length - 1
                              ? 'Get Started 🚀'
                              : 'Next',
                          style: const TextStyle(
                            fontFamily: 'Poppins', fontSize: 16,
                            fontWeight: FontWeight.w600, color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingData {
  final String emoji;
  final String title;
  final String description;
  final Color color;

  const _OnboardingData({
    required this.emoji,
    required this.title,
    required this.description,
    required this.color,
  });
}
