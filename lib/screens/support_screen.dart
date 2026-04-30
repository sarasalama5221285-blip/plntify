import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});
  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _msgCtrl = TextEditingController();
  int _expandedFaq = -1;

  final _faqs = [
    {'q': 'كيف أضيف نبات لحديقتي؟', 'a': 'اذهب إلى الموسوعة واختر النبات ثم اضغط "أضف لحديقتي".'},
    {'q': 'كيف أضبط تذكيرات الري؟', 'a': 'اذهب إلى حديقتي > تذكيرات > أضف تذكير، واختر النبات والوقت.'},
    {'q': 'كيف أتعرف على نبات من الصورة؟', 'a': 'اضغط على أيقونة الكاميرا في الصفحة الرئيسية والتقط صورة.'},
    {'q': 'هل التطبيق مجاني؟', 'a': 'نعم، التطبيق مجاني بالكامل مع ميزات أساسية شاملة.'},
    {'q': 'كيف أحذف حسابي؟', 'a': 'اذهب إلى الإعدادات > الخصوصية والأمان > حذف الحساب.'},
  ];

  @override
  void dispose() { _msgCtrl.dispose(); super.dispose(); }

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
              Text('المساعدة والدعم', style: GoogleFonts.cairo(
                fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            ])),
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Contact options
              Row(children: [
                _contactCard('📧', 'البريد', 'support@plantify.app', const Color(0xFF1565C0)),
                const SizedBox(width: 12),
                _contactCard('💬', 'واتساب', '+20 100 000 0000', const Color(0xFF2E7D32)),
              ]),
              const SizedBox(height: 20),

              // FAQ
              Text('الأسئلة الشائعة', style: GoogleFonts.cairo(
                fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8, offset: const Offset(0, 2))]),
                child: Column(children: List.generate(_faqs.length, (i) {
                  final faq = _faqs[i];
                  final isExpanded = _expandedFaq == i;
                  return Column(children: [
                    GestureDetector(
                      onTap: () => setState(() => _expandedFaq = isExpanded ? -1 : i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(children: [
                          Container(width: 28, height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.accentLight, shape: BoxShape.circle),
                            child: Center(child: Text('${i + 1}', style: GoogleFonts.cairo(
                              color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 12)))),
                          const SizedBox(width: 12),
                          Expanded(child: Text(faq['q']!, style: GoogleFonts.cairo(
                            fontWeight: isExpanded ? FontWeight.w700 : FontWeight.w500,
                            fontSize: 13, color: AppColors.textDark))),
                          AnimatedRotation(
                            turns: isExpanded ? 0.5 : 0,
                            duration: const Duration(milliseconds: 200),
                            child: const Icon(Icons.keyboard_arrow_down,
                              color: AppColors.textLight, size: 20)),
                        ]),
                      ),
                    ),
                    if (isExpanded)
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.accentLight.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(10)),
                        child: Text(faq['a']!, style: GoogleFonts.cairo(
                          fontSize: 13, color: AppColors.textMedium, height: 1.6))),
                    if (i < _faqs.length - 1)
                      const Divider(height: 1, indent: 16, endIndent: 16,
                        color: Color(0xFFF0F0F0)),
                  ]);
                })),
              ),

              const SizedBox(height: 20),

              // Send message
              Text('أرسل رسالة', style: GoogleFonts.cairo(
                fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8, offset: const Offset(0, 2))]),
                child: Column(children: [
                  TextField(
                    controller: _msgCtrl,
                    maxLines: 4,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: 'اكتب رسالتك هنا...',
                      filled: true, fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
                  const SizedBox(height: 12),
                  SizedBox(width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _msgCtrl.clear();
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text('تم إرسال رسالتك ✅ سنرد خلال 24 ساعة',
                            style: GoogleFonts.cairo(color: Colors.white)),
                          backgroundColor: AppColors.primary,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
                      },
                      icon: const Icon(Icons.send_rounded, size: 18),
                      label: Text('إرسال', style: GoogleFonts.cairo(fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 13)))),
                ]),
              ),
            ]),
          )),
        ])),
      ),
    );
  }

  Widget _contactCard(String emoji, String label, String value, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.cairo(
          fontWeight: FontWeight.w700, fontSize: 13, color: color)),
        Text(value, style: GoogleFonts.cairo(fontSize: 10, color: AppColors.textLight)),
      ]),
    ));
  }
}
