import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'dart:ui';

import 'package:s/core/theme/app_theme.dart';
import 'package:s/features/challenges/screens/challenges_page.dart';
import 'package:s/features/home/screens/home_page.dart'; // تأكد من استدعاء الصفحة المحدثة
import 'package:s/features/profile/screens/profile_page.dart';
import 'package:s/features/workouts/screens/workout_page.dart';

class MishwarApp extends StatefulWidget {
  const MishwarApp({super.key});

  @override
  State<MishwarApp> createState() => _MishwarAppState();
}

class _MishwarAppState extends State<MishwarApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomePage(),
    ChallengesPage(),
    WorkoutsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: Scaffold(
        extendBody: true,
        body: _screens[_currentIndex],
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(25.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(LucideIcons.house, 'الرئيسية', 0),
                _buildNavItem(LucideIcons.target, 'التحديات', 1),
                _buildNavItem(LucideIcons.dumbbell, 'التمارين', 2),
                _buildNavItem(LucideIcons.user, 'البروفايل', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = (currentIndex == index);
    final color = isSelected ? Colors.deepPurpleAccent : Colors.white70;

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
