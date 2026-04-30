import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'language_screen.dart';
import 'privacy_screen.dart';
import 'support_screen.dart';
import 'edit_profile_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  String _userName = 'المستخدم الفاني';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Directionality(textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            child: Column(children: [

              // ── Profile header ──
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)])),
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
                child: Column(children: [
                  GestureDetector(
                    onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen())),
                    child: Stack(children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: const Icon(Icons.person, color: Colors.white, size: 48)),
                      Positioned(bottom: 0, left: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.edit, color: AppColors.primary, size: 14))),
                    ]),
                  ),
                  const SizedBox(height: 12),
                  Text(_userName, style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  Text('example@mail.com', style: GoogleFonts.cairo(
                    color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _statBadge('6', 'نباتات'),
                    _vDivider(),
                    _statBadge('12', 'تذكير'),
                    _vDivider(),
                    _statBadge('3', 'مذكرات'),
                  ]),
                  const SizedBox(height: 16),
                  // Edit profile button
                  GestureDetector(
                    onTap: () async {
                      final name = await Navigator.push<String>(context,
                        MaterialPageRoute(builder: (_) => EditProfileScreen(
                          name: _userName, email: 'example@mail.com')));
                      if (name != null) setState(() => _userName = name);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.edit, color: Colors.white, size: 14),
                        const SizedBox(width: 6),
                        Text('تعديل الملف الشخصي', style: GoogleFonts.cairo(
                          color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      ]),
                    ),
                  ),
                ]),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  // ── الإعدادات العامة ──
                  _sectionLabel('الإعدادات العامة'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    _toggleItem(Icons.notifications_outlined, 'التنبيهات',
                      _notifications, (v) => setState(() => _notifications = v)),
                    _divider(),
                    _toggleItem(Icons.dark_mode_outlined, 'الوضع الداكن',
                      _darkMode, (v) => setState(() => _darkMode = v)),
                    _divider(),
                    _settingItem(Icons.language, 'اللغة',
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text('العربية (مصر)', style: GoogleFonts.cairo(
                          color: AppColors.textLight, fontSize: 12)),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_left, color: AppColors.textLight, size: 18),
                      ]),
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const LanguageScreen()))),
                  ]),

                  const SizedBox(height: 20),

                  // ── الخصوصية والأمان ──
                  _sectionLabel('الخصوصية والأمان'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    _settingItem(Icons.lock_outline, 'الخصوصية والأمان',
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const PrivacyScreen())),
                      hasArrow: true),
                    _divider(),
                    _settingItem(Icons.help_outline, 'المساعدة والدعم',
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const SupportScreen())),
                      hasArrow: true),
                  ]),

                  const SizedBox(height: 20),

                  // ── الحساب ──
                  _sectionLabel('الحساب'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    _settingItem(Icons.person_outline, 'الملف الشخصي',
                      onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const ProfileScreen())),
                      hasArrow: true),
                    _divider(),
                    GestureDetector(
                      onTap: () => _confirmLogout(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.error.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10)),
                            child: const Icon(Icons.logout, color: AppColors.error, size: 20)),
                          const SizedBox(width: 14),
                          Text('تسجيل الخروج', style: GoogleFonts.cairo(
                            color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 15)),
                        ]),
                      ),
                    ),
                  ]),

                  const SizedBox(height: 30),
                  Center(child: Column(children: [
                    Text('Plantify', style: GoogleFonts.playfairDisplay(
                      color: AppColors.primary, fontSize: 20, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('v2.4.0 • صُنع بحب لمحبي النباتات', style: GoogleFonts.cairo(
                      color: AppColors.textLight, fontSize: 11)),
                  ])),
                  const SizedBox(height: 80),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(context: context, builder: (_) => Directionality(textDirection: TextDirection.rtl,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('تسجيل الخروج', style: GoogleFonts.cairo(fontWeight: FontWeight.w800)),
        content: Text('هل أنت متأكد من تسجيل الخروج؟',
          style: GoogleFonts.cairo(color: AppColors.textMedium)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
            child: Text('إلغاء', style: GoogleFonts.cairo(color: AppColors.textMedium))),
          ElevatedButton(
            onPressed: () => Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: Text('خروج', style: GoogleFonts.cairo(color: Colors.white, fontWeight: FontWeight.w700))),
        ],
      )));
  }

  Widget _statBadge(String val, String label) => Column(children: [
    Text(val, style: GoogleFonts.cairo(
      color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
    Text(label, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 12)),
  ]);

  Widget _vDivider() => Container(
    width: 1, height: 30, color: Colors.white.withValues(alpha: 0.3),
    margin: const EdgeInsets.symmetric(horizontal: 20));

  Widget _sectionLabel(String t) => Text(t, style: GoogleFonts.cairo(
    fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textLight));

  Widget _settingsCard(List<Widget> children) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 10, offset: const Offset(0, 2))]),
    child: Column(children: children));

  Widget _toggleItem(IconData icon, String label, bool val, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.primary, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: GoogleFonts.cairo(
          fontSize: 15, color: AppColors.textDark, fontWeight: FontWeight.w500))),
        Switch(value: val, onChanged: onChanged,
          activeThumbColor: AppColors.primary, activeTrackColor: AppColors.accentLight),
      ]),
    );
  }

  Widget _settingItem(IconData icon, String label,
      {Widget? trailing, VoidCallback? onTap, bool hasArrow = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: AppColors.primary, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: GoogleFonts.cairo(
            fontSize: 15, color: AppColors.textDark, fontWeight: FontWeight.w500))),
          trailing ?? (hasArrow
            ? const Icon(Icons.chevron_left, color: AppColors.textLight, size: 20)
            : const SizedBox()),
        ]),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, indent: 56, color: Color(0xFFF0F0F0));
}
