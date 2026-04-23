import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  int _experience = -1;
  final Set<int> _selectedInterests = {};
  final Set<int> _selectedTypes = {};

  final List<Map<String, dynamic>> _experiences = [
    {'ar': 'مبتدئ', 'sub': 'لديّ القليل من الخبرة أو لا شيء', 'icon': Icons.sentiment_satisfied_outlined},
    {'ar': 'متوسط', 'sub': 'أعرف كيف أحافظ على حياتها', 'icon': Icons.sentiment_neutral_outlined},
    {'ar': 'متقدم', 'sub': 'يمكنني التعامل مع أي نبات', 'icon': Icons.sentiment_very_satisfied_outlined},
  ];

  final List<Map<String, String>> _interestItems = [
    {'ar': 'نباتات خارجية', 'icon': '🌳'},
    {'ar': 'نباتات داخلية', 'icon': '🪴'},
    {'ar': 'عطري', 'icon': '🌿'},
    {'ar': 'أعشاب ونباتات عطرية', 'icon': '🌱'},
    {'ar': 'صبار وعصاريات', 'icon': '🌵'},
    {'ar': 'الفاكهة والخضروات', 'icon': '🍓'},
    {'ar': 'نباتات مزهرة', 'icon': '🌸'},
  ];

  final List<Map<String, String>> _typeItems = [
    {'ar': 'صبار', 'icon': '🌵'},
    {'ar': 'نباتات داخلية', 'icon': '🪴'},
    {'ar': 'أشجار', 'icon': '🌳'},
    {'ar': 'نباتات عطرية', 'icon': '🌿'},
    {'ar': 'خضروات', 'icon': '🥬'},
    {'ar': 'زهور', 'icon': '🌸'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Column(children: [
            // Progress bar
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('${_step + 1}/3', style: GoogleFonts.cairo(
                    color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14)),
                  if (_step > 0)
                    TextButton(
                      onPressed: () => setState(() => _step--),
                      child: Text('السابق', style: GoogleFonts.cairo(color: AppColors.primary)),
                    ),
                ]),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: (_step + 1) / 3,
                  backgroundColor: AppColors.accentLight,
                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  minHeight: 5,
                  borderRadius: BorderRadius.circular(10),
                ),
              ]),
            ),
            Expanded(child: _buildStep()),
            // Bottom button
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_step < 2) {
                      setState(() => _step++);
                    } else {
                      Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const MainShell()));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    _step < 2 ? 'استمر' : 'ابدأ',
                    style: GoogleFonts.cairo(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildStep() {
    if (_step == 0) return _experienceStep();
    if (_step == 1) return _interestsStep();
    return _typesStep();
  }

  Widget _experienceStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 20),
        Text('ما هي خبرتك في', style: GoogleFonts.cairo(
          fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        Text('رعاية النباتات؟', style: GoogleFonts.cairo(
          fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.primary)),
        const SizedBox(height: 30),
        ...List.generate(_experiences.length, (i) {
          final e = _experiences[i];
          final selected = _experience == i;
          return GestureDetector(
            onTap: () => setState(() => _experience = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected ? AppColors.primary : const Color(0xFFE0E0E0),
                  width: 1.5,
                ),
                boxShadow: selected
                  ? [BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 12, offset: const Offset(0, 4))]
                  : [],
              ),
              child: Row(children: [
                Icon(e['icon'] as IconData,
                  color: selected ? Colors.white : AppColors.primary, size: 28),
                const SizedBox(width: 16),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e['ar'] as String, style: GoogleFonts.cairo(
                    fontWeight: FontWeight.w700, fontSize: 16,
                    color: selected ? Colors.white : AppColors.textDark)),
                  Text(e['sub'] as String, style: GoogleFonts.cairo(
                    fontSize: 12,
                    color: selected ? Colors.white70 : AppColors.textLight)),
                ])),
                if (selected) const Icon(Icons.check_circle, color: Colors.white),
              ]),
            ),
          );
        }),
      ]),
    );
  }

  Widget _interestsStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 20),
        Text('ما هي اهتماماتك؟', style: GoogleFonts.cairo(
          fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 6),
        Text('اختر المجالات التي ترغب في تعلم المزيد عنها.',
          style: GoogleFonts.cairo(color: AppColors.textLight, fontSize: 13)),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10, runSpacing: 10,
          children: List.generate(_interestItems.length, (i) {
            final item = _interestItems[i];
            final sel = _selectedInterests.contains(i);
            return GestureDetector(
              onTap: () => setState(() =>
                sel ? _selectedInterests.remove(i) : _selectedInterests.add(i)),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: sel ? AppColors.primary : const Color(0xFFDDDDDD)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(item['icon']!, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(item['ar']!, style: GoogleFonts.cairo(
                    color: sel ? Colors.white : AppColors.textDark,
                    fontWeight: FontWeight.w600, fontSize: 13)),
                ]),
              ),
            );
          }),
        ),
      ]),
    );
  }

  Widget _typesStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 20),
        Text('ما هي النباتات التي تفضلها؟', style: GoogleFonts.cairo(
          fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 6),
        Text('حدد الفئات التي تهتمك لتخصيص تجربتك',
          style: GoogleFonts.cairo(color: AppColors.textLight, fontSize: 13)),
        const SizedBox(height: 24),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, childAspectRatio: 1.1,
            crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: _typeItems.length,
          itemBuilder: (_, i) {
            final item = _typeItems[i];
            final sel = _selectedTypes.contains(i);
            return GestureDetector(
              onTap: () => setState(() =>
                sel ? _selectedTypes.remove(i) : _selectedTypes.add(i)),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: sel ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: sel ? AppColors.primary : const Color(0xFFDDDDDD)),
                  boxShadow: [BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(item['icon']!, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 6),
                  Text(item['ar']!, textAlign: TextAlign.center,
                    style: GoogleFonts.cairo(
                      color: sel ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.w600, fontSize: 12)),
                ]),
              ),
            );
          },
        ),
      ]),
    );
  }
}
