import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../theme.dart';
import '../models/data.dart';

class TemperatureScreen extends StatefulWidget {
  final double initialTemp;
  const TemperatureScreen({super.key, this.initialTemp = 24.0});
  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late double _temp;
  bool _isCelsius = true;

  @override
  void initState() {
    super.initState();
    _temp = widget.initialTemp;
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat(reverse: true);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  double get _displayTemp => _isCelsius ? _temp : (_temp * 9 / 5) + 32;
  String get _unit => _isCelsius ? '°C' : '°F';

  Color get _tempColor {
    if (_temp < 10) return const Color(0xFF1565C0);
    if (_temp < 18) return const Color(0xFF0288D1);
    if (_temp < 25) return const Color(0xFF2E7D32);
    if (_temp < 35) return const Color(0xFFF57F17);
    return const Color(0xFFE53935);
  }

  String get _tempStatus {
    if (_temp < 10) return 'بارد جداً ❄️';
    if (_temp < 18) return 'بارد 🌬️';
    if (_temp < 25) return 'مثالي ✅';
    if (_temp < 32) return 'دافئ ☀️';
    return 'حار جداً 🔥';
  }

  String get _advice {
    if (_temp < 10) return 'معظم النباتات تتوقف عن النمو — انقل النباتات للداخل.';
    if (_temp < 18) return 'مناسب لنباتات الصحراء والصبار والنباتات الجبلية.';
    if (_temp < 25) return 'النطاق المثالي لمعظم النباتات الداخلية والمزهرة.';
    if (_temp < 32) return 'تأكد من الري الكافي والتهوية الجيدة.';
    return 'خطر على معظم النباتات — أبعدها عن مصادر الحرارة.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [

          // ── Header ──
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_tempColor.withValues(alpha: 0.8), _tempColor],
                begin: Alignment.topLeft, end: Alignment.bottomRight)),
            child: Column(children: [
              Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 17))),
                const Spacer(),
                Text('قياس درجة الحرارة', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                const Spacer(),
                // C/F toggle
                GestureDetector(
                  onTap: () => setState(() => _isCelsius = !_isCelsius),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20)),
                    child: Text(_isCelsius ? '°C / °F' : '°F / °C',
                      style: GoogleFonts.cairo(color: Colors.white, fontSize: 13,
                        fontWeight: FontWeight.w700)))),
              ]),
              const SizedBox(height: 28),

              // ── Thermometer gauge ──
              AnimatedBuilder(
                animation: _ctrl,
                builder: (_, __) => SizedBox(
                  width: 180, height: 180,
                  child: CustomPaint(
                    painter: _TempGaugePainter(
                      value: _temp / 50, color: _tempColor, pulse: _ctrl.value),
                    child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Text('🌡️', style: const TextStyle(fontSize: 28)),
                      const SizedBox(height: 4),
                      Text('${_displayTemp.toStringAsFixed(1)}$_unit',
                        style: GoogleFonts.cairo(color: Colors.white, fontSize: 30,
                          fontWeight: FontWeight.w900)),
                      Text(_tempStatus, style: GoogleFonts.cairo(
                        color: Colors.white.withValues(alpha: 0.85), fontSize: 12)),
                    ])),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Slider
              SliderTheme(
                data: SliderThemeData(
                  trackHeight: 6,
                  thumbColor: Colors.white,
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                  overlayColor: Colors.white.withValues(alpha: 0.1)),
                child: Slider(value: _temp, min: 0, max: 50,
                  onChanged: (v) => setState(() => _temp = v)),
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('0°C ❄️', style: GoogleFonts.cairo(color: Colors.white60, fontSize: 11)),
                  Text('اسحب لتغيير القيمة', style: GoogleFonts.cairo(
                    color: Colors.white54, fontSize: 11)),
                  Text('50°C 🔥', style: GoogleFonts.cairo(color: Colors.white60, fontSize: 11)),
                ]),
            ]),
          ),

          // ── Body ──
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              // Advice card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _tempColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _tempColor.withValues(alpha: 0.2))),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.tips_and_updates_outlined, color: _tempColor, size: 22),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('توصية الحرارة', style: GoogleFonts.cairo(
                      fontWeight: FontWeight.w700, fontSize: 14, color: _tempColor)),
                    const SizedBox(height: 6),
                    Text(_advice, style: GoogleFonts.cairo(
                      fontSize: 13, color: AppColors.textMedium, height: 1.6)),
                  ])),
                ]),
              ),
              const SizedBox(height: 20),

              // Temp zones
              Text('مناطق درجات الحرارة', style: GoogleFonts.cairo(
                fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 12),
              ...[
                {'label': 'بارد جداً', 'range': '0° - 10°', 'color': const Color(0xFF1565C0),
                 'plants': 'نباتات الجبال والقطب', 'icon': '❄️'},
                {'label': 'بارد', 'range': '10° - 18°', 'color': const Color(0xFF0288D1),
                 'plants': 'الصبار والنباتات الصحراوية', 'icon': '🌬️'},
                {'label': 'مثالي', 'range': '18° - 25°', 'color': const Color(0xFF2E7D32),
                 'plants': 'معظم النباتات الداخلية', 'icon': '✅'},
                {'label': 'دافئ', 'range': '25° - 32°', 'color': const Color(0xFFF57F17),
                 'plants': 'النباتات الاستوائية', 'icon': '☀️'},
                {'label': 'حار', 'range': '32° - 50°', 'color': const Color(0xFFE53935),
                 'plants': 'خطر على معظم النباتات', 'icon': '🔥'},
              ].map((z) {
                final isActive = _temp >= _parseMin(z['range'] as String)
                    && _temp < _parseMax(z['range'] as String);
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isActive ? (z['color'] as Color).withValues(alpha: 0.12) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isActive ? z['color'] as Color : const Color(0xFFEEEEEE),
                      width: isActive ? 1.5 : 1)),
                  child: Row(children: [
                    Text(z['icon'] as String, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(z['label'] as String, style: GoogleFonts.cairo(
                        fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                        fontSize: 13, color: isActive ? z['color'] as Color : AppColors.textDark)),
                      Text(z['plants'] as String, style: GoogleFonts.cairo(
                        fontSize: 11, color: AppColors.textLight)),
                    ])),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: (z['color'] as Color).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12)),
                      child: Text(z['range'] as String, style: GoogleFonts.cairo(
                        color: z['color'] as Color, fontSize: 11, fontWeight: FontWeight.w700))),
                    if (isActive) ...[
                      const SizedBox(width: 8),
                      Icon(Icons.check_circle, color: z['color'] as Color, size: 18),
                    ],
                  ]),
                );
              }),

              const SizedBox(height: 20),

              // Plants suitable for current temp
              Text('نباتات مناسبة (${_temp.toInt()}°C)', style: GoogleFonts.cairo(
                fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 12),
              ...DummyData.plants.take(4).map((p) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6, offset: const Offset(0, 2))]),
                child: Row(children: [
                  ClipRRect(borderRadius: BorderRadius.circular(8),
                    child: Image.network(p.imageUrl, width: 42, height: 42, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(width: 42, height: 42,
                        color: AppColors.accentLight,
                        child: const Icon(Icons.eco, color: AppColors.primary, size: 20)))),
                  const SizedBox(width: 12),
                  Expanded(child: Text(p.nameAr, style: GoogleFonts.cairo(
                    fontWeight: FontWeight.w700, fontSize: 13))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _tempColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20)),
                    child: Text(p.temp, style: GoogleFonts.cairo(
                      color: _tempColor, fontSize: 11, fontWeight: FontWeight.w600))),
                ]),
              )),
            ]),
          )),
        ])),
      ),
    );
  }

  double _parseMin(String range) => double.parse(range.split('°').first.trim());
  double _parseMax(String range) {
    final parts = range.split(' - ');
    return double.parse(parts.last.replaceAll('°', '').trim());
  }
}

class _TempGaugePainter extends CustomPainter {
  final double value, pulse;
  final Color color;
  _TempGaugePainter({required this.value, required this.color, required this.pulse});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final bg = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke..strokeWidth = 10..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
      -math.pi * 0.75, math.pi * 1.5, false, bg);
    final fg = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke..strokeWidth = 10..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
      -math.pi * 0.75, math.pi * 1.5 * value.clamp(0, 1), false, fg);
  }

  @override
  bool shouldRepaint(_TempGaugePainter o) => o.value != value || o.pulse != pulse;
}
