import 'package:flutter/material.dart';
import 'package:deshexplorer/features/auth/auth_pages.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Theme.of(context).primaryColor, Theme.of(context).primaryColor.withOpacity(0.7)],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.explore, size: 80, color: Colors.white),
              SizedBox(height: 24),
              Text('DeshExplorer', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 8),
              Text('Discover Bangladesh', style: TextStyle(fontSize: 16, color: Colors.white70)),
              SizedBox(height: 48),
              CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {'title': 'Explore Bangladesh', 'description': 'Discover the hidden gems of Bangladesh', 'icon': Icons.explore, 'color': const Color(0xFF00A86B)},
    {'title': 'Plan Your Trip', 'description': 'Book hotels and tickets easily', 'icon': Icons.travel_explore, 'color': const Color(0xFF1E3A8A)},
    {'title': 'Live Navigation', 'description': 'Get real-time navigation', 'icon': Icons.map, 'color': const Color(0xFFFF6B35)},
    {'title': 'Save Money', 'description': 'Use cost estimator for budgeting', 'icon': Icons.savings, 'color': const Color(0xFF9C27B0)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return Container(
                color: page['color'],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: Icon(page['icon'], size: 70, color: Colors.white),
                    ),
                    const SizedBox(height: 40),
                    Text(page['title'], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(page['description'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom: 50,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(_pages.length, (index) => Container(
                  height: 10,
                  width: _currentPage == index ? 30 : 10,
                  margin: const EdgeInsets.only(right: 5),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: _currentPage == index ? _pages[_currentPage]['color'] : Colors.white),
                ))),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage == _pages.length - 1) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                      } else {
                        _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.ease);
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: _pages[_currentPage]['color'], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
                    child: Text(_currentPage == _pages.length - 1 ? 'Get Started' : 'Next', style: const TextStyle(fontSize: 16)),
                  ),
                ),
                if (_currentPage != _pages.length - 1)
                  TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), child: const Text('Skip', style: TextStyle(color: Colors.white70))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
