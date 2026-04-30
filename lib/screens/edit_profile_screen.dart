import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String email;
  const EditProfileScreen({super.key, required this.name, required this.email});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _nameCtrl = TextEditingController(text: widget.name);
  late final _emailCtrl = TextEditingController(text: widget.email);
  final _bioCtrl = TextEditingController(text: 'عاشق النباتات 🌿');
  final _phoneCtrl = TextEditingController(text: '+20 1234567890');
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose();
    _bioCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: Column(children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                begin: Alignment.topLeft, end: Alignment.bottomRight)),
            child: SafeArea(bottom: false, child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 17))),
                const Spacer(),
                Text('تعديل الملف الشخصي', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                const Spacer(),
                const SizedBox(width: 36),
              ]),
            )),
          ),
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              _label('الاسم الكامل'),
              const SizedBox(height: 8),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText: 'أدخل اسمك',
                  prefixIcon: const Icon(Icons.person_outline, color: AppColors.primary))),
              const SizedBox(height: 16),
              _label('البريد الإلكتروني'),
              const SizedBox(height: 8),
              TextField(
                controller: _emailCtrl,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'example@mail.com',
                  prefixIcon: const Icon(Icons.email_outlined, color: AppColors.primary))),
              const SizedBox(height: 16),
              _label('رقم الهاتف'),
              const SizedBox(height: 8),
              TextField(
                controller: _phoneCtrl,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '+20 ...',
                  prefixIcon: const Icon(Icons.phone_outlined, color: AppColors.primary))),
              const SizedBox(height: 16),
              _label('نبذة عني'),
              const SizedBox(height: 8),
              TextField(
                controller: _bioCtrl,
                maxLines: 3,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'اكتب نبذة قصيرة عنك...',
                  prefixIcon: const Icon(Icons.edit_note, color: AppColors.primary))),
            ]),
          )),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12, offset: const Offset(0, -4))]),
            child: SizedBox(width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  padding: const EdgeInsets.symmetric(vertical: 16)),
                child: _loading
                  ? const SizedBox(width: 22, height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.white)))
                  : Text('حفظ التغييرات', style: GoogleFonts.cairo(
                      fontWeight: FontWeight.w800, fontSize: 16)))),
          ),
        ]),
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('تم حفظ التغييرات ✅', style: GoogleFonts.cairo(color: Colors.white)),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
      Navigator.pop(context, _nameCtrl.text);
    }
  }

  Widget _label(String t) => Align(alignment: Alignment.centerRight,
    child: Text(t, style: GoogleFonts.cairo(
      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)));
}
