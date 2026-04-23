import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import 'plant_detail_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key});
  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  int _selectedCategory = 0;
  final _search = TextEditingController();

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
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('موسوعة النباتات', style: GoogleFonts.cairo(
                    fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.accentLight,
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.filter_list, color: AppColors.primary, size: 22),
                  ),
                ]),
                const SizedBox(height: 14),
                TextField(
                  controller: _search,
                  decoration: InputDecoration(
                    hintText: 'ابحث عن النباتات',
                    prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  ),
                ),
              ]),
            ),
            // Categories row
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 16),
              child: SizedBox(
                height: 44,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemCount: DummyData.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final c = DummyData.categories[i];
                    final active = _selectedCategory == i;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: active ? AppColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: active ? AppColors.primary : const Color(0xFFDDDDDD))),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Text(c['icon']!, style: const TextStyle(fontSize: 14)),
                          const SizedBox(width: 6),
                          Text(c['ar']!, style: GoogleFonts.cairo(
                            color: active ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.w600, fontSize: 12)),
                        ]),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Grid
            Expanded(child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 0.72,
                crossAxisSpacing: 14, mainAxisSpacing: 14),
              itemCount: DummyData.plants.length,
              itemBuilder: (ctx, i) => _plantCard(ctx, DummyData.plants[i]),
            )),
          ]),
        ),
      ),
    );
  }

  Widget _plantCard(BuildContext context, PlantModel plant) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.network(plant.imageUrl, width: double.infinity, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary, size: 40))),
            ),
          ),
          Expanded(flex: 2, child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(plant.nameAr, style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(plant.scientificName, style: GoogleFonts.cairo(
                  fontSize: 9, color: AppColors.textLight, fontStyle: FontStyle.italic),
                  maxLines: 1, overflow: TextOverflow.ellipsis),
              ]),
              Row(children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(6)),
                  child: Text(plant.difficultyAr, style: GoogleFonts.cairo(
                    fontSize: 9, color: AppColors.primary, fontWeight: FontWeight.w600)),
                ),
                const Spacer(),
                Icon(plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: plant.isFavorite ? Colors.red : AppColors.textLight, size: 16),
              ]),
            ]),
          )),
        ]),
      ),
    );
  }
}
