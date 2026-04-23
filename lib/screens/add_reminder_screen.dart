import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';

class AddReminderScreen extends StatefulWidget {
  final PlantModel? plant;
  const AddReminderScreen({super.key, this.plant});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  int _selectedType = 0;
  int _selectedPlant = 0;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);
  int _repeatIndex = 0;
  bool _amPm = false; // false = صباحاً

  final _types = [
    {'ar': 'ري', 'icon': Icons.water_drop_outlined, 'color': Color(0xFF1565C0)},
    {'ar': 'تسميد', 'icon': Icons.science_outlined, 'color': Color(0xFF2E7D32)},
    {'ar': 'إعادة زراعة', 'icon': Icons.yard_outlined, 'color': Color(0xFF6A1B9A)},
    {'ar': 'تقليم', 'icon': Icons.content_cut_outlined, 'color': Color(0xFFE65100)},
  ];

  final _repeats = ['يومياً', 'كل يومين', 'أسبوعياً', 'كل أسبوعين', 'شهرياً'];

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
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Row(children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.close, color: Colors.white, size: 20),
                    ),
                  ),
                  const Spacer(),
                  Text('ضبط التذكير', style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  const SizedBox(width: 36),
                ]),
              ),
            ),
          ),
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Select plant
              _sectionTitle('اختر النبات'),
              const SizedBox(height: 12),
              SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemCount: DummyData.plants.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final p = DummyData.plants[i];
                    final sel = _selectedPlant == i;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedPlant = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: sel ? AppColors.primary : Colors.transparent,
                            width: 2.5),
                          boxShadow: sel ? [BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8)] : [],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(fit: StackFit.expand, children: [
                            Image.network(p.imageUrl, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: AppColors.accentLight,
                                child: const Icon(Icons.eco, color: AppColors.primary))),
                            Container(
                              alignment: Alignment.bottomCenter,
                              padding: const EdgeInsets.only(bottom: 4),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter, end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black.withValues(alpha: 0.5)])),
                              child: Text(p.nameAr, textAlign: TextAlign.center,
                                style: GoogleFonts.cairo(color: Colors.white, fontSize: 8),
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                            if (sel)
                              const Positioned(top: 4, right: 4,
                                child: CircleAvatar(
                                  radius: 8, backgroundColor: AppColors.primary,
                                  child: Icon(Icons.check, color: Colors.white, size: 10))),
                          ]),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Reminder type
              _sectionTitle('نوع التذكير'),
              const SizedBox(height: 12),
              Row(children: List.generate(_types.length, (i) {
                final t = _types[i];
                final sel = _selectedType == i;
                return Expanded(child: Padding(
                  padding: EdgeInsets.only(left: i < _types.length - 1 ? 8 : 0),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedType = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: sel ? (t['color'] as Color).withValues(alpha: 0.12) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: sel ? t['color'] as Color : const Color(0xFFE0E0E0),
                          width: sel ? 1.5 : 1),
                      ),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(t['icon'] as IconData,
                          color: sel ? t['color'] as Color : AppColors.textLight, size: 22),
                        const SizedBox(height: 4),
                        Text(t['ar'] as String, style: GoogleFonts.cairo(
                          fontSize: 10, fontWeight: FontWeight.w600,
                          color: sel ? t['color'] as Color : AppColors.textLight)),
                      ]),
                    ),
                  ),
                ));
              })),

              const SizedBox(height: 24),

              // Time picker
              _sectionTitle('الوقت'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8, offset: const Offset(0, 2))]),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  GestureDetector(
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context, initialTime: _time,
                        builder: (ctx, child) => Directionality(
                          textDirection: TextDirection.rtl, child: child!));
                      if (picked != null) setState(() => _time = picked);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3))),
                      child: Text(
                        '${_time.hour.toString().padLeft(2, '0')}:${_time.minute.toString().padLeft(2, '0')}',
                        style: GoogleFonts.cairo(
                          fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.primary)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(children: [
                    GestureDetector(
                      onTap: () => setState(() => _amPm = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: !_amPm ? AppColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                        child: Text('صباحاً', style: GoogleFonts.cairo(
                          color: !_amPm ? Colors.white : AppColors.textLight,
                          fontWeight: FontWeight.w600, fontSize: 13)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () => setState(() => _amPm = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _amPm ? AppColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                        child: Text('مساءً', style: GoogleFonts.cairo(
                          color: _amPm ? Colors.white : AppColors.textLight,
                          fontWeight: FontWeight.w600, fontSize: 13)),
                      ),
                    ),
                  ]),
                ]),
              ),

              const SizedBox(height: 24),

              // Repeat
              _sectionTitle('التكرار'),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8, offset: const Offset(0, 2))]),
                child: Column(children: List.generate(_repeats.length, (i) {
                  final sel = _repeatIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _repeatIndex = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        border: i < _repeats.length - 1
                          ? const Border(bottom: BorderSide(color: Color(0xFFF0F0F0)))
                          : null),
                      child: Row(children: [
                        Icon(sel ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                          color: sel ? AppColors.primary : AppColors.textLight, size: 20),
                        const SizedBox(width: 12),
                        Text(_repeats[i], style: GoogleFonts.cairo(
                          fontSize: 14,
                          color: sel ? AppColors.textDark : AppColors.textMedium,
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w400)),
                      ]),
                    ),
                  );
                })),
              ),

              const SizedBox(height: 32),
            ]),
          )),

          // Save button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12, offset: const Offset(0, -4))]),
            child: SizedBox(width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم إضافة التذكير بنجاح ✅',
                        style: GoogleFonts.cairo(color: Colors.white)),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text('تفعيل المشروع', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(text, style: GoogleFonts.cairo(
    fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark));
}
