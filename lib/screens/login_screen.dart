import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'register_screen.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;
  final _emailCtrl = TextEditingController(text: 'example@mail.com');
  final _passCtrl = TextEditingController(text: '••••••••');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(textDirection: TextDirection.rtl,
        child: Stack(children: [
          // Top green header
          Container(
            height: MediaQuery.of(context).size.height * 0.38,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Column(children: [
                    const Icon(Icons.eco_rounded, color: Colors.white, size: 48),
                    const SizedBox(height: 12),
                    Text('Plantify', style: GoogleFonts.playfairDisplay(
                      color: Colors.white, fontSize: 30, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('مرحباً بك في عالم النبات', style: GoogleFonts.cairo(
                      color: Colors.white.withValues(alpha: 0.85), fontSize: 15)),
                  ]),
                ),
                const SizedBox(height: 36),
                // Card
                Margin(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 24, offset: const Offset(0, 8))],
                    ),
                    padding: const EdgeInsets.all(28),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Text('مرحباً ثانيةً', style: GoogleFonts.cairo(
                        fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                      const SizedBox(height: 4),
                      Text('هل لديك حساب؟ تسجيل الدخول', style: GoogleFonts.cairo(
                        color: AppColors.textLight, fontSize: 13)),
                      const SizedBox(height: 28),
                      _label('البريد الإلكتروني'),
                      const SizedBox(height: 8),
                      TextField(controller: _emailCtrl,
                        textDirection: TextDirection.ltr,
                        decoration: InputDecoration(
                          hintText: 'example@mail.com',
                          prefixIcon: const Icon(Icons.email_outlined, color: AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _label('كلمة المرور'),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscure,
                        textDirection: TextDirection.ltr,
                        decoration: InputDecoration(
                          hintText: '••••••••',
                          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                          suffixIcon: IconButton(
                            icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
                              color: AppColors.textLight),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(alignment: Alignment.centerLeft,
                        child: TextButton(onPressed: () {},
                          child: Text('نسيت كلمة المرور؟', style: GoogleFonts.cairo(
                            color: AppColors.primary, fontSize: 13)))),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (_) => const MainShell())),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text('دخول', style: GoogleFonts.cairo(
                          color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 20),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text('ليس لديك حساب؟ ', style: GoogleFonts.cairo(
                          color: AppColors.textMedium, fontSize: 14)),
                        GestureDetector(
                          onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const RegisterScreen())),
                          child: Text('سجّل الآن', style: GoogleFonts.cairo(
                            color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14)),
                        ),
                      ]),
                    ]),
                  ),
                ),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _label(String text) => Text(text, textAlign: TextAlign.right,
    style: GoogleFonts.cairo(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark));
}

class Margin extends StatelessWidget {
  final Widget child;
  final EdgeInsets margin;
  const Margin({super.key, required this.child, required this.margin});
  @override
  Widget build(BuildContext context) => Padding(padding: margin, child: child);
}
