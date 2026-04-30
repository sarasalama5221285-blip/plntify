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
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscure = true;
  bool _obscure2 = true;
  bool _agreed = false;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose();
    _passCtrl.dispose(); _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(textDirection: TextDirection.rtl,
        child: Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.36,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF1B5E20), Color(0xFF388E3C)])),
          ),
          SafeArea(child: SingleChildScrollView(
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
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
                  color: Colors.white, borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24, offset: const Offset(0, 8))]),
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    _label('الاسم الكامل'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _nameCtrl,
                      validator: (v) => v!.isEmpty ? 'أدخل اسمك' : null,
                      decoration: InputDecoration(
                        hintText: 'أدخل اسمك الكامل',
                        prefixIcon: const Icon(Icons.person_outline, color: AppColors.primary)),
                    ),
                    const SizedBox(height: 16),
                    _label('البريد الإلكتروني'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _emailCtrl,
                      textDirection: TextDirection.ltr,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v!.isEmpty) return 'أدخل بريدك الإلكتروني';
                        if (!v.contains('@')) return 'بريد إلكتروني غير صحيح';
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: 'example@mail.com',
                        prefixIcon: const Icon(Icons.email_outlined, color: AppColors.primary)),
                    ),
                    const SizedBox(height: 16),
                    _label('كلمة المرور'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _passCtrl,
                      obscureText: _obscure,
                      textDirection: TextDirection.ltr,
                      validator: (v) {
                        if (v!.isEmpty) return 'أدخل كلمة المرور';
                        if (v.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
                            color: AppColors.textLight),
                          onPressed: () => setState(() => _obscure = !_obscure))),
                    ),
                    const SizedBox(height: 16),
                    _label('تأكيد كلمة المرور'),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _confirmCtrl,
                      obscureText: _obscure2,
                      textDirection: TextDirection.ltr,
                      validator: (v) {
                        if (v!.isEmpty) return 'أكّد كلمة المرور';
                        if (v != _passCtrl.text) return 'كلمة المرور غير متطابقة';
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure2 ? Icons.visibility_off : Icons.visibility,
                            color: AppColors.textLight),
                          onPressed: () => setState(() => _obscure2 = !_obscure2))),
                    ),
                    const SizedBox(height: 18),
                    // Password strength indicator
                    _PasswordStrength(password: _passCtrl.text),
                    const SizedBox(height: 14),
                    // Terms checkbox
                    Row(children: [
                      Checkbox(
                        value: _agreed,
                        activeColor: AppColors.primary,
                        checkColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                        onChanged: (v) => setState(() => _agreed = v ?? false)),
                      Expanded(child: RichText(text: TextSpan(
                        style: GoogleFonts.cairo(color: AppColors.textMedium, fontSize: 13),
                        children: [
                          const TextSpan(text: 'أوافق على '),
                          TextSpan(text: 'الشروط والأحكام', style: GoogleFonts.cairo(
                            color: AppColors.primary, fontWeight: FontWeight.w600)),
                          const TextSpan(text: ' و'),
                          TextSpan(text: 'سياسة الخصوصية', style: GoogleFonts.cairo(
                            color: AppColors.primary, fontWeight: FontWeight.w600)),
                        ]))),
                    ]),
                    const SizedBox(height: 20),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: ElevatedButton(
                        onPressed: _agreed ? _submit : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _agreed ? AppColors.primary : AppColors.textLight,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          padding: const EdgeInsets.symmetric(vertical: 16)),
                        child: _loading
                          ? const SizedBox(width: 22, height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)))
                          : Text('إنشاء الحساب', style: GoogleFonts.cairo(
                              color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('لديك حساب فعلاً؟ ', style: GoogleFonts.cairo(
                        color: AppColors.textMedium, fontSize: 14)),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text('تسجيل دخولك', style: GoogleFonts.cairo(
                          color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14))),
                    ]),
                  ]),
                ),
              ),
              const SizedBox(height: 40),
            ]),
          )),
        ]),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _loading = false);
      Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    }
  }

  Widget _label(String text) => Text(text, textAlign: TextAlign.right,
    style: GoogleFonts.cairo(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark));
}

class _PasswordStrength extends StatelessWidget {
  final String password;
  const _PasswordStrength({required this.password});

  int get _strength {
    if (password.isEmpty) return 0;
    int s = 0;
    if (password.length >= 6) s++;
    if (password.length >= 10) s++;
    if (password.contains(RegExp(r'[A-Z]'))) s++;
    if (password.contains(RegExp(r'[0-9]'))) s++;
    if (password.contains(RegExp(r'[!@#$%^&*]'))) s++;
    return s;
  }

  String get _label {
    switch (_strength) {
      case 0: case 1: return 'ضعيفة';
      case 2: case 3: return 'متوسطة';
      default: return 'قوية';
    }
  }

  Color get _color {
    switch (_strength) {
      case 0: case 1: return const Color(0xFFE53935);
      case 2: case 3: return const Color(0xFFF57F17);
      default: return const Color(0xFF2E7D32);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Row(children: List.generate(5, (i) => Expanded(child: Container(
          height: 4,
          margin: EdgeInsets.only(left: i < 4 ? 4 : 0),
          decoration: BoxDecoration(
            color: i < _strength ? _color : const Color(0xFFEEEEEE),
            borderRadius: BorderRadius.circular(4)),
        ))))),
        const SizedBox(width: 10),
        Text(_label, style: GoogleFonts.cairo(color: _color, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    ]);
  }
}
