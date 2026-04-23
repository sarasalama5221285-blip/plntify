import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _notifs = [
    {'icon': '💧', 'title': 'وقت ري الجنطيانا', 'body': 'حان موعد ري نبات الجنطيانا', 'time': 'منذ 5 دقائق', 'unread': true},
    {'icon': '🌱', 'title': 'نبات جديد!', 'body': 'تم إضافة إيكيفيريا إلى حديقتك بنجاح', 'time': 'منذ ساعة', 'unread': true},
    {'icon': '⚠️', 'title': 'تحذير: قلة الضوء', 'body': 'نبات اللوتس يحتاج ضوءاً أكثر', 'time': 'منذ 3 ساعات', 'unread': false},
    {'icon': '💚', 'title': 'تسميد شهري', 'body': 'حان وقت تسميد نباتاتك الداخلية', 'time': 'أمس', 'unread': false},
    {'icon': '🪴', 'title': 'نصيحة اليوم', 'body': 'تأكد من تدوير النباتات نحو الضوء كل أسبوع', 'time': 'أمس', 'unread': false},
    {'icon': '🔔', 'title': 'تذكير: إعادة الزراعة', 'body': 'نبات الصبار جاهز لوعاء أكبر', 'time': '3 أيام', 'unread': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          // Header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.textDark)),
              const SizedBox(width: 12),
              Expanded(child: Text('الإشعارات', style: GoogleFonts.cairo(
                fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark))),
              TextButton(onPressed: () {},
                child: Text('مسح الكل', style: GoogleFonts.cairo(
                  color: AppColors.primary, fontSize: 13))),
            ]),
          ),
          Expanded(child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _notifs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final n = _notifs[i];
              final unread = n['unread'] as bool;
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: unread ? AppColors.accentLight.withValues(alpha: 0.5) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: unread ? AppColors.primary.withValues(alpha: 0.2) : const Color(0xFFF0F0F0)),
                ),
                child: Row(children: [
                  Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 6)]),
                    child: Center(child: Text(n['icon'] as String,
                      style: const TextStyle(fontSize: 22)))),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(child: Text(n['title'] as String, style: GoogleFonts.cairo(
                        fontWeight: unread ? FontWeight.w800 : FontWeight.w600,
                        fontSize: 14, color: AppColors.textDark))),
                      if (unread)
                        Container(width: 8, height: 8, decoration: const BoxDecoration(
                          color: AppColors.primary, shape: BoxShape.circle)),
                    ]),
                    const SizedBox(height: 3),
                    Text(n['body'] as String, style: GoogleFonts.cairo(
                      fontSize: 12, color: AppColors.textMedium, height: 1.4)),
                    const SizedBox(height: 4),
                    Text(n['time'] as String, style: GoogleFonts.cairo(
                      fontSize: 11, color: AppColors.textLight)),
                  ])),
                ]),
              );
            },
          )),
        ])),
      ),
    );
  }
}
