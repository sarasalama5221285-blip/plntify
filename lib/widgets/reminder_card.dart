import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';

class ReminderCard extends StatefulWidget {
  final ReminderModel reminder;
  const ReminderCard({super.key, required this.reminder});

  @override
  State<ReminderCard> createState() => _ReminderCardState();
}

class _ReminderCardState extends State<ReminderCard> {
  late bool _active;

  @override
  void initState() {
    super.initState();
    _active = widget.reminder.isActive;
  }

  @override
  Widget build(BuildContext context) {
    final Color typeColor = _typeColor(widget.reminder.type);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _active ? typeColor.withValues(alpha: 0.3) : const Color(0xFFEEEEEE)),
        boxShadow: [BoxShadow(
          color: Colors.black.withValues(alpha: 0.05),
          blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(children: [
        // Plant image
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            widget.reminder.imageUrl,
            width: 52, height: 52, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 52, height: 52, color: AppColors.accentLight,
              child: const Icon(Icons.eco, color: AppColors.primary, size: 24)),
          ),
        ),
        const SizedBox(width: 12),
        // Info
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.reminder.plantNameAr, style: GoogleFonts.cairo(
            fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textDark)),
          const SizedBox(height: 3),
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(_typeIcon(widget.reminder.type), color: typeColor, size: 11),
                const SizedBox(width: 4),
                Text(widget.reminder.typeAr, style: GoogleFonts.cairo(
                  color: typeColor, fontSize: 10, fontWeight: FontWeight.w600)),
              ]),
            ),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.access_time, size: 12, color: AppColors.textLight),
            const SizedBox(width: 4),
            Text('${widget.reminder.time}  •  ${widget.reminder.repeat}',
              style: GoogleFonts.cairo(color: AppColors.textLight, fontSize: 11)),
          ]),
        ])),
        // Toggle
        Switch(
          value: _active,
          onChanged: (v) => setState(() => _active = v),
          activeThumbColor: AppColors.primary,
          activeTrackColor: AppColors.accentLight,
        ),
      ]),
    );
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Watering': return const Color(0xFF1565C0);
      case 'Fertilizing': return const Color(0xFF2E7D32);
      case 'Repotting': return const Color(0xFF6A1B9A);
      default: return AppColors.primary;
    }
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'Watering': return Icons.water_drop_outlined;
      case 'Fertilizing': return Icons.science_outlined;
      case 'Repotting': return Icons.yard_outlined;
      default: return Icons.notifications_outlined;
    }
  }
}
