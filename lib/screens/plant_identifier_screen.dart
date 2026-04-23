import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import 'plant_detail_screen.dart';

class PlantIdentifierScreen extends StatefulWidget {
  const PlantIdentifierScreen({super.key});
  @override
  State<PlantIdentifierScreen> createState() => _PlantIdentifierScreenState();
}

class _PlantIdentifierScreenState extends State<PlantIdentifierScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  bool _identified = false;
  bool _loading = false;
  PlantModel? _result;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() { _pulseCtrl.dispose(); super.dispose(); }

  void _simulate() {
    setState(() { _loading = true; _identified = false; });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() {
        _loading = false;
        _identified = true;
        _result = DummyData.plants[0];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Directionality(textDirection: TextDirection.rtl,
        child: Stack(children: [
          // Bg image
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1463936575829-25148e1db1b8?w=600',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: const Color(0xFF0D1B0E)))),
          Container(color: Colors.black.withValues(alpha: 0.6)),

          SafeArea(child: Column(children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                _glassBtn(Icons.close, () => Navigator.pop(context)),
                const Spacer(),
                Text('تعرف على أي نبات', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                const Spacer(),
                _glassBtn(Icons.flash_on, () {}),
              ]),
            ),

            // Scanner area
            Expanded(child: Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center, children: [
              if (!_identified) ...[
                Text('اروف ةيلأ هجو', style: GoogleFonts.cairo(
                  color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 8),
                Text('الكاميرا نحو النبات', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 30),
                // Animated scan frame
                AnimatedBuilder(
                  animation: _pulseCtrl,
                  builder: (_, child) => Container(
                    width: 240, height: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: AppColors.primaryLight.withValues(
                          alpha: 0.4 + _pulseCtrl.value * 0.6),
                        width: 2),
                      boxShadow: [BoxShadow(
                        color: AppColors.primaryLight.withValues(
                          alpha: 0.15 + _pulseCtrl.value * 0.25),
                        blurRadius: 20 + _pulseCtrl.value * 20)],
                    ),
                    child: child,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(fit: StackFit.expand, children: [
                      Image.network(
                        DummyData.plants[0].imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: Colors.black38)),
                      if (_loading)
                        Container(
                          color: Colors.black45,
                          child: const Center(child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation(Colors.white)))),
                    ]),
                  ),
                ),
              ] else ...[
                // Result card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  child: Column(children: [
                    Row(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(_result!.imageUrl,
                          width: 70, height: 70, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 70, height: 70, color: AppColors.accentLight,
                            child: const Icon(Icons.eco, color: AppColors.primary, size: 32))),
                      ),
                      const SizedBox(width: 14),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8)),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.check_circle, color: Colors.green, size: 12),
                            const SizedBox(width: 4),
                            Text('تم التعرف على النبات', style: GoogleFonts.cairo(
                              color: Colors.green, fontSize: 10, fontWeight: FontWeight.w600)),
                          ]),
                        ),
                        const SizedBox(height: 6),
                        Text(_result!.nameAr, style: GoogleFonts.cairo(
                          fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                        Text(_result!.scientificName, style: GoogleFonts.cairo(
                          fontSize: 11, color: AppColors.textLight, fontStyle: FontStyle.italic)),
                      ])),
                    ]),
                    const SizedBox(height: 16),
                    const Divider(color: Color(0xFFF0F0F0)),
                    const SizedBox(height: 12),
                    Row(children: [
                      _resultChip(Icons.light_mode_outlined, _result!.light, const Color(0xFFF57F17)),
                      const SizedBox(width: 8),
                      _resultChip(Icons.water_drop_outlined, _result!.water, const Color(0xFF1565C0)),
                      const SizedBox(width: 8),
                      _resultChip(Icons.thermostat_outlined, _result!.temp, const Color(0xFFE53935)),
                    ]),
                    const SizedBox(height: 16),
                    Row(children: [
                      Expanded(child: OutlinedButton(
                        onPressed: () => setState(() { _identified = false; _result = null; }),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: Text('مسح مجدداً', style: GoogleFonts.cairo(
                          color: AppColors.primary, fontWeight: FontWeight.w700)))),
                      const SizedBox(width: 10),
                      Expanded(child: ElevatedButton(
                        onPressed: () => Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (_) => PlantDetailScreen(plant: _result!))),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12)),
                        child: Text('عرض التفاصيل', style: GoogleFonts.cairo(
                          color: Colors.white, fontWeight: FontWeight.w700)))),
                    ]),
                  ]),
                ),
              ],
            ])),
            ),

            // Bottom actions
            if (!_identified)
              Container(
                padding: const EdgeInsets.fromLTRB(30, 16, 30, 30),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _bottomAction(Icons.photo_library_outlined, 'من المعرض'),
                  GestureDetector(
                    onTap: _simulate,
                    child: AnimatedBuilder(
                      animation: _pulseCtrl,
                      builder: (_, child) => Container(
                        width: 70, height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          boxShadow: [BoxShadow(
                            color: AppColors.primary.withValues(
                              alpha: 0.3 + _pulseCtrl.value * 0.3),
                            blurRadius: 12 + _pulseCtrl.value * 12)]),
                        child: child),
                      child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 30),
                    ),
                  ),
                  _bottomAction(Icons.search, 'بحث بالاسم'),
                ]),
              ),
          ])),
        ]),
      ),
    );
  }

  Widget _glassBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2))),
        child: Icon(icon, color: Colors.white, size: 20)),
    );
  }

  Widget _bottomAction(IconData icon, String label) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14)),
        child: Icon(icon, color: Colors.white, size: 22)),
      const SizedBox(height: 6),
      Text(label, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 11)),
    ]);
  }

  Widget _resultChip(IconData icon, String val, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2))),
      child: Column(children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(height: 3),
        Text(val, textAlign: TextAlign.center, style: GoogleFonts.cairo(
          fontSize: 9, color: AppColors.textDark, fontWeight: FontWeight.w600),
          maxLines: 2, overflow: TextOverflow.ellipsis),
      ]),
    ));
  }
}
