import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _slide = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
            ),
          ),
        ),
        Positioned(top: -60, right: -60,
          child: Container(width: 280, height: 280,
            decoration: BoxDecoration(shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.07)))),
        Positioned(bottom: -100, left: -80,
          child: Container(width: 320, height: 320,
            decoration: BoxDecoration(shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.05)))),
        Center(
          child: FadeTransition(opacity: _fade,
            child: SlideTransition(position: _slide,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1.5),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 20, offset: const Offset(0, 8))],
                  ),
                  child: const Icon(Icons.eco_rounded, color: Colors.white, size: 54),
                ),
                const SizedBox(height: 28),
                Text('Plantify', style: GoogleFonts.playfairDisplay(
                  color: Colors.white, fontSize: 44, fontWeight: FontWeight.w700, letterSpacing: 1)),
                const SizedBox(height: 6),
                Text('Smart Plant Care', style: GoogleFonts.cairo(
                  color: Colors.white70, fontSize: 15, letterSpacing: 2.5)),
                const SizedBox(height: 70),
                Text('مرحباً بك في عالم النباتات', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 14),
                Text('اعتنِ بنباتاتك وتعرف عليها بسهولة', style: GoogleFonts.cairo(
                  color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 60),
                GestureDetector(
                  onTap: () => Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen())),
                  child: Container(
                    width: 220,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 16, offset: const Offset(0, 6))],
                    ),
                    child: Text('ابدأ الآن', textAlign: TextAlign.center,
                      style: GoogleFonts.cairo(color: AppColors.primary,
                        fontSize: 18, fontWeight: FontWeight.w800)),
                  ),
                ),
              ]),
            )),
        ),
      ]),
    );
  }
}
