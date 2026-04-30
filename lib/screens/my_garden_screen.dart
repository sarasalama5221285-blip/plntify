import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import '../models/app_state.dart';
import 'plant_detail_screen.dart';
import 'add_reminder_screen.dart';
import 'encyclopedia_screen.dart';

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
                    onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const EncyclopediaScreen())),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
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
              _myPlantsTab(context),
              _remindersTab(context),
              _notesTab(context),
            ])),
          ]),
        ),
      ),
    );
  }

  // ──────────────────── TAB 1: My Plants ────────────────────
  Widget _myPlantsTab(BuildContext context) {
    return ValueListenableBuilder<List<PlantModel>>(
      valueListenable: AppState.myGardenPlants,
      builder: (_, plants, __) {
        if (plants.isEmpty) {
          return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.accentLight, shape: BoxShape.circle),
              child: const Icon(Icons.yard_outlined, size: 56, color: AppColors.primary)),
            const SizedBox(height: 16),
            Text('حديقتك فارغة!', style: GoogleFonts.cairo(
              fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            const SizedBox(height: 8),
            Text('ابدأ بإضافة نباتاتك المفضلة', style: GoogleFonts.cairo(
              color: AppColors.textLight, fontSize: 14)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const EncyclopediaScreen())),
              icon: const Icon(Icons.add),
              label: Text('تصفح النباتات', style: GoogleFonts.cairo(fontWeight: FontWeight.w700)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
            ),
          ]));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: plants.length,
          itemBuilder: (_, i) => _gardenPlantCard(context, plants[i]),
        );
      },
    );
  }

  Widget _gardenPlantCard(BuildContext context, PlantModel plant) {
    return Dismissible(
      key: Key(plant.id),
      direction: DismissDirection.startToEnd,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFE53935),
          borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28)),
      onDismissed: (_) {
        AppState.removePlant(plant.id);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('تم إزالة ${plant.nameAr}', style: GoogleFonts.cairo(color: Colors.white)),
          backgroundColor: const Color(0xFFE53935),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ));
      },
      child: GestureDetector(
        onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10, offset: const Offset(0, 3))]),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(plant.imageUrl, width: 75, height: 75, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 75, height: 75, color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary, size: 32)))),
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
              GestureDetector(
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => AddReminderScreen(plant: plant))),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight, shape: BoxShape.circle),
                  child: const Icon(Icons.alarm_add, color: AppColors.primary, size: 18))),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
                child: const Icon(Icons.arrow_forward_ios, color: AppColors.textLight, size: 16)),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget _miniChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.cairo(
          color: color, fontSize: 10, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  // ──────────────────── TAB 2: Reminders ────────────────────
  Widget _remindersTab(BuildContext context) {
    return ValueListenableBuilder<List<ReminderModel>>(
      valueListenable: AppState.myReminders,
      builder: (_, reminders, __) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Add reminder button
          GestureDetector(
            onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AddReminderScreen())),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF388E3C)]),
                borderRadius: BorderRadius.circular(18)),
              child: Row(children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.add_alarm, color: Colors.white, size: 24)),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('إضافة تذكير جديد', style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
                  Text('ري • تسميد • إعادة زراعة • تقليم', style: GoogleFonts.cairo(
                    color: Colors.white70, fontSize: 11)),
                ])),
                const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
              ]),
            ),
          ),
          const SizedBox(height: 20),
          if (reminders.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(children: [
                const Icon(Icons.alarm_off, size: 40, color: AppColors.textLight),
                const SizedBox(height: 10),
                Text('لا توجد تذكيرات 😔', style: GoogleFonts.cairo(
                  color: AppColors.textLight, fontSize: 14)),
              ]))
          else ...[
            Text('تذكيراتي (${reminders.length})', style: GoogleFonts.cairo(
              fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            const SizedBox(height: 12),
            ...reminders.map((r) => _reminderCard(r)),
          ],
        ],
      ),
    );
  }

  Widget _reminderCard(ReminderModel r) {
    final typeColor = _typeColor(r.type);
    return Dismissible(
      key: Key(r.id),
      direction: DismissDirection.startToEnd,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFE53935), borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 26)),
      onDismissed: (_) => AppState.deleteReminder(r.id),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: r.isActive
            ? typeColor.withValues(alpha: 0.25) : const Color(0xFFEEEEEE)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8, offset: const Offset(0, 2))]),
        child: Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(r.imageUrl, width: 52, height: 52, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 52, height: 52, color: AppColors.accentLight,
                child: const Icon(Icons.eco, color: AppColors.primary)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(r.plantNameAr, style: GoogleFonts.cairo(
              fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textDark)),
            const SizedBox(height: 3),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: typeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(_typeIcon(r.type), color: typeColor, size: 11),
                  const SizedBox(width: 4),
                  Text(r.typeAr, style: GoogleFonts.cairo(
                    color: typeColor, fontSize: 10, fontWeight: FontWeight.w600)),
                ])),
            ]),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.access_time, size: 12, color: AppColors.textLight),
              const SizedBox(width: 4),
              Text('${r.time}  •  ${r.repeat}', style: GoogleFonts.cairo(
                color: AppColors.textLight, fontSize: 11)),
            ]),
          ])),
          ValueListenableBuilder<List<ReminderModel>>(
            valueListenable: AppState.myReminders,
            builder: (_, reminders, __) {
              final current = reminders.firstWhere((x) => x.id == r.id,
                orElse: () => r);
              return Switch(
                value: current.isActive,
                onChanged: (_) => AppState.toggleReminder(r.id),
                activeThumbColor: AppColors.primary,
                activeTrackColor: AppColors.accentLight,
              );
            },
          ),
        ]),
      ),
    );
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Watering': return const Color(0xFF1565C0);
      case 'Fertilizing': return const Color(0xFF2E7D32);
      case 'Repotting': return const Color(0xFF6A1B9A);
      default: return AppColors.primary;
    }
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'Watering': return Icons.water_drop_outlined;
      case 'Fertilizing': return Icons.science_outlined;
      case 'Repotting': return Icons.yard_outlined;
      default: return Icons.alarm;
    }
  }

  // ──────────────────── TAB 3: Notes ────────────────────
  Widget _notesTab(BuildContext context) {
    return ValueListenableBuilder<List<PlantModel>>(
      valueListenable: AppState.myGardenPlants,
      builder: (_, plants, __) {
        if (plants.isEmpty) {
          return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.note_alt_outlined, size: 56, color: AppColors.textLight),
            const SizedBox(height: 12),
            Text('أضف نباتات لحديقتك أولاً', style: GoogleFonts.cairo(
              color: AppColors.textLight, fontSize: 14)),
          ]));
        }
        return ValueListenableBuilder<Map<String, String>>(
          valueListenable: AppState.myNotes,
          builder: (_, notes, __) => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: plants.length,
            itemBuilder: (_, i) => _noteCard(context, plants[i], notes[plants[i].id]),
          ),
        );
      },
    );
  }

  Widget _noteCard(BuildContext context, PlantModel plant, String? note) {
    final hasNote = note != null && note.isNotEmpty;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Plant header
        Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(plant.imageUrl, width: 52, height: 52, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 52, height: 52, color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary)))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(plant.nameAr, style: GoogleFonts.cairo(
                fontWeight: FontWeight.w700, fontSize: 14)),
              Text(plant.scientificName, style: GoogleFonts.cairo(
                fontSize: 10, color: AppColors.textLight, fontStyle: FontStyle.italic)),
            ])),
            GestureDetector(
              onTap: () => _showNoteDialog(context, plant, note),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: hasNote ? AppColors.accentLight : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(hasNote ? Icons.edit : Icons.add,
                    color: hasNote ? AppColors.primary : AppColors.primary, size: 14),
                  const SizedBox(width: 4),
                  Text(hasNote ? 'تعديل' : 'إضافة', style: GoogleFonts.cairo(
                    color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600)),
                ])),
            ),
          ]),
        ),
        // Note content
        if (hasNote)
          Container(
            margin: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FBF9),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.accentLight)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.notes, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(child: Text(note, style: GoogleFonts.cairo(
                fontSize: 13, color: AppColors.textMedium, height: 1.6))),
            ]),
          ),
      ]),
    );
  }

  void _showNoteDialog(BuildContext context, PlantModel plant, String? existing) {
    final ctrl = TextEditingController(text: existing ?? '');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Directionality(textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
            padding: const EdgeInsets.all(20),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 40, height: 4, margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(2))),
              Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(plant.imageUrl, width: 44, height: 44, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 44, height: 44, color: AppColors.accentLight,
                      child: const Icon(Icons.eco, color: AppColors.primary)))),
                const SizedBox(width: 12),
                Text('مذكرة ${plant.nameAr}', style: GoogleFonts.cairo(
                  fontSize: 16, fontWeight: FontWeight.w800)),
              ]),
              const SizedBox(height: 16),
              TextField(
                controller: ctrl,
                maxLines: 5,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'اكتب ملاحظاتك عن هذا النبات...',
                  filled: true, fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 16),
              Row(children: [
                if (existing != null && existing.isNotEmpty)
                  Expanded(child: OutlinedButton(
                    onPressed: () {
                      AppState.deleteNote(plant.id);
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFE53935),
                      side: const BorderSide(color: Color(0xFFE53935)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: Text('حذف', style: GoogleFonts.cairo(fontWeight: FontWeight.w700)))),
                if (existing != null && existing.isNotEmpty) const SizedBox(width: 10),
                Expanded(child: ElevatedButton(
                  onPressed: () {
                    AppState.saveNote(plant.id, ctrl.text);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: Text('حفظ', style: GoogleFonts.cairo(fontWeight: FontWeight.w700)))),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}
