import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../theme.dart';
import '../models/data.dart';
import 'light_meter_screen.dart';
import 'temperature_screen.dart';

class HumidityScreen extends StatefulWidget {
  const HumidityScreen({super.key});
  @override
  State<HumidityScreen> createState() => _HumidityScreenState();
}

class _HumidityScreenState extends State<HumidityScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;
  double _humidity = 0.62;
  double _temp = 24.0;
  double _light = 0.35;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  String get _humidityStatus {
    if (_humidity < 0.3) return 'جافة جداً';
    if (_humidity < 0.5) return 'جافة';
    if (_humidity < 0.7) return 'مثالية ✓';
    return 'رطبة جداً';
  }

  Color get _humidityColor {
    if (_humidity < 0.3) return const Color(0xFFE53935);
    if (_humidity < 0.5) return const Color(0xFFF57F17);
    if (_humidity < 0.7) return const Color(0xFF2E7D32);
    return const Color(0xFF1565C0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(textDirection: TextDirection.rtl,
        child: SafeArea(child: Column(children: [
          // ── Header ──
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D47A1), Color(0xFF1565C0), Color(0xFF1976D2)],
                begin: Alignment.topLeft, end: Alignment.bottomRight)),
            child: Column(children: [
              Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18))),
                const Spacer(),
                Text('مقياس الرطوبة', style: GoogleFonts.cairo(
                  color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                const Spacer(),
                Container(width: 36),
              ]),
              const SizedBox(height: 24),
              // ── Gauge ──
              AnimatedBuilder(
                animation: _anim,
                builder: (_, __) => SizedBox(
                  width: 190, height: 190,
                  child: CustomPaint(
                    painter: _HumidityGaugePainter(
                      value: _humidity, color: _humidityColor, pulse: _anim.value),
                    child: Center(child: Column(
                      mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.water_drop, color: Colors.white, size: 26),
                      const SizedBox(height: 4),
                      Text('${(_humidity * 100).toInt()}%', style: GoogleFonts.cairo(
                        color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900)),
                      Text(_humidityStatus, style: GoogleFonts.cairo(
                        color: Colors.white70, fontSize: 12)),
                    ])),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SliderTheme(
                data: SliderThemeData(
                  trackHeight: 6,
                  thumbColor: Colors.white,
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                  overlayColor: Colors.white.withValues(alpha: 0.1)),
                child: Slider(value: _humidity, onChanged: (v) => setState(() => _humidity = v)),
              ),
              Text('اسحب لمحاكاة الرطوبة', style: GoogleFonts.cairo(
                color: Colors.white54, fontSize: 11)),
            ]),
          ),

          // ── Sensor Cards (clickable) ──
          Expanded(child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                // Temperature card → navigates
                Expanded(child: GestureDetector(
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => TemperatureScreen(initialTemp: _temp))),
                  child: _sensorCard(
                    '🌡️', 'درجة الحرارة', '${_temp.toStringAsFixed(1)}°C',
                    const Color(0xFFE53935), _temp / 50,
                    subtitle: 'اضغط للتفاصيل'),
                )),
                const SizedBox(width: 12),
                // Light card → navigates
                Expanded(child: GestureDetector(
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const LightMeterScreen())),
                  child: _sensorCard(
                    '☀️', 'شدة الضوء', '${(_light * 10000).toInt()} LUX',
                    const Color(0xFFF57F17), _light,
                    subtitle: 'اضغط للمزيد'),
                )),
                const SizedBox(width: 12),
                Expanded(child: _sensorCard(
                  '💧', 'الرطوبة', '${(_humidity * 100).toInt()}%',
                  const Color(0xFF1565C0), _humidity,
                  subtitle: 'الحالي')),
              ]),

              const SizedBox(height: 20),

              // ── Temp & Light sliders ──
              _sectionTitle('ضبط القيم'),
              const SizedBox(height: 12),

              _controlCard(
                icon: '🌡️',
                label: 'درجة الحرارة',
                value: '${_temp.toStringAsFixed(1)}°C',
                color: const Color(0xFFE53935),
                min: 0, max: 50,
                sliderValue: _temp,
                minLabel: '0°', maxLabel: '50°',
                onChanged: (v) => setState(() => _temp = v),
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => TemperatureScreen(initialTemp: _temp))),
              ),
              const SizedBox(height: 12),
              _controlCard(
                icon: '☀️',
                label: 'شدة الضوء',
                value: '${(_light * 10000).toInt()} LUX',
                color: const Color(0xFFF57F17),
                min: 0, max: 1,
                sliderValue: _light,
                minLabel: '0', maxLabel: '10K',
                onChanged: (v) => setState(() => _light = v),
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LightMeterScreen())),
              ),

              const SizedBox(height: 20),

              // ── Plants range ──
              _sectionTitle('النطاق الموصى به للنباتات'),
              const SizedBox(height: 12),
              ...DummyData.plants.take(4).map((p) => _plantRow(p)),

              const SizedBox(height: 20),

              // ── Tips ──
              _sectionTitle('نصائح الرطوبة'),
              const SizedBox(height: 12),
              _tipCard('💡', 'رش الأوراق',
                'رش أوراق النباتات بالماء يرفع الرطوبة المحيطة بها بشكل فعّال'),
              _tipCard('🪨', 'صينية الحصى',
                'ضع النباتات فوق صينية مليئة بالحصى والماء لرفع الرطوبة'),
              _tipCard('🤝', 'تجميع النباتات',
                'تجميع النباتات معاً يساعدها على رفع الرطوبة بشكل طبيعي'),
            ]),
          )),
        ])),
      ),
    );
  }

  Widget _sensorCard(String emoji, String label, String value,
      Color color, double val, {String subtitle = ''}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25))),
      child: Column(children: [
        Text(emoji, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        Text(value, style: GoogleFonts.cairo(
          fontWeight: FontWeight.w800, fontSize: 13, color: color)),
        Text(label, style: GoogleFonts.cairo(
          fontSize: 9, color: AppColors.textLight), textAlign: TextAlign.center),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: val.clamp(0.0, 1.0),
          backgroundColor: color.withValues(alpha: 0.2),
          valueColor: AlwaysStoppedAnimation(color),
          minHeight: 4, borderRadius: BorderRadius.circular(4)),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(subtitle, style: GoogleFonts.cairo(
            fontSize: 8, color: color, fontWeight: FontWeight.w600)),
        ],
      ]),
    );
  }

  Widget _controlCard({
    required String icon, required String label, required String value,
    required Color color, required double min, required double max,
    required double sliderValue, required String minLabel, required String maxLabel,
    required ValueChanged<double> onChanged, required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(children: [
        Row(children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textDark))),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text(value, style: GoogleFonts.cairo(
                  color: color, fontSize: 13, fontWeight: FontWeight.w800)),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, size: 10, color: color),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 5,
            thumbColor: color,
            activeTrackColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.2),
            overlayColor: color.withValues(alpha: 0.1)),
          child: Slider(value: sliderValue, min: min, max: max, onChanged: onChanged),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(minLabel, style: GoogleFonts.cairo(fontSize: 10, color: AppColors.textLight)),
            Text(maxLabel, style: GoogleFonts.cairo(fontSize: 10, color: AppColors.textLight)),
          ]),
        ),
      ]),
    );
  }

  Widget _plantRow(PlantModel p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 6, offset: const Offset(0, 2))]),
      child: Row(children: [
        ClipRRect(borderRadius: BorderRadius.circular(8),
          child: Image.network(p.imageUrl, width: 40, height: 40, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(width: 40, height: 40,
              color: AppColors.accentLight,
              child: const Icon(Icons.eco, color: AppColors.primary, size: 20)))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.nameAr, style: GoogleFonts.cairo(fontWeight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: 0.55,
            backgroundColor: const Color(0xFF1565C0).withValues(alpha: 0.15),
            valueColor: const AlwaysStoppedAnimation(Color(0xFF1565C0)),
            minHeight: 5, borderRadius: BorderRadius.circular(4)),
        ])),
        const SizedBox(width: 10),
        Text(p.humidity, style: GoogleFonts.cairo(
          fontSize: 11, color: AppColors.textMedium, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _tipCard(String icon, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF0F0F0))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(icon, style: const TextStyle(fontSize: 22)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark)),
          const SizedBox(height: 3),
          Text(desc, style: GoogleFonts.cairo(
            fontSize: 12, color: AppColors.textMedium, height: 1.5)),
        ])),
      ]),
    );
  }

  Widget _sectionTitle(String t) => Text(t, style: GoogleFonts.cairo(
    fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark));
}

class _HumidityGaugePainter extends CustomPainter {
  final double value, pulse;
  final Color color;
  _HumidityGaugePainter({required this.value, required this.color, required this.pulse});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke..strokeWidth = 10..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
      -math.pi * 0.75, math.pi * 1.5, false, bgPaint);
    final valPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke..strokeWidth = 10..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius - 10),
      -math.pi * 0.75, math.pi * 1.5 * value, false, valPaint);
  }

  @override
  bool shouldRepaint(_HumidityGaugePainter o) => o.value != value || o.pulse != pulse;
}
