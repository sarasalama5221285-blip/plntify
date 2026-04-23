import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../models/data.dart';

class PlantCard extends StatelessWidget {
  final PlantModel plant;
  final VoidCallback? onTap;
  final bool showFavorite;

  const PlantCard({
    super.key,
    required this.plant,
    this.onTap,
    this.showFavorite = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Stack(fit: StackFit.expand, children: [
                Image.network(
                  plant.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.accentLight,
                    child: const Icon(Icons.eco, color: AppColors.primary, size: 40),
                  ),
                ),
                if (showFavorite)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: plant.isFavorite ? Colors.red : AppColors.textLight,
                        size: 16,
                      ),
                    ),
                  ),
                Positioned(
                  top: 8, right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(plant.difficultyAr, style: GoogleFonts.cairo(
                      color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
                  ),
                ),
              ]),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(plant.nameAr,
                      style: GoogleFonts.cairo(
                        fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(plant.scientificName,
                      style: GoogleFonts.cairo(
                        fontSize: 9, color: AppColors.textLight, fontStyle: FontStyle.italic),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  ]),
                  Row(children: [
                    const Icon(Icons.water_drop_outlined, size: 12, color: Color(0xFF1565C0)),
                    const SizedBox(width: 3),
                    Expanded(child: Text(plant.water,
                      style: GoogleFonts.cairo(fontSize: 9, color: AppColors.textLight),
                      maxLines: 1, overflow: TextOverflow.ellipsis)),
                  ]),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
