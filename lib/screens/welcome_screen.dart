import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
          ),
        ),
        child: Stack(children: [
          // Decorative circles
          Positioned(top: -80, right: -80,
            child: Container(width: 280, height: 280,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06)))),
          Positioned(bottom: -100, left: -80,
            child: Container(width: 320, height: 320,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05)))),
          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 2),
                      // Logo
                      Container(
                        width: 100, height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35), width: 1.5),
                          boxShadow: [BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 24, offset: const Offset(0, 8))],
                        ),
                        child: const Icon(Icons.eco_rounded,
                          color: Colors.white, size: 56)),
                      const SizedBox(height: 24),
                      Text('Plantify',
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white, fontSize: 46,
                          fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                      const SizedBox(height: 8),
                      Text('Smart Plant Care',
                        style: GoogleFonts.cairo(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 15, letterSpacing: 3,
                          fontWeight: FontWeight.w300)),
                      const Spacer(flex: 2),
                      // Welcome text
                      Text('مرحباً بك في عالم النباتات',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.cairo(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      Text('اعتنِ بنباتاتك وتعرف عليها بسهولة',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.cairo(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 14, height: 1.5)),
                      const Spacer(),
                      // Start button
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(context,
                          PageRouteBuilder(
                            pageBuilder: (_, __, ___) => const LoginScreen(),
                            transitionsBuilder: (_, anim, __, child) =>
                                FadeTransition(opacity: anim, child: child),
                            transitionDuration: const Duration(milliseconds: 400),
                          )),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 16, offset: const Offset(0, 6))],
                          ),
                          child: Text('ابدأ الآن',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.cairo(
                              color: AppColors.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Sign in link
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text('لديك حساب؟ ', style: GoogleFonts.cairo(
                          color: Colors.white70, fontSize: 14)),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (_) => const LoginScreen())),
                          child: Text('تسجيل الدخول', style: GoogleFonts.cairo(
                            color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
                        ),
                      ]),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
