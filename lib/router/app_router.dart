import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../features/auth/presentation/auth_provider.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/signup_screen.dart';
import '../features/onboarding/domain/fitness_goal.dart';
import '../features/onboarding/presentation/goal_selection_screen.dart';
import '../features/onboarding/presentation/onboarding_provider.dart';
import '../features/onboarding/presentation/profile_setup_screen.dart';
import '../features/workout/presentation/active_session/active_session_screen.dart';
import '../features/workout/presentation/exercise_library/exercise_library_screen.dart';
import '../features/workout/presentation/history/workout_history_screen.dart';
import '../features/workout/presentation/routines/routine_builder_screen.dart';
import '../features/workout/presentation/routines/routine_list_screen.dart';
import '../features/nutrition/presentation/meal_plan_screen.dart';
import '../features/progress/presentation/progress_screen.dart';
import '../features/subscription/presentation/paywall_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(AppRouterRef ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (context, state) async {
      final user = authState.valueOrNull;
      final isOnAuthRoute = state.matchedLocation.startsWith('/auth') ||
          state.matchedLocation == AppRoutes.splash;

      if (user == null) {
        return isOnAuthRoute ? null : AppRoutes.login;
      }

      if (isOnAuthRoute) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (_, __) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingGoal,
        builder: (_, __) => const GoalSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboardingProfile,
        builder: (_, state) {
          final goal = state.extra as FitnessGoal? ?? FitnessGoal.stayActive;
          return ProfileSetupScreen(goal: goal);
        },
      ),
      ShellRoute(
        builder: (_, __, child) => _AppShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (_, __) => const WorkoutHistoryScreen(),
          ),
          GoRoute(
            path: AppRoutes.workout,
            builder: (_, __) => const WorkoutHistoryScreen(),
          ),
          GoRoute(
            path: AppRoutes.nutrition,
            builder: (_, __) => const MealPlanScreen(),
          ),
          GoRoute(
            path: AppRoutes.progress,
            builder: (_, __) => const ProgressScreen(),
          ),
          GoRoute(
            path: AppRoutes.profile,
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.activeSession,
        builder: (_, __) => const ActiveSessionScreen(),
      ),
      GoRoute(
        path: AppRoutes.exerciseLibrary,
        builder: (_, __) => const ExerciseLibraryScreen(),
      ),
      GoRoute(
        path: AppRoutes.routines,
        builder: (_, __) => const RoutineListScreen(),
      ),
      GoRoute(
        path: AppRoutes.routineBuilder,
        builder: (_, __) => const RoutineBuilderScreen(),
      ),
      GoRoute(
        path: AppRoutes.paywall,
        builder: (_, __) => const PaywallScreen(),
      ),
    ],
  );
}

class _AppShell extends StatelessWidget {
  const _AppShell({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: _BottomNav(),
    );
  }
}

class _BottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final items = const [
      (route: AppRoutes.home, icon: Icons.home_outlined, label: 'Home'),
      (route: AppRoutes.workout, icon: Icons.fitness_center_outlined, label: 'Workout'),
      (route: AppRoutes.nutrition, icon: Icons.restaurant_outlined, label: 'Nutrition'),
      (route: AppRoutes.progress, icon: Icons.bar_chart_outlined, label: 'Progress'),
      (route: AppRoutes.profile, icon: Icons.person_outline, label: 'Profile'),
    ];

    int currentIndex = items.indexWhere((i) => location.startsWith(i.route));
    if (currentIndex < 0) currentIndex = 0;

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (i) => context.go(items[i].route),
      items: items
          .map((i) => BottomNavigationBarItem(
                icon: Icon(i.icon),
                label: i.label,
              ))
          .toList(),
    );
  }
}
