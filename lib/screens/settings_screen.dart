import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Directionality(textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            child: Column(children: [
              // Profile header
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)]),
                ),
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
                child: Column(children: [
                  Stack(children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      child: const Icon(Icons.person, color: Colors.white, size: 48),
                    ),
                    Positioned(
                      bottom: 0, left: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.edit, color: AppColors.primary, size: 14),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text('المستخدم الفاني', style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  Text('example@mail.com', style: GoogleFonts.cairo(
                    color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _statBadge('6', 'نباتات'),
                    Container(width: 1, height: 30, color: Colors.white30,
                      margin: const EdgeInsets.symmetric(horizontal: 20)),
                    _statBadge('12', 'تذكير'),
                    Container(width: 1, height: 30, color: Colors.white30,
                      margin: const EdgeInsets.symmetric(horizontal: 20)),
                    _statBadge('3', 'مذكرات'),
                  ]),
                ]),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _sectionLabel('الإعدادات العامة'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    _settingItem(Icons.notifications_outlined, 'التنبيهات',
                      trailing: Switch(value: _notifications, onChanged: (v) =>
                        setState(() => _notifications = v),
                        activeThumbColor: AppColors.primary)),
                    _divider(),
                    _settingItem(Icons.dark_mode_outlined, 'الوضع الداكن',
                      trailing: Switch(value: _darkMode, onChanged: (v) =>
                        setState(() => _darkMode = v),
                        activeThumbColor: AppColors.primary)),
                    _divider(),
                    _settingItem(Icons.language, 'اللغة',
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text('العربية (مصر)', style: GoogleFonts.cairo(
                          color: AppColors.textLight, fontSize: 13)),
                        const SizedBox(width: 6),
                        const Icon(Icons.chevron_left, color: AppColors.textLight),
                      ])),
                  ]),

                  const SizedBox(height: 20),
                  _sectionLabel('الخصوصية والأمان'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    _settingItem(Icons.lock_outline, 'الخصوصية والأمان',
                      onTap: () {}, hasArrow: true),
                    _divider(),
                    _settingItem(Icons.help_outline, 'المساعدة والدعم',
                      onTap: () {}, hasArrow: true),
                  ]),

                  const SizedBox(height: 20),
                  _sectionLabel('الحساب'),
                  const SizedBox(height: 10),
                  _settingsCard([
                    GestureDetector(
                      onTap: () => Navigator.pushAndRemoveUntil(context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (_) => false),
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

  Widget _statBadge(String val, String label) {
    return Column(children: [
      Text(val, style: GoogleFonts.cairo(
        color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
      Text(label, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 12)),
    ]);
  }

  Widget _sectionLabel(String text) => Text(text, style: GoogleFonts.cairo(
    fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textLight));

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 10, offset: const Offset(0, 2))]),
      child: Column(children: children),
    );
  }

  Widget _settingItem(IconData icon, String label,
      {Widget? trailing, VoidCallback? onTap, bool hasArrow = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentLight,
              borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: AppColors.primary, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: GoogleFonts.cairo(
            fontSize: 15, color: AppColors.textDark, fontWeight: FontWeight.w500))),
          trailing ?? (hasArrow ? const Icon(Icons.chevron_left,
            color: AppColors.textLight, size: 20) : const SizedBox()),
        ]),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, indent: 56, color: Color(0xFFF0F0F0));
}
