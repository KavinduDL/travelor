import 'dart:async';
import 'package:flutter/material.dart';
import 'package:travelor/screens/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Forest & Fields palette
  static const Color forestDark = Color(0xFF1B4332);
  static const Color forestMid = Color(0xFF2D6A4F);
  static const Color forestLight = Color(0xFF74C69D);
  static const Color sunGold = Color(0xFFF9C74F);
  static const Color coral = Color(0xFFFF6B6B);
  static const Color background = Color(0xFFFAFDF7);

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    // ── Fade + scale in animation ──────────────────────────────────────
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);

    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );

    _animController.forward();

    // ── Navigate after 3 seconds ───────────────────────────────────────
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return; // safety check before using context
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Outer glow ring
                Container(
                  width: 216,
                  height: 216,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: forestLight.withOpacity(0.25),
                  ),
                  child: Center(
                    // Inner logo circle
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/logo.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // App name
                const Text(
                  "Travelor",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: forestDark,
                    letterSpacing: 2.0,
                  ),
                ),

                const SizedBox(height: 8),

                // Tagline
                const Text(
                  "Explore. Discover. Stay.",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: forestMid,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 32),

                // Accent dot row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dot(sunGold),
                    const SizedBox(width: 8),
                    _dot(forestLight),
                    const SizedBox(width: 8),
                    _dot(coral),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
