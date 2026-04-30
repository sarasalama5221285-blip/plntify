import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../theme.dart';
import '../models/data.dart';

class LightMeterScreen extends StatefulWidget {
  const LightMeterScreen({super.key});
  @override
  State<LightMeterScreen> createState() => _LightMeterScreenState();
}

class _LightMeterScreenState extends State<LightMeterScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;
  double _lux = 0.35; // 0-1 normalized

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  int get _luxValue => (_lux * 10000).toInt();

  String get _lightLevel {
    if (_lux < 0.1) return 'ظلام تام';
    if (_lux < 0.25) return 'إضاءة خافتة';
    if (_lux < 0.45) return 'إضاءة منخفضة';
    if (_lux < 0.65) return 'إضاءة متوسطة';
    if (_lux < 0.85) return 'إضاءة جيدة';
    return 'إضاءة مباشرة';
  }

  Color get _lightColor {
    if (_lux < 0.25) return const Color(0xFF37474F);
    if (_lux < 0.45) return const Color(0xFF6A1B9A);
    if (_lux < 0.65) return const Color(0xFFF57F17);
    return const Color(0xFFFFD600);
  }

  String get _advice {
    if (_lux < 0.25) return 'الإضاءة غير كافية لمعظم النباتات. أضف مصدر ضوء اصطناعي.';
    if (_lux < 0.45) return 'مناسب للنباتات الداخلية كالنخيل والفيكس.';
    if (_lux < 0.65) return 'مثالي للنباتات ذات الضوء المنخفض–المتوسط.';
    return 'مناسب لمعظم النباتات المزهرة والعصاريات.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B0E),
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 17)),
              ),
              const Spacer(),
              Text('قياس شدة الإضاءة', style: GoogleFonts.cairo(
                color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.info_outline, color: Colors.white70, size: 18)),
            ]),
          ),

          // Main gauge
          Expanded(child: Center(
            child: AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => Stack(alignment: Alignment.center, children: [
                // Outer glow rings
                for (int i = 3; i >= 1; i--)
                  Container(
                    width: 180.0 + i * 40,
                    height: 180.0 + i * 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _lightColor.withValues(
                          alpha: (0.04 + _anim.value * 0.04) / i),
                        width: 1),
                    ),
                  ),
                // Main circle
                Container(
                  width: 200, height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      _lightColor.withValues(alpha: 0.3 + _anim.value * 0.1),
                      _lightColor.withValues(alpha: 0.05),
                    ]),
                    border: Border.all(
                      color: _lightColor.withValues(alpha: 0.5), width: 2),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.light_mode_rounded, color: _lightColor,
                      size: 36 + _anim.value * 4),
                    const SizedBox(height: 8),
                    Text(_luxValue.toString(), style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 38, fontWeight: FontWeight.w900)),
                    Text('LUX', style: GoogleFonts.cairo(
                      color: Colors.white54, fontSize: 14, letterSpacing: 3)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: _lightColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20)),
                      child: Text(_lightLevel, style: GoogleFonts.cairo(
                        color: _lightColor, fontSize: 13, fontWeight: FontWeight.w700)),
                    ),
                  ]),
                ),
              ]),
            ),
          )),

          // LUX bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('0', style: GoogleFonts.cairo(color: Colors.white38, fontSize: 11)),
                Text('5000', style: GoogleFonts.cairo(color: Colors.white38, fontSize: 11)),
                Text('10000+', style: GoogleFonts.cairo(color: Colors.white38, fontSize: 11)),
              ]),
              const SizedBox(height: 6),
              SliderTheme(
                data: SliderThemeData(
                  trackHeight: 8,
                  thumbColor: _lightColor,
                  activeTrackColor: _lightColor,
                  inactiveTrackColor: Colors.white.withValues(alpha: 0.15),
                  overlayColor: _lightColor.withValues(alpha: 0.15),
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                ),
                child: Slider(value: _lux, onChanged: (v) => setState(() => _lux = v)),
              ),
              Text('حرّك للمحاكاة', style: GoogleFonts.cairo(
                color: Colors.white38, fontSize: 11)),
            ]),
          ),

          const SizedBox(height: 20),

          // Bottom cards
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(Icons.tips_and_updates_outlined, color: _lightColor, size: 18),
                const SizedBox(width: 8),
                Text('توصية', style: GoogleFonts.cairo(
                  color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
              const SizedBox(height: 8),
              Text(_advice, style: GoogleFonts.cairo(
                color: Colors.white, fontSize: 13, height: 1.6)),
              const SizedBox(height: 16),
              // Plants suitable for current light
              Text('نباتات مناسبة لهذه الإضاءة', style: GoogleFonts.cairo(
                color: Colors.white54, fontSize: 12)),
              const SizedBox(height: 10),
              SizedBox(height: 64,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  itemCount: DummyData.plants.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final p = DummyData.plants[i];
                    return Column(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(p.imageUrl, width: 44, height: 44,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 44, height: 44, color: AppColors.accentLight,
                            child: const Icon(Icons.eco, color: AppColors.primary, size: 20)))),
                      const SizedBox(height: 4),
                      SizedBox(width: 50, child: Text(p.nameAr, textAlign: TextAlign.center,
                        style: GoogleFonts.cairo(color: Colors.white60, fontSize: 8),
                        maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ]);
                  },
                ),
              ),
            ]),
          ),
        ])),
      ),
    );
  }
}
