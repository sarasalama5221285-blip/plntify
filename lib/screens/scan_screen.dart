import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';
import 'plant_detail_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});
  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;
  bool _scanned = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() { _pulse.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Directionality(textDirection: TextDirection.rtl,
        child: Stack(children: [
          // Dark background with plant imagery
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1502810365585-56ffa361fdde?w=600',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.darkBg)),
          ),
          Container(color: Colors.black.withValues(alpha: 0.65)),
          SafeArea(
            child: Column(children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                    ),
                  ),
                  const Spacer(),
                  Text('تعرف على النبات', style: GoogleFonts.cairo(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.flash_on, color: Colors.white, size: 18),
                  ),
                ]),
              ),
              // Scan frame
              Expanded(child: Center(child: Column(
                mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('وجّه الكاميرا نحو النبات', style: GoogleFonts.cairo(
                    color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 30),
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, child) => Container(
                      width: 250, height: 250,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primaryLight.withValues(alpha: 0.5 + _pulse.value * 0.5),
                          width: 2),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(
                          color: AppColors.primaryLight.withValues(alpha: 0.2 + _pulse.value * 0.3),
                          blurRadius: 20 + _pulse.value * 20)],
                      ),
                      child: child!,
                    ),
                    child: Stack(children: [
                      // Corner brackets
                      ...[
                        const Alignment(-1, -1),
                        const Alignment(1, -1),
                        const Alignment(-1, 1),
                        const Alignment(1, 1),
                      ].map((a) => Positioned(
                        left: a.x > 0 ? null : 10, right: a.x < 0 ? null : 10,
                        top: a.y > 0 ? null : 10, bottom: a.y < 0 ? null : 10,
                        child: SizedBox(width: 30, height: 30,
                          child: CustomPaint(painter: _CornerPainter(a))),
                      )),
                      Center(child: Icon(Icons.center_focus_weak,
                        color: Colors.white.withValues(alpha: 0.3), size: 60)),
                    ]),
                  ),
                  const SizedBox(height: 30),
                  Text('1184 - 8430', style: GoogleFonts.cairo(
                    color: Colors.white38, fontSize: 12)),
                ],
              ))),
              // Bottom controls
              Container(
                padding: const EdgeInsets.all(30),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    _bottomAction(Icons.photo_library_outlined, 'من المعرض'),
                    GestureDetector(
                      onTap: () {
                        setState(() => _scanned = true);
                        Future.delayed(const Duration(seconds: 1), () {
                          if (mounted) Navigator.pushReplacement(context,
                            MaterialPageRoute(builder: (_) =>
                              PlantDetailScreen(plant: DummyData.plants[0])));
                        });
                      },
                      child: AnimatedBuilder(
                        animation: _pulse,
                        builder: (_, child) => Container(
                          width: 72, height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                            boxShadow: [BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.4 + _pulse.value * 0.3),
                              blurRadius: 16 + _pulse.value * 10)],
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                            color: Colors.white, size: 32),
                        ),
                      ),
                    ),
                    _bottomAction(Icons.search, 'بحث بالاسم'),
                  ]),
                  const SizedBox(height: 16),
                  if (_scanned)
                    Text('جارٍ التعرف على النبات...', style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 14))
                  else
                    Text('اضغط لالتقاط صورة', style: GoogleFonts.cairo(
                      color: Colors.white60, fontSize: 13)),
                ]),
              ),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _bottomAction(IconData icon, String label) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(14)),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
      const SizedBox(height: 6),
      Text(label, style: GoogleFonts.cairo(color: Colors.white70, fontSize: 11)),
    ]);
  }
}

class _CornerPainter extends CustomPainter {
  final Alignment align;
  _CornerPainter(this.align);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryLight
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final x = align.x > 0 ? size.width : 0.0;
    final y = align.y > 0 ? size.height : 0.0;
    final dx = align.x > 0 ? -size.width : size.width;
    final dy = align.y > 0 ? -size.height : size.height;
    canvas.drawLine(Offset(x, y), Offset(x + dx, y), paint);
    canvas.drawLine(Offset(x, y), Offset(x, y + dy), paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
