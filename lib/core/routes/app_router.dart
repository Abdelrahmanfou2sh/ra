import 'package:go_router/go_router.dart';
import 'package:s/app.dart';
import 'package:s/features/challenges/screens/challenges_page.dart';
import 'package:s/features/home/cubit/water_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:s/features/home/screens/home_page.dart';
import 'package:s/features/profile/screens/profile_page.dart';
import 'package:s/features/workouts/screens/workout_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) => WaterCubit(),
            child: MishwarApp(child: child),
          );
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: HomePage()),
          ),
          GoRoute(
            path: '/challenges',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ChallengesPage()),
          ),
          GoRoute(
            path: '/workouts',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: WorkoutsPage()),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ProfilePage()),
          ),
        ],
      ),
    ],
  );
}
