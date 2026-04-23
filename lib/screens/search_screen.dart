import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import 'plant_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  String _query = '';
  final _recent = ['انايطنج', 'صبار', 'ورد', 'نعناع'];

  List<PlantModel> get _results => _query.isEmpty ? [] :
    DummyData.plants.where((p) =>
      p.nameAr.contains(_query) ||
      p.scientificName.toLowerCase().contains(_query.toLowerCase()) ||
      p.categoryAr.contains(_query)
    ).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new,
                  color: AppColors.textDark, size: 20)),
              const SizedBox(width: 12),
              Expanded(child: TextField(
                controller: _ctrl,
                autofocus: true,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'ابحث عن النباتات...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                  suffixIcon: _query.isNotEmpty
                    ? IconButton(icon: const Icon(Icons.close, size: 18),
                        onPressed: () { _ctrl.clear(); setState(() => _query = ''); })
                    : null,
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              )),
            ]),
          ),

          Expanded(child: _query.isEmpty ? _emptySearch() : _searchResults()),
        ])),
      ),
    );
  }

  Widget _emptySearch() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('البحث الأخير', style: GoogleFonts.cairo(
          fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8,
          children: _recent.map((r) => GestureDetector(
            onTap: () { _ctrl.text = r; setState(() => _query = r); },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFDDDDDD))),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.history, size: 14, color: AppColors.textLight),
                const SizedBox(width: 6),
                Text(r, style: GoogleFonts.cairo(color: AppColors.textMedium, fontSize: 13)),
              ]),
            ),
          )).toList()),
        const SizedBox(height: 28),
        Text('تصفح حسب الفئة', style: GoogleFonts.cairo(
          fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3, childAspectRatio: 1.1,
          crossAxisSpacing: 10, mainAxisSpacing: 10,
          children: DummyData.categories.skip(1).map((c) => GestureDetector(
            onTap: () { _ctrl.text = c['ar']!; setState(() => _query = c['ar']!); },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFEEEEEE))),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(c['icon']!, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 6),
                Text(c['ar']!, style: GoogleFonts.cairo(
                  fontSize: 11, color: AppColors.textDark, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center),
              ]),
            ),
          )).toList(),
        ),
      ]),
    );
  }

  Widget _searchResults() {
    if (_results.isEmpty) {
      return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.search_off, size: 60, color: AppColors.textLight),
        const SizedBox(height: 12),
        Text('لا توجد نتائج لـ "$_query"', style: GoogleFonts.cairo(
          color: AppColors.textMedium, fontSize: 15)),
      ]));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _results.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (ctx, i) {
        final p = _results[i];
        return GestureDetector(
          onTap: () => Navigator.push(ctx,
            MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: p))),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8, offset: const Offset(0, 2))]),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(p.imageUrl, width: 60, height: 60, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 60, height: 60, color: AppColors.accentLight,
                    child: const Icon(Icons.eco, color: AppColors.primary)))),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.nameAr, style: GoogleFonts.cairo(
                  fontWeight: FontWeight.w700, fontSize: 15)),
                Text(p.scientificName, style: GoogleFonts.cairo(
                  fontSize: 11, color: AppColors.textLight, fontStyle: FontStyle.italic)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight, borderRadius: BorderRadius.circular(8)),
                  child: Text(p.categoryAr, style: GoogleFonts.cairo(
                    fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.w600))),
              ])),
              const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textLight),
            ]),
          ),
        );
      },
    );
  }
}
