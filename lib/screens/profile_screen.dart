import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import '../models/app_state.dart';
import 'plant_detail_screen.dart';
import 'settings_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  String _userName = 'المستخدم الفاني';
  bool _hasPhoto = false; // simulates having a profile photo

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() { _tabs.dispose(); super.dispose(); }

  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Directionality(textDirection: TextDirection.rtl,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(color: const Color(0xFFDDDDDD),
                borderRadius: BorderRadius.circular(2))),
            Text('تغيير صورة الملف الشخصي', style: GoogleFonts.cairo(
              fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            _photoOption(Icons.camera_alt_rounded, 'التقط صورة', const Color(0xFF1565C0), () {
              Navigator.pop(context);
              setState(() => _hasPhoto = true);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('تم تحديث صورتك الشخصية 📸',
                  style: GoogleFonts.cairo(color: Colors.white)),
                backgroundColor: AppColors.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
            }),
            const SizedBox(height: 12),
            _photoOption(Icons.photo_library_rounded, 'اختر من المعرض', AppColors.primary, () {
              Navigator.pop(context);
              setState(() => _hasPhoto = true);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('تم تحديث صورتك الشخصية 🖼️',
                  style: GoogleFonts.cairo(color: Colors.white)),
                backgroundColor: AppColors.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
            }),
            if (_hasPhoto) ...[
              const SizedBox(height: 12),
              _photoOption(Icons.delete_outline, 'حذف الصورة', const Color(0xFFE53935), () {
                Navigator.pop(context);
                setState(() => _hasPhoto = false);
              }),
            ],
            SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
          ]),
        ),
      ),
    );
  }

  Widget _photoOption(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.2))),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 22)),
          const SizedBox(width: 14),
          Text(label, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w600, fontSize: 14, color: color)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: NestedScrollView(
          headerSliverBuilder: (_, __) => [
            SliverAppBar(
              expandedHeight: 320,
              pinned: true,
              backgroundColor: AppColors.primary,
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 16)),
                onPressed: () => Navigator.pop(context)),
              actions: [
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.settings_outlined, color: Colors.white, size: 18)),
                  onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()))),
                const SizedBox(width: 8),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                      colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)])),
                  child: SafeArea(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, children: [
                    const SizedBox(height: 20),
                    // Avatar with camera button
                    GestureDetector(
                      onTap: _showPhotoOptions,
                      child: Stack(alignment: Alignment.bottomLeft, children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2), blurRadius: 12)]),
                          child: _hasPhoto
                            ? CircleAvatar(radius: 50,
                                backgroundColor: const Color(0xFF43A047),
                                child: Text('M', style: GoogleFonts.cairo(
                                  color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800)))
                            : const CircleAvatar(radius: 50,
                                backgroundColor: Color(0xFF43A047),
                                child: Icon(Icons.person, color: Colors.white, size: 56))),
                        // Camera badge
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF43A047), width: 1.5)),
                          child: const Icon(Icons.camera_alt, color: AppColors.primary, size: 14)),
                      ]),
                    ),
                    const SizedBox(height: 12),
                    Text(_userName, style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                    Text('example@mail.com', style: GoogleFonts.cairo(
                      color: Colors.white70, fontSize: 13)),
                    const SizedBox(height: 12),
                    // Edit name button
                    GestureDetector(
                      onTap: () async {
                        final name = await Navigator.push<String>(context,
                          MaterialPageRoute(builder: (_) => EditProfileScreen(
                            name: _userName, email: 'example@mail.com')));
                        if (name != null) setState(() => _userName = name);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.3))),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.edit, color: Colors.white, size: 14),
                          const SizedBox(width: 6),
                          Text('تعديل الملف', style: GoogleFonts.cairo(
                            color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                        ]),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Stats
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2))),
                      child: ValueListenableBuilder<List<PlantModel>>(
                        valueListenable: AppState.myGardenPlants,
                        builder: (_, plants, __) => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                          _stat(plants.length.toString(), 'نبات'),
                          _vDivider(),
                          ValueListenableBuilder<List<ReminderModel>>(
                            valueListenable: AppState.myReminders,
                            builder: (_, reminders, __) => _stat(reminders.length.toString(), 'تذكير')),
                          _vDivider(),
                          _stat('28', 'يوم'),
                          _vDivider(),
                          ValueListenableBuilder<Map<String, String>>(
                            valueListenable: AppState.myNotes,
                            builder: (_, notes, __) => _stat(notes.length.toString(), 'مذكرات')),
                        ]),
                      ),
                    ),
                  ])),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabDelegate(TabBar(
                controller: _tabs,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textLight,
                indicatorColor: AppColors.primary,
                indicatorSize: TabBarIndicatorSize.label,
                labelStyle: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 13),
                tabs: const [Tab(text: 'نباتاتي'), Tab(text: 'الإنجازات'), Tab(text: 'النشاط')])),
            ),
          ],
          body: TabBarView(controller: _tabs, children: [
            _plantsTab(),
            _achievementsTab(),
            _activityTab(),
          ]),
        ),
      ),
    );
  }

  Widget _stat(String val, String label) => Column(children: [
    Text(val, style: GoogleFonts.cairo(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
    Text(label, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 11)),
  ]);

  Widget _vDivider() => Container(
    width: 1, height: 28, color: Colors.white.withValues(alpha: 0.3));

  Widget _plantsTab() {
    return ValueListenableBuilder<List<PlantModel>>(
      valueListenable: AppState.myGardenPlants,
      builder: (_, plants, __) {
        if (plants.isEmpty) {
          return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.yard_outlined, size: 56, color: AppColors.textLight),
            const SizedBox(height: 12),
            Text('لا توجد نباتات في حديقتك بعد', style: GoogleFonts.cairo(
              color: AppColors.textLight, fontSize: 14)),
          ]));
        }
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.78,
            crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: plants.length,
          itemBuilder: (ctx, i) {
            final p = plants[i];
            return GestureDetector(
              onTap: () => Navigator.push(ctx,
                MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: p))),
              child: Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8, offset: const Offset(0, 3))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 3, child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(p.imageUrl, width: double.infinity, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: AppColors.accentLight,
                        child: const Icon(Icons.eco, color: AppColors.primary, size: 36))))),
                  Expanded(flex: 2, child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(p.nameAr, style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w700, fontSize: 12),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                      Row(children: [
                        const Icon(Icons.water_drop_outlined, size: 11, color: Color(0xFF1565C0)),
                        const SizedBox(width: 3),
                        Expanded(child: Text(p.water, style: GoogleFonts.cairo(
                          fontSize: 9, color: AppColors.textLight),
                          maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ]),
                    ])))
                ]),
              ),
            );
          },
        );
      },
    );
  }

  Widget _achievementsTab() {
    final achievements = [
      {'icon': '🌱', 'title': 'أول نبتة', 'desc': 'أضفت أول نبتة لحديقتك', 'done': true},
      {'icon': '💧', 'title': 'مستمر في الري', 'desc': 'سقيت نباتاتك 7 أيام متتالية', 'done': true},
      {'icon': '🌿', 'title': 'حديقة صغيرة', 'desc': 'أضفت 5 نباتات لحديقتك', 'done': true},
      {'icon': '🔬', 'title': 'خبير التعرف', 'desc': 'تعرفت على 10 نباتات بالكاميرا', 'done': false},
      {'icon': '🏆', 'title': 'بستاني محترف', 'desc': 'اعتنيت بنباتاتك 30 يوم', 'done': false},
      {'icon': '🌸', 'title': 'عاشق الزهور', 'desc': 'أضفت 5 نباتات مزهرة', 'done': false},
    ];
    return ListView(padding: const EdgeInsets.all(16),
      children: achievements.map((a) {
        final done = a['done'] as bool;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: done
              ? AppColors.primary.withValues(alpha: 0.3) : const Color(0xFFEEEEEE))),
          child: Row(children: [
            Container(width: 48, height: 48,
              decoration: BoxDecoration(
                color: done ? AppColors.accentLight : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(a['icon'] as String,
                style: TextStyle(fontSize: 24,
                  color: done ? null : Colors.grey.withValues(alpha: 0.4))))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(a['title'] as String, style: GoogleFonts.cairo(
                fontWeight: FontWeight.w700, fontSize: 14,
                color: done ? AppColors.textDark : AppColors.textLight)),
              Text(a['desc'] as String, style: GoogleFonts.cairo(
                fontSize: 12, color: AppColors.textLight)),
            ])),
            Icon(done ? Icons.check_circle : Icons.lock_outline,
              color: done ? AppColors.primary : AppColors.textLight, size: 22),
          ]),
        );
      }).toList(),
    );
  }

  Widget _activityTab() {
    final activities = [
      {'icon': '💧', 'text': 'سقيت الجنطيانا', 'time': 'اليوم 08:00', 'color': Color(0xFF1565C0)},
      {'icon': '🌱', 'text': 'أضفت نبات جديد', 'time': 'أمس 14:30', 'color': AppColors.primary},
      {'icon': '🔍', 'text': 'تعرفت على نبات', 'time': 'أمس 11:00', 'color': Color(0xFF6A1B9A)},
      {'icon': '💊', 'text': 'سمدت نبات اللوتس', 'time': '3 أيام', 'color': Color(0xFFF57F17)},
      {'icon': '✂️', 'text': 'قلمت الجنطية باري', 'time': 'أسبوع', 'color': Color(0xFFE53935)},
    ];
    return ListView(padding: const EdgeInsets.all(16),
      children: activities.map((a) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6, offset: const Offset(0, 2))]),
        child: Row(children: [
          Container(width: 42, height: 42,
            decoration: BoxDecoration(
              color: (a['color'] as Color).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(a['icon'] as String,
              style: const TextStyle(fontSize: 20)))),
          const SizedBox(width: 12),
          Expanded(child: Text(a['text'] as String, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.textDark))),
          Text(a['time'] as String, style: GoogleFonts.cairo(
            fontSize: 11, color: AppColors.textLight)),
        ]),
      )).toList(),
    );
  }
}

class _TabDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _TabDelegate(this.tabBar);
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) =>
    Container(color: Colors.white, child: tabBar);
  @override double get maxExtent => tabBar.preferredSize.height;
  @override double get minExtent => tabBar.preferredSize.height;
  @override bool shouldRebuild(_) => false;
}
