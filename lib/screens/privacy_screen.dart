import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});
  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool _locationAccess = true;
  bool _cameraAccess = true;
  bool _analyticsData = false;
  bool _personalized = true;
  bool _twoFactor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          Container(color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.textDark)),
              const SizedBox(width: 14),
              Text('الخصوصية والأمان', style: GoogleFonts.cairo(
                fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            ])),
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              _sectionLabel('صلاحيات التطبيق'),
              const SizedBox(height: 10),
              _settingsCard([
                _toggleItem(Icons.location_on_outlined, 'الوصول للموقع',
                  'لتحديد المناخ المناسب لنباتاتك',
                  _locationAccess, (v) => setState(() => _locationAccess = v)),
                _divider(),
                _toggleItem(Icons.camera_alt_outlined, 'الوصول للكاميرا',
                  'للتعرف على النباتات بالصور',
                  _cameraAccess, (v) => setState(() => _cameraAccess = v)),
              ]),

              const SizedBox(height: 20),
              _sectionLabel('بيانات الخصوصية'),
              const SizedBox(height: 10),
              _settingsCard([
                _toggleItem(Icons.analytics_outlined, 'بيانات الاستخدام',
                  'مساعدتنا في تحسين التطبيق',
                  _analyticsData, (v) => setState(() => _analyticsData = v)),
                _divider(),
                _toggleItem(Icons.tune, 'توصيات مخصصة',
                  'تجربة مخصصة بناءً على اهتماماتك',
                  _personalized, (v) => setState(() => _personalized = v)),
              ]),

              const SizedBox(height: 20),
              _sectionLabel('أمان الحساب'),
              const SizedBox(height: 10),
              _settingsCard([
                _toggleItem(Icons.security, 'التحقق بخطوتين',
                  'حماية إضافية لحسابك',
                  _twoFactor, (v) => setState(() => _twoFactor = v)),
                _divider(),
                _actionItem(Icons.password, 'تغيير كلمة المرور', () => _showChangePass(context)),
                _divider(),
                _actionItem(Icons.delete_outline, 'حذف الحساب',
                  () {}, isDestructive: true),
              ]),

              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.2))),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.shield_outlined, color: AppColors.primary, size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: Text(
                    'بياناتك محمية ولن يتم مشاركتها مع أطراف ثالثة دون إذنك.',
                    style: GoogleFonts.cairo(color: AppColors.primary, fontSize: 12, height: 1.5))),
                ]),
              ),
            ]),
          )),
        ])),
      ),
    );
  }

  void _showChangePass(BuildContext context) {
    final ctrl = TextEditingController();
    final ctrl2 = TextEditingController();
    showModalBottomSheet(context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Directionality(textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            decoration: const BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
            padding: const EdgeInsets.all(20),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(2))),
              Text('تغيير كلمة المرور', style: GoogleFonts.cairo(
                fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              TextField(controller: ctrl, obscureText: true, textDirection: TextDirection.ltr,
                decoration: InputDecoration(hintText: 'كلمة المرور الجديدة',
                  prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary))),
              const SizedBox(height: 12),
              TextField(controller: ctrl2, obscureText: true, textDirection: TextDirection.ltr,
                decoration: InputDecoration(hintText: 'تأكيد كلمة المرور',
                  prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary))),
              const SizedBox(height: 16),
              SizedBox(width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('تم تغيير كلمة المرور ✅',
                        style: GoogleFonts.cairo(color: Colors.white)),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: Text('حفظ', style: GoogleFonts.cairo(
                    color: Colors.white, fontWeight: FontWeight.w700)))),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String t) => Text(t, style: GoogleFonts.cairo(
    fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textLight));

  Widget _settingsCard(List<Widget> children) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 8, offset: const Offset(0, 2))]),
    child: Column(children: children));

  Widget _toggleItem(IconData icon, String title, String sub, bool val, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.primary, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: GoogleFonts.cairo(fontWeight: FontWeight.w600, fontSize: 14)),
          Text(sub, style: GoogleFonts.cairo(fontSize: 11, color: AppColors.textLight)),
        ])),
        Switch(value: val, onChanged: onChanged,
          activeThumbColor: AppColors.primary, activeTrackColor: AppColors.accentLight),
      ]),
    );
  }

  Widget _actionItem(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDestructive ? const Color(0xFFFFEBEE) : AppColors.accentLight,
              borderRadius: BorderRadius.circular(10)),
            child: Icon(icon,
              color: isDestructive ? const Color(0xFFE53935) : AppColors.primary, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w600, fontSize: 14,
            color: isDestructive ? const Color(0xFFE53935) : AppColors.textDark))),
          Icon(Icons.chevron_left,
            color: isDestructive ? const Color(0xFFE53935) : AppColors.textLight, size: 20),
        ]),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, indent: 56, color: Color(0xFFF0F0F0));
}
