import 'package:flutter/material.dart';
import 'package:s/features/home/screens/widgets/calories_circle.dart';
import 'package:s/features/home/screens/widgets/daily_tip.dart';
import 'package:s/features/home/screens/widgets/progress_tile.dart';
import 'package:s/features/home/screens/widgets/quick_action_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E2368), Color(0xFF4A418A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        SafeArea(
          bottom: false,
          child: Column(
            children: [
              const _CustomAppBar(),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const CalorieCircle(
                        calories: 1250,
                        progress: 0.65,
                        subtitle: 'تنفس، تحاصر، سورك؟',
                      ),
                      const SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: QuickActionButton(
                              icon: Icons.add,
                              label: "معن",
                              onTap: () {},
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: QuickActionButton(
                              icon: Icons.directions_run,
                              label: "السعر",
                              onTap: () {},
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: QuickActionButton(
                              icon: Icons.history,
                              label: "تحقق",
                              onTap: () {},
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      const ProgressTile(
                        title: "مياه",
                        value: "1.5L / 2L",
                        progress: 0.75,
                        icon: Icons.water_drop_outlined,
                        color: Color(0xFF63D3FF),
                      ),
                      const SizedBox(height: 16),
                      const ProgressTile(
                        title: "مفهوم السعرات",
                        value: "1500 / 2000",
                        progress: 0.75,
                        icon: Icons.local_fire_department_outlined,
                        color: Color(0xFFFFA07A),
                      ),
                      const SizedBox(height: 16),
                      const DailyTipCard(
                        title: 'فنجان عورا؟',
                        text: 'ستفقد الملايين اللامن متى كبح العبد!',
                        icon: Icons.lightbulb_outline_rounded,
                      ),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CustomAppBar extends StatelessWidget {
  const _CustomAppBar();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          const Text(
            'أهلا',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              const Icon(
                Icons.notifications_none_outlined,
                color: Colors.white,
              ),
              const SizedBox(width: 16),
              const Icon(Icons.settings_outlined, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }
}
