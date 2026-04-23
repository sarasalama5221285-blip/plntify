import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import 'plant_detail_screen.dart';
import 'plant_identifier_screen.dart';
import 'search_screen.dart';
import 'notifications_screen.dart';
import 'add_reminder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _buildAppBar(context),
        SliverToBoxAdapter(child: _buildBody(context)),
      ]),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 190,
      pinned: true,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
            ),
          ),
          child: SafeArea(child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('مرحباً 👋', style: GoogleFonts.cairo(color: Colors.white70, fontSize: 14)),
                  Text('حديقتي الخضراء', style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                ]),
                Row(children: [
                  _iconBtn(Icons.notifications_outlined, () =>
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    child: const Icon(Icons.person, color: Colors.white, size: 22)),
                ]),
              ]),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SearchScreen())),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
                  child: Row(children: [
                    const Icon(Icons.search, color: Colors.white70, size: 20),
                    const SizedBox(width: 10),
                    Text('ابحث عن النباتات', style: GoogleFonts.cairo(
                      color: Colors.white70, fontSize: 14)),
                  ]),
                ),
              ),
            ]),
          )),
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: Colors.white, size: 22)),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        // ── Care tools ──
        _sectionTitle('أدوات العناية'),
        const SizedBox(height: 14),
        Row(children: [
          _toolCard(Icons.water_drop_rounded, 'مقياس\nالرطوبة', const Color(0xFF1565C0), () {}),
          const SizedBox(width: 10),
          _toolCard(Icons.light_mode_rounded, 'قياس\nالضوء', const Color(0xFFF57F17), () {}),
          const SizedBox(width: 10),
          _toolCard(Icons.alarm_rounded, 'تذكير', AppColors.primary, () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AddReminderScreen()))),
          const SizedBox(width: 10),
          _toolCard(Icons.psychology_rounded, 'ذكاء\nاصطناعي', const Color(0xFF6A1B9A), () {}),
        ]),

        const SizedBox(height: 24),

        // ── Scan banner ──
        GestureDetector(
          onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const PlantIdentifierScreen())),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                begin: Alignment.topRight, end: Alignment.bottomLeft),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 16, offset: const Offset(0, 6))]),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('تعرف على أي نبات', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text('التقط صورة للتعرف على النبات فوراً',
                  style: GoogleFonts.cairo(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                  decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(30)),
                  child: Text('فوراً تابنل', style: GoogleFonts.cairo(
                    color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 13)),
                ),
              ])),
              const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 60),
            ]),
          ),
        ),

        const SizedBox(height: 24),

        // ── Light meter ──
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF0D1B0E),
            borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('قياس شدة الإضاءة', style: GoogleFonts.cairo(
                color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 6),
              Text('1184 - 8430', style: GoogleFonts.cairo(
                color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
              Text('11 LUX سكول', style: GoogleFonts.cairo(color: Colors.white38, fontSize: 11)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20)),
                child: Text('الإضاءة غير كافية للنزاع', style: GoogleFonts.cairo(
                  color: Colors.orange, fontSize: 10, fontWeight: FontWeight.w600)),
              ),
            ])),
            Stack(alignment: Alignment.center, children: [
              SizedBox(width: 72, height: 72,
                child: CircularProgressIndicator(
                  value: 0.35, strokeWidth: 7,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation(Colors.orange))),
              Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.light_mode, color: Colors.orange, size: 20),
                Text('LUX', style: GoogleFonts.cairo(color: Colors.white54, fontSize: 9)),
              ]),
            ]),
          ]),
        ),

        const SizedBox(height: 24),

        // ── Categories ──
        _sectionTitle('الفئات'),
        const SizedBox(height: 14),
        SizedBox(height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            reverse: true,
            itemCount: DummyData.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = DummyData.categories[i];
              final active = i == 0;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: active ? AppColors.primary : const Color(0xFFE0E0E0))),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(c['icon']!, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(c['ar']!, style: GoogleFonts.cairo(
                    color: active ? Colors.white : AppColors.textDark,
                    fontWeight: FontWeight.w600, fontSize: 12)),
                ]),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        // ── Plants grid ──
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _sectionTitle('نباتات مزهرة'),
          GestureDetector(
            onTap: () {},
            child: Text('عرض الكل', style: GoogleFonts.cairo(
              color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600))),
        ]),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.69,
            crossAxisSpacing: 14, mainAxisSpacing: 14),
          itemCount: DummyData.plants.length,
          itemBuilder: (ctx, i) => _plantCard(ctx, DummyData.plants[i]),
        ),

        const SizedBox(height: 100),
      ]),
    );
  }

  Widget _toolCard(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2))),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center, style: GoogleFonts.cairo(
            color: color, fontSize: 9.5, fontWeight: FontWeight.w600)),
        ]),
      ),
    ));
  }

  Widget _sectionTitle(String title) => Text(title, style: GoogleFonts.cairo(
    fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark));

  Widget _plantCard(BuildContext context, PlantModel plant) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 12, offset: const Offset(0, 4))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(children: [
              Image.network(plant.imageUrl, height: 130, width: double.infinity, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 130, color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary, size: 40))),
              Positioned(top: 8, left: 8,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9), shape: BoxShape.circle),
                  child: Icon(
                    plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: plant.isFavorite ? Colors.red : AppColors.textLight, size: 15))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(plant.nameAr, style: GoogleFonts.cairo(
                fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark)),
              const SizedBox(height: 2),
              Text(plant.scientificName, style: GoogleFonts.cairo(
                fontSize: 10, color: AppColors.textLight, fontStyle: FontStyle.italic)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentLight, borderRadius: BorderRadius.circular(8)),
                child: Text(plant.difficultyAr, style: GoogleFonts.cairo(
                  fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.w600))),
            ]),
          ),
        ]),
      ),
    );
  }
}
