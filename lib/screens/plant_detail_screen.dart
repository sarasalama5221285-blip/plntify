import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import '../models/app_state.dart';
import 'add_reminder_screen.dart';

class PlantDetailScreen extends StatefulWidget {
  final PlantModel plant;
  const PlantDetailScreen({super.key, required this.plant});
  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  late bool _isFav;

  @override
  void initState() {
    super.initState();
    _isFav = widget.plant.isFavorite;
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tabs.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final p = widget.plant;
    return Directionality(textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: CustomScrollView(slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.primary,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 16)),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle),
                  child: Icon(_isFav ? Icons.favorite : Icons.favorite_border,
                    color: _isFav ? Colors.red : AppColors.textDark, size: 18)),
                onPressed: () => setState(() => _isFav = !_isFav),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(fit: StackFit.expand, children: [
                Image.network(p.imageUrl, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.accentLight,
                    child: const Icon(Icons.eco, color: AppColors.primary, size: 80))),
                Container(decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)]))),
                Positioned(bottom: 20, right: 20, left: 20,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(20)),
                      child: Text(p.categoryAr, style: GoogleFonts.cairo(
                        color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600))),
                    const SizedBox(height: 8),
                    Text(p.nameAr, style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                    Text(p.scientificName, style: GoogleFonts.cairo(
                      color: Colors.white70, fontSize: 14, fontStyle: FontStyle.italic)),
                  ])),
              ]),
            ),
          ),
          SliverToBoxAdapter(child: Column(children: [
            // Care chips
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                _careChip(Icons.light_mode_outlined, p.light, const Color(0xFFF57F17)),
                const SizedBox(width: 10),
                _careChip(Icons.water_drop_outlined, p.water, const Color(0xFF1565C0)),
                const SizedBox(width: 10),
                _careChip(Icons.thermostat_outlined, p.temp, const Color(0xFFE53935)),
              ]),
            ),
            // Tabs
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: TabBar(
                controller: _tabs,
                indicator: BoxDecoration(
                  color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textMedium,
                labelStyle: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 13),
                tabs: const [Tab(text: 'حول النبات'), Tab(text: 'دليل العناية')],
              ),
            ),
            SizedBox(height: 900,
              child: TabBarView(controller: _tabs, children: [
                _aboutTab(p),
                _careTab(p),
              ])),
          ])),
        ]),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12, offset: const Offset(0, -4))]),
          child: ValueListenableBuilder<List<PlantModel>>(
            valueListenable: AppState.myGardenPlants,
            builder: (_, gardenPlants, __) {
              final inGarden = gardenPlants.any((g) => g.id == p.id);
              return Row(children: [
                Expanded(child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AddReminderScreen(plant: p))),
                  icon: const Icon(Icons.alarm_add, size: 18),
                  label: Text('إضافة تذكير', style: GoogleFonts.cairo(fontWeight: FontWeight.w700)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                )),
                const SizedBox(width: 12),
                Expanded(child: ElevatedButton.icon(
                  onPressed: () {
                    if (inGarden) {
                      AppState.removePlant(p.id);
                      _showSnack(context, '${p.nameAr} تم إزالته من حديقتك 🌿', isRemove: true);
                    } else {
                      AppState.addPlant(p);
                      _showSnack(context, '${p.nameAr} تمت إضافته لحديقتك ✅');
                    }
                  },
                  icon: Icon(inGarden ? Icons.remove_circle_outline : Icons.yard_rounded, size: 18),
                  label: Text(inGarden ? 'إزالة من حديقتي' : 'أضف لحديقتي',
                    style: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inGarden ? const Color(0xFFE53935) : AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                )),
              ]);
            },
          ),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg, {bool isRemove = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.cairo(color: Colors.white)),
      backgroundColor: isRemove ? const Color(0xFFE53935) : AppColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    ));
  }

  Widget _careChip(IconData icon, String val, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2))),
      child: Column(children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        Text(val, textAlign: TextAlign.center, style: GoogleFonts.cairo(
          fontSize: 10, color: AppColors.textDark, fontWeight: FontWeight.w600)),
      ]),
    ));
  }

  Widget _aboutTab(PlantModel p) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('حول النبات', style: GoogleFonts.cairo(
          fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 12),
        Text(p.description, style: GoogleFonts.cairo(
          fontSize: 14, color: AppColors.textMedium, height: 1.8)),
        const SizedBox(height: 20),
        _detailRow('درجة الحرارة', p.temp, Icons.thermostat),
        _detailRow('ضوء الشمس', p.light, Icons.light_mode),
        _detailRow('الماء', p.water, Icons.water_drop),
        _detailRow('الرطوبة', p.humidity, Icons.water),
        _detailRow('الصعوبة', p.difficultyAr, Icons.bar_chart),
        if (p.tags.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('الوسوم', style: GoogleFonts.cairo(
            fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 6,
            children: p.tags.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentLight, borderRadius: BorderRadius.circular(20)),
              child: Text(t, style: GoogleFonts.cairo(
                color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
            )).toList()),
        ],
        const SizedBox(height: 20),
        _faqItem('هل تحتاج هذه النبتة للكثير من الماء؟',
          'لا، التربة المشبعة تقتل الجذور. اري عند جفاف سطح التربة فقط.'),
        _faqItem('ما هو أفضل وقت للتسميد؟',
          'الربيع والصيف هما موسم النمو، سمّد مرة شهرياً بسماد متوازن.'),
        const SizedBox(height: 120),
      ]

      ),
    );
  }

  Widget _detailRow(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE))),
      child: Row(children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 12),
        Text(label, style: GoogleFonts.cairo(color: AppColors.textMedium, fontSize: 13)),
        const Spacer(),
        Text(value, style: GoogleFonts.cairo(
          color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 13)),
      ]),
    );
  }

  Widget _faqItem(String q, String a) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(q, style: GoogleFonts.cairo(
        fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
      children: [Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(a, style: GoogleFonts.cairo(fontSize: 13, color: AppColors.textMedium)))],
    );
  }

  Widget _careTab(PlantModel p) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _careSection('🌱 إعادة الزراعة', [
          'يُفضل نقل النبات إلى وعاء أكبر كل عامين في فصل الربيع.',
          'لضمان نمو الجذور تأكد من وجود فتحات تصريف في القاع.',
        ]),
        _careSection('💧 التسميد', [
          'استخدم سماداً متوازناً مرة شهرياً خلال موسم النمو.',
          'الربيع والصيف هما موسم النمو الأساسي.',
        ]),
        _careSection('🐛 الآفات والمشكلات الشائعة', [
          'اصفرار الأوراق: غالباً بسبب كثرة الري أو نقص الإضاءة.',
          'العنكبوت الأحمر: رش الأوراق بالماء يمنع ظهور هذه الآفة.',
        ]),
      ]),
    );
  }

  Widget _careSection(String title, List<String> tips) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: GoogleFonts.cairo(
          fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 10),
        ...tips.map((t) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('•  ', style: TextStyle(color: AppColors.primary, fontSize: 16)),
            Expanded(child: Text(t, style: GoogleFonts.cairo(
              fontSize: 13, color: AppColors.textMedium, height: 1.6))),
          ]))),
      ]),
    );
  }
}
