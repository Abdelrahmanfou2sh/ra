import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:s/features/challenges/screens/challenges_page.dart';
import 'package:s/features/home/cubit/water_cubit.dart';
import 'package:s/features/home/screens/home_page.dart';
import 'package:s/features/profile/screens/profile_page.dart';
import 'package:s/features/workouts/screens/workout_page.dart';

class AppRouter {
  final GoRouter router = GoRouter(
    initialLocation: '/', // أول Route يفتح
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => BlocProvider(
          create: (context) => WaterCubit(),
          child: const HomePage(),
        ),
      ),
      GoRoute(
        path: '/challenges',
        builder: (context, state) => const ChallengesPage(),
      ),
      GoRoute(
        path: '/workouts',
        builder: (context, state) => const WorkoutsPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
    ],
  );
}
