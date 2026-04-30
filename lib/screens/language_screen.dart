import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});
  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  int _selected = 0;

  final _langs = [
    {'name': 'العربية (مصر)', 'native': 'Arabic (Egypt)', 'flag': '🇪🇬', 'code': 'ar-EG'},
    {'name': 'العربية (السعودية)', 'native': 'Arabic (Saudi Arabia)', 'flag': '🇸🇦', 'code': 'ar-SA'},
    {'name': 'الإنجليزية', 'native': 'English', 'flag': '🇺🇸', 'code': 'en'},
    {'name': 'الفرنسية', 'native': 'Français', 'flag': '🇫🇷', 'code': 'fr'},
    {'name': 'الإسبانية', 'native': 'Español', 'flag': '🇪🇸', 'code': 'es'},
    {'name': 'الألمانية', 'native': 'Deutsch', 'flag': '🇩🇪', 'code': 'de'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          // Header
          Container(color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.textDark)),
              const SizedBox(width: 14),
              Text('اللغة', style: GoogleFonts.cairo(
                fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            ])),
          const SizedBox(height: 8),
          Expanded(child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _langs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final l = _langs[i];
              final sel = _selected == i;
              return GestureDetector(
                onTap: () {
                  setState(() => _selected = i);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('تم اختيار ${l['name']} ✅',
                      style: GoogleFonts.cairo(color: Colors.white)),
                    backgroundColor: AppColors.primary,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.accentLight : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: sel ? AppColors.primary : const Color(0xFFEEEEEE),
                      width: sel ? 1.5 : 1),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 6, offset: const Offset(0, 2))]),
                  child: Row(children: [
                    Text(l['flag']!, style: const TextStyle(fontSize: 26)),
                    const SizedBox(width: 14),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l['name']!, style: GoogleFonts.cairo(
                        fontWeight: sel ? FontWeight.w800 : FontWeight.w600,
                        fontSize: 15, color: sel ? AppColors.primary : AppColors.textDark)),
                      Text(l['native']!, style: GoogleFonts.cairo(
                        fontSize: 12, color: AppColors.textLight)),
                    ])),
                    if (sel)
                      const Icon(Icons.check_circle, color: AppColors.primary, size: 22)
                    else
                      const Icon(Icons.radio_button_unchecked, color: AppColors.textLight, size: 22),
                  ]),
                ),
              );
            },
          )),
        ])),
      ),
    );
  }
}
