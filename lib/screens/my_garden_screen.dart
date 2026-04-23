import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'add_reminder_screen.dart';
import '../models/data.dart';

class MyGardenScreen extends StatefulWidget {
  const MyGardenScreen({super.key});
  @override
  State<MyGardenScreen> createState() => _MyGardenScreenState();
}

class _MyGardenScreenState extends State<MyGardenScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() { _tabs.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Directionality(textDirection: TextDirection.rtl,
          child: Column(children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('حديقتي', style: GoogleFonts.cairo(
                    fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                  GestureDetector(
                    onTap: () => _showAddPlantSheet(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        const Icon(Icons.add, color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Text('إضافة نبات', style: GoogleFonts.cairo(
                          color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                      ]),
                    ),
                  ),
                ]),
                const SizedBox(height: 16),
                TabBar(
                  controller: _tabs,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textLight,
                  indicatorColor: AppColors.primary,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 13),
                  tabs: const [Tab(text: 'نباتاتي'), Tab(text: 'تذكيرات'), Tab(text: 'مذكرات')],
                ),
              ]),
            ),
            Expanded(child: TabBarView(controller: _tabs, children: [
              _myPlantsTab(),
              _remindersTab(),
              _notesTab(),
            ])),
          ]),
        ),
      ),
    );
  }

  Widget _myPlantsTab() {
    final myPlants = DummyData.plants.take(4).toList();
    if (myPlants.isEmpty) return _emptyState();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: myPlants.length,
      itemBuilder: (_, i) => _gardenPlantCard(myPlants[i]),
    );
  }

  Widget _gardenPlantCard(PlantModel plant) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
          blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(plant.imageUrl, width: 75, height: 75, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 75, height: 75, color: AppColors.accentLight,
              child: const Icon(Icons.eco, color: AppColors.primary, size: 32))),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(plant.nameAr, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.textDark)),
          Text(plant.scientificName, style: GoogleFonts.cairo(
            fontSize: 11, color: AppColors.textLight, fontStyle: FontStyle.italic)),
          const SizedBox(height: 8),
          Row(children: [
            _miniChip(Icons.water_drop_outlined, 'ري اليوم', const Color(0xFF1565C0)),
            const SizedBox(width: 8),
            _miniChip(Icons.light_mode_outlined, plant.light.split(' ')[0], const Color(0xFFF57F17)),
          ]),
        ])),
        Column(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.accentLight,
              shape: BoxShape.circle),
            child: const Icon(Icons.water_drop, color: AppColors.primary, size: 18),
          ),
          const SizedBox(height: 8),
          const Icon(Icons.more_vert, color: AppColors.textLight, size: 20),
        ]),
      ]),
    );
  }

  Widget _miniChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.cairo(
          color: color, fontSize: 10, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _remindersTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Reminder setup card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1B5E20), Color(0xFF388E3C)]),
            borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('جهّز جدول السقاية', style: GoogleFonts.cairo(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('ذكاء اصطناعي يعتني بنباتاتك', style: GoogleFonts.cairo(
              color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(child: _reminderSetupField('اختر النبات', Icons.eco_outlined)),
              const SizedBox(width: 10),
              Expanded(child: _reminderSetupField('ذكّرني بـ', Icons.alarm)),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: _reminderSetupField('التكرار', Icons.repeat)),
              const SizedBox(width: 10),
              Expanded(child: _reminderSetupField('الوقت', Icons.access_time)),
            ]),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity,
              child: ElevatedButton(onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text('تفعيل المشروع السابق', style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w700)))),
          ]),
        ),
        const SizedBox(height: 20),
        Text('تذكيراتي', style: GoogleFonts.cairo(
          fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 12),
        ...DummyData.reminders.map((r) => _reminderCard(r)),
      ],
    );
  }

  Widget _reminderSetupField(String hint, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 6),
        Text(hint, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 11)),
      ]),
    );
  }

  Widget _reminderCard(ReminderModel r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(r.imageUrl, width: 50, height: 50, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 50, height: 50, color: AppColors.accentLight,
              child: const Icon(Icons.eco, color: AppColors.primary))),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(r.plantNameAr, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w700, fontSize: 14)),
          Text(r.typeAr, style: GoogleFonts.cairo(
            color: AppColors.textMedium, fontSize: 12)),
          Text('${r.time} • ${r.repeat}', style: GoogleFonts.cairo(
            color: AppColors.textLight, fontSize: 11)),
        ])),
        Switch(value: r.isActive, onChanged: (_) {},
          activeThumbColor: AppColors.primary),
      ]),
    );
  }

  Widget _notesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...DummyData.plants.take(3).map((p) => Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8, offset: const Offset(0, 2))]),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(p.imageUrl, width: 52, height: 52, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 52, height: 52, color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary))),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('إضافة مذكرة نبات ${p.nameAr}', style: GoogleFonts.cairo(
                fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.textDark)),
              Text(p.scientificName, style: GoogleFonts.cairo(
                fontSize: 11, color: AppColors.textLight)),
            ])),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentLight,
                borderRadius: BorderRadius.circular(20)),
              child: Text('إضافة مذكرة', style: GoogleFonts.cairo(
                color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ]),
        )),
        Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(60),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFEEEEEE))),
          child: Column(children: [
            const Icon(Icons.note_add_outlined, size: 40, color: AppColors.textLight),
            const SizedBox(height: 10),
            Text('لا توجد تذكيرات 😔', style: GoogleFonts.cairo(
              color: AppColors.textLight, fontSize: 14)),
            const SizedBox(height: 8),
            Text('اضغط لإضافة أول تذكيرك', style: GoogleFonts.cairo(
              color: AppColors.textLight, fontSize: 12)),
          ]),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.yard_outlined, size: 80, color: AppColors.textLight),
      const SizedBox(height: 16),
      Text('حديقتك فارغة!', style: GoogleFonts.cairo(
        fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark)),
      const SizedBox(height: 8),
      Text('ابدأ بإضافة نباتاتك المفضلة', style: GoogleFonts.cairo(
        color: AppColors.textLight)),
    ]));
  }

  void _showAddPlantSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        child: Directionality(textDirection: TextDirection.rtl,
          child: Column(children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFDDDDDD),
                borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('أضف نباتاً', style: GoogleFonts.cairo(
                fontSize: 20, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 20),
            Expanded(child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: DummyData.plants.length,
              itemBuilder: (_, i) {
                final p = DummyData.plants[i];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(p.imageUrl, width: 50, height: 50, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 50, height: 50, color: AppColors.accentLight,
                        child: const Icon(Icons.eco, color: AppColors.primary)))),
                  title: Text(p.nameAr, style: GoogleFonts.cairo(fontWeight: FontWeight.w700)),
                  subtitle: Text(p.scientificName, style: GoogleFonts.cairo(fontSize: 11)),
                  trailing: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    ),
                    child: Text('إضافة', style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 12)),
                  ),
                );
              },
            )),
          ]),
        ),
      ),
    );
  }
}
