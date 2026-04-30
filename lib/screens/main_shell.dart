import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'home_screen.dart';
import 'encyclopedia_screen.dart';
import 'my_garden_screen.dart';
import 'chat_screen.dart';
// ai assistant linked from home
import 'settings_screen.dart';
import 'search_screen.dart';
import 'ai_assistant_screen.dart';
import 'profile_screen.dart';
import 'notifications_screen.dart';
import 'ai_assistant_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _screens = const [
    HomeScreen(),
    EncyclopediaScreen(),
    MyGardenScreen(),
    ChatScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection: TextDirection.rtl,
      child: Scaffold(
        body: _screens[_index],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20, offset: const Offset(0, -4))],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(0, Icons.home_rounded, 'الرئيسية'),
                  _navItem(1, Icons.auto_stories_rounded, 'موسوعة'),
                  _navItem(2, Icons.yard_rounded, 'حديقتي'),
                  _navItem(3, Icons.chat_bubble_rounded, 'خبير'),
                  _navItem(4, Icons.settings_rounded, 'الإعدادات'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int i, IconData icon, String label) {
    final active = _index == i;
    return GestureDetector(
      onTap: () => setState(() => _index = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: active ? AppColors.primary : AppColors.textLight,
            size: active ? 26 : 24),
          const SizedBox(height: 3),
          Text(label, style: GoogleFonts.cairo(
            fontSize: 10,
            color: active ? AppColors.primary : AppColors.textLight,
            fontWeight: active ? FontWeight.w700 : FontWeight.w400,
          )),
        ]),
      ),
    );
  }
}
