
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../auth/guest_mode_guard.dart';
import '../di/app_dependencies.dart';
import '../shared/app_navigator_key.dart';
import '../storage/app_storage_service.dart';
import 'app_routes.dart';
import 'navigation_observer.dart';
import '../../features/image_gen/presentation/pages/image_generate_page.dart';
import '../../features/image_gen/presentation/pages/image_history_page.dart';
import '../../features/image_gen/presentation/pages/image_job_detail_page.dart';
import '../../features/image_gen/presentation/pages/image_result_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: appNavigatorKey,
    initialLocation: AppRoutes.imageGen,
    observers: [
      AppRouteObserver(getIt<NavigationStateNotifier>()),
    ],
    redirect: (context, state) async {
      final storageService = getIt<AppStorageService>();
      final guestModeGuard = getIt<GuestModeGuard>();
      final loc = state.matchedLocation;
      
      // On web, skip splash/onboarding and go straight to home
      if (kIsWeb) {
        if (loc == AppRoutes.splash || loc.startsWith('/onboarding')) {
          return AppRoutes.home;
        }
        return null;
      }
      
      // Always allow splash screen to show (it handles navigation internally)
      // If user tries to access splash, let it show
      if (loc == AppRoutes.splash) {
        return null; // Allow splash to show
      }
      
      // Check if user is authenticated
      final isUserLoggedIn = await guestModeGuard.isUserLoggedIn();
      
      // If user is authenticated and tries to access login/signup, redirect to home
      if (isUserLoggedIn) {
        if (loc == AppRoutes.login || loc == AppRoutes.signup) {
          return AppRoutes.home;
        }
        // If authenticated, prevent access to onboarding pages
        if (loc.startsWith('/onboarding')) {
          return AppRoutes.home;
        }
        return null;
      }
      
      // User is not authenticated - check onboarding status
      final isOnboardingSkipped = await storageService.isOnboardingSkipped();
      
      // If onboarding was skipped but user is not logged in, prevent access to onboarding pages
      // Allow auth pages (login, signup, etc.) to be accessible
      if (isOnboardingSkipped) {
        if (loc.startsWith('/onboarding')) {
          // If user tries to access onboarding but it's skipped and they're not logged in, go to login
          return AppRoutes.login;
        }
        return null;
      }
      
      return null;
    },
      routes: [
        GoRoute(
          path: AppRoutes.imageGen,
          builder: (context, state) {
            final extra = state.extra;
            if (extra is Map<String, dynamic>) {
              return ImageGeneratePage(
                initialPrompt: extra['prompt'] as String?,
                initialSize: extra['size'] as String?,
                initialQuality: extra['quality'] as String?,
              );
            }
            return const ImageGeneratePage();
          },
        ),
        GoRoute(
          path: AppRoutes.imageGenHistory,
          builder: (context, state) => const ImageHistoryPage(),
        ),
        GoRoute(
          path: AppRoutes.imageGenDetailPath,
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return ImageJobDetailPage(jobId: id);
          },
        ),
        GoRoute(
          path: AppRoutes.imageGenResultPath,
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return ImageResultPage(jobId: id);
          },
        ),
      ]
  );
}

