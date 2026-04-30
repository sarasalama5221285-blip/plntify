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
  String _searchQuery = '';
  String _sortBy = 'الاسم';
  String _difficultyFilter = 'الكل';
  final _searchCtrl = TextEditingController();

  // Category → plant.category mapping
  static const _catMap = {
    1: 'Flowering', 2: 'Succulent', 3: 'Tree',
    4: 'Herb', 5: 'Fruit', 6: 'Vegetable',
  };

  List<PlantModel> get _filteredPlants {
    var list = List<PlantModel>.from(DummyData.plants);

    // 1) Category filter
    if (_selectedCategory != 0) {
      final cat = _catMap[_selectedCategory] ?? '';
      list = list.where((p) => p.category.toLowerCase().contains(cat.toLowerCase())).toList();
    }

    // 2) Search filter
    if (_searchQuery.isNotEmpty) {
      list = list.where((p) =>
        p.nameAr.contains(_searchQuery) ||
        p.scientificName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        p.categoryAr.contains(_searchQuery)).toList();
    }

    // 3) Difficulty filter
    if (_difficultyFilter != 'الكل') {
      list = list.where((p) => p.difficultyAr == _difficultyFilter).toList();
    }

    // 4) Sort
    if (_sortBy == 'الاسم') {
      list.sort((a, b) => a.nameAr.compareTo(b.nameAr));
    } else if (_sortBy == 'الأسهل') {
      final order = {'سهلة': 0, 'متوسطة': 1, 'صعبة': 2};
      list.sort((a, b) => (order[a.difficultyAr] ?? 1).compareTo(order[b.difficultyAr] ?? 1));
    } else if (_sortBy == 'المفضلة') {
      list.sort((a, b) => (b.isFavorite ? 1 : 0).compareTo(a.isFavorite ? 1 : 0));
    }

    return list;
  }

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final plants = _filteredPlants;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: Directionality(textDirection: TextDirection.rtl,
        child: Column(children: [

          // ── Header ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('موسوعة النباتات', style: GoogleFonts.cairo(
                  fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                GestureDetector(
                  onTap: () => _showFilterSheet(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: (_difficultyFilter != 'الكل' || _sortBy != 'الاسم')
                        ? AppColors.primary : AppColors.accentLight,
                      borderRadius: BorderRadius.circular(10)),
                    child: Icon(Icons.tune_rounded,
                      color: (_difficultyFilter != 'الكل' || _sortBy != 'الاسم')
                        ? Colors.white : AppColors.primary, size: 22))),
              ]),
              const SizedBox(height: 14),
              // Search bar
              TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _searchQuery = v),
                decoration: InputDecoration(
                  hintText: 'ابحث باسم النبات...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                  suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, size: 18, color: AppColors.textLight),
                        onPressed: () { _searchCtrl.clear(); setState(() => _searchQuery = ''); })
                    : null,
                  filled: true, fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
              ),
              const SizedBox(height: 12),
            ]),
          ),

          // ── Category chips ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 14),
            child: SizedBox(height: 44,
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

          // ── Results count + active filters ──
          if (_searchQuery.isNotEmpty || _selectedCategory != 0 || _difficultyFilter != 'الكل')
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(children: [
                Text('${plants.length} نتيجة', style: GoogleFonts.cairo(
                  color: AppColors.textLight, fontSize: 12)),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() {
                    _selectedCategory = 0; _searchQuery = ''; _searchCtrl.clear();
                    _difficultyFilter = 'الكل'; _sortBy = 'الاسم';
                  }),
                  child: Text('مسح الكل', style: GoogleFonts.cairo(
                    color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600))),
              ]),
            ),

          // ── Grid ──
          Expanded(child: plants.isEmpty
            ? _emptyState()
            : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.72,
                  crossAxisSpacing: 14, mainAxisSpacing: 14),
                itemCount: plants.length,
                itemBuilder: (ctx, i) => _plantCard(ctx, plants[i]),
              )),
        ]),
      )),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setSS) => Directionality(textDirection: TextDirection.rtl,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
            padding: const EdgeInsets.all(20),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              // Handle
              Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD), borderRadius: BorderRadius.circular(2))),
              Text('تصفية وترتيب', style: GoogleFonts.cairo(
                fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 20),

              // Sort
              Align(alignment: Alignment.centerRight,
                child: Text('الترتيب', style: GoogleFonts.cairo(
                  fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark))),
              const SizedBox(height: 10),
              Wrap(spacing: 8, children: ['الاسم', 'الأسهل', 'المفضلة'].map((opt) {
                final sel = _sortBy == opt;
                return GestureDetector(
                  onTap: () { setSS(() {}); setState(() => _sortBy = opt); },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sel ? AppColors.primary : const Color(0xFFDDDDDD))),
                    child: Text(opt, style: GoogleFonts.cairo(
                      color: sel ? Colors.white : AppColors.textDark,
                      fontWeight: sel ? FontWeight.w700 : FontWeight.w400, fontSize: 13))),
                );
              }).toList()),
              const SizedBox(height: 20),

              // Difficulty
              Align(alignment: Alignment.centerRight,
                child: Text('مستوى الصعوبة', style: GoogleFonts.cairo(
                  fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark))),
              const SizedBox(height: 10),
              Wrap(spacing: 8,
                children: ['الكل', 'سهلة', 'متوسطة', 'صعبة'].map((d) {
                  final sel = _difficultyFilter == d;
                  Color chipColor = AppColors.primary;
                  if (d == 'سهلة') chipColor = const Color(0xFF2E7D32);
                  if (d == 'متوسطة') chipColor = const Color(0xFFF57F17);
                  if (d == 'صعبة') chipColor = const Color(0xFFE53935);
                  return GestureDetector(
                    onTap: () { setSS(() {}); setState(() => _difficultyFilter = d); },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                      decoration: BoxDecoration(
                        color: sel ? chipColor : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? chipColor : const Color(0xFFDDDDDD))),
                      child: Text(d, style: GoogleFonts.cairo(
                        color: sel ? Colors.white : AppColors.textDark,
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w400, fontSize: 13))),
                  );
                }).toList()),
              const SizedBox(height: 24),

              // Apply
              SizedBox(width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: Text('تطبيق الفلتر', style: GoogleFonts.cairo(
                    fontWeight: FontWeight.w700, fontSize: 15)))),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.search_off, size: 60, color: AppColors.textLight),
      const SizedBox(height: 12),
      Text('لا توجد نتائج', style: GoogleFonts.cairo(
        fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textDark)),
      const SizedBox(height: 6),
      Text('جرب فئة أو كلمة مختلفة', style: GoogleFonts.cairo(
        color: AppColors.textLight, fontSize: 13)),
    ]));
  }

  Widget _plantCard(BuildContext context, PlantModel plant) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: plant))),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 10, offset: const Offset(0, 3))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 3, child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(fit: StackFit.expand, children: [
              Image.network(plant.imageUrl, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.accentLight,
                  child: const Icon(Icons.eco, color: AppColors.primary, size: 40))),
              Positioned(top: 8, right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _diffColor(plant.difficultyAr).withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(10)),
                  child: Text(plant.difficultyAr, style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)))),
              if (plant.isFavorite)
                Positioned(top: 8, left: 8,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9), shape: BoxShape.circle),
                    child: const Icon(Icons.favorite, color: Colors.red, size: 13))),
            ])),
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
                const Icon(Icons.water_drop_outlined, size: 11, color: Color(0xFF1565C0)),
                const SizedBox(width: 3),
                Expanded(child: Text(plant.water, style: GoogleFonts.cairo(
                  fontSize: 9, color: AppColors.textLight),
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              ]),
            ]),
          )),
        ]),
      ),
    );
  }

  Color _diffColor(String diff) {
    if (diff == 'سهلة') return const Color(0xFF2E7D32);
    if (diff == 'صعبة') return const Color(0xFFE53935);
    return const Color(0xFFF57F17);
  }
}
