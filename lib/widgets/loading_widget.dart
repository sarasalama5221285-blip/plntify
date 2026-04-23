import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class PlantifyLoader extends StatelessWidget {
  final String? message;
  const PlantifyLoader({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        SizedBox(
          width: 60, height: 60,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            backgroundColor: AppColors.accentLight,
          ),
        ),
        if (message != null) ...[
          const SizedBox(height: 16),
          Text(message!, style: GoogleFonts.cairo(
            color: AppColors.textMedium, fontSize: 14)),
        ],
      ]),
    );
  }
}

class PlantifyShimmer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const PlantifyShimmer({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  @override
  State<PlantifyShimmer> createState() => _PlantifyShimmerState();
}

class _PlantifyShimmerState extends State<PlantifyShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.3, end: 0.7).animate(_ctrl);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Color.lerp(const Color(0xFFE0E0E0), const Color(0xFFF5F5F5), _anim.value),
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
    );
  }
}
