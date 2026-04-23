import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'onboarding_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscure = true;
  bool _obscure2 = true;
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(textDirection: TextDirection.rtl,
        child: Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.34,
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                  child: Column(children: [
                    const Icon(Icons.eco_rounded, color: Colors.white, size: 44),
                    const SizedBox(height: 10),
                    Text('إنشاء حساب جديد', style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('انضم إلى مجتمعنا وابدأ رحلة العناية بنباتاتك اليوم.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cairo(color: Colors.white70, fontSize: 13)),
                  ]),
                ),
                const SizedBox(height: 28),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  padding: const EdgeInsets.all(28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    _label('الاسم الكامل'),
                    const SizedBox(height: 8),
                    TextField(decoration: InputDecoration(
                      hintText: 'أدخل اسمك الكامل',
                      prefixIcon: const Icon(Icons.person_outline, color: AppColors.primary),
                    )),
                    const SizedBox(height: 16),
                    _label('البريد الإلكتروني'),
                    const SizedBox(height: 8),
                    TextField(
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
                    const SizedBox(height: 16),
                    _label('تأكيد كلمة المرور'),
                    const SizedBox(height: 8),
                    TextField(
                      obscureText: _obscure2,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure2 ? Icons.visibility_off : Icons.visibility,
                            color: AppColors.textLight),
                          onPressed: () => setState(() => _obscure2 = !_obscure2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(children: [
                      Checkbox(
                        value: _agreed,
                        activeColor: AppColors.primary, checkColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        onChanged: (v) => setState(() => _agreed = v ?? false),
                      ),
                      Expanded(child: RichText(
                        text: TextSpan(
                          style: GoogleFonts.cairo(color: AppColors.textMedium, fontSize: 13),
                          children: [
                            const TextSpan(text: 'أوافق على '),
                            TextSpan(text: 'الشروط والأحكام', style: GoogleFonts.cairo(
                              color: AppColors.primary, fontWeight: FontWeight.w600)),
                            const TextSpan(text: ' و'),
                            TextSpan(text: 'سياسة الخصوصية', style: GoogleFonts.cairo(
                              color: AppColors.primary, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      )),
                    ]),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _agreed ? () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const OnboardingScreen())) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.accent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text('إنشاء الحساب', style: GoogleFonts.cairo(
                        color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 16),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('لديك حساب فعلاً؟ ', style: GoogleFonts.cairo(
                        color: AppColors.textMedium, fontSize: 14)),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text('تسجيل دخولك', style: GoogleFonts.cairo(
                          color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14)),
                      ),
                    ]),
                  ]),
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
