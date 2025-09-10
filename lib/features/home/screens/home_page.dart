import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:s/features/home/cubit/water_cubit.dart';
import 'package:s/features/home/cubit/water_state.dart';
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
                      BlocProvider(
                        create: (BuildContext context) {
                          return WaterCubit();
                        },
                        child: BlocBuilder<WaterCubit, WaterState>(
                          builder: (context, state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ProgressTile(
                                  title: "مياه",
                                  value:
                                      "${(state.waterIntake / 1000).toStringAsFixed(1)}L / ${(state.goal / 1000).toStringAsFixed(1)}L",
                                  progress: state.progress.clamp(0.0, 1.0),
                                  icon: Icons.water_drop_outlined,
                                  color: const Color(0xFF63D3FF),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _WaterButton(amount: 250, label: "250ml"),
                                    _WaterButton(amount: 500, label: "500ml"),
                                    _WaterButton(amount: 1000, label: "1L"),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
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

class _WaterButton extends StatelessWidget {
  final int amount;
  final String label;

  const _WaterButton({required this.amount, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        context.read<WaterCubit>().addWater(amount);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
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
