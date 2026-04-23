import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? buttonLabel;
  final VoidCallback? onButton;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.buttonLabel,
    this.onButton,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.accentLight,
              shape: BoxShape.circle),
            child: Icon(icon, size: 56, color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          Text(title, style: GoogleFonts.cairo(
            fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark),
            textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(subtitle, style: GoogleFonts.cairo(
            fontSize: 14, color: AppColors.textLight, height: 1.6),
            textAlign: TextAlign.center),
          if (buttonLabel != null) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onButton,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: Text(buttonLabel!, style: GoogleFonts.cairo(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
            ),
          ],
        ]),
      ),
    );
  }
}
