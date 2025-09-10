import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:s/features/challenges/screens/challenges_page.dart';
import 'package:s/features/home/cubit/water_cubit.dart';
import 'package:s/features/home/screens/home_page.dart';

class AppRouter {
  final GoRoute router = GoRoute(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => BlocProvider(
          create: (context) {
            return WaterCubit();
          },
          child: const HomePage(),
        ),
      ),
      GoRoute(
        path: '/challenges',
        builder: (context, state) => const ChallengesPage(),
      ),
    ],
    path: '',
  );
}
