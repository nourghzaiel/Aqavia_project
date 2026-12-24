import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/di/injection_container.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/features/auth/presentation/view/login_view.dart';
import 'package:hawalayk/features/auth/presentation/view/register_view.dart';
import 'package:hawalayk/features/booking/data/model/booking_draft.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_confirmation_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_cubit.dart';
import 'package:hawalayk/features/booking/presentation/view/booking_confirmation_view.dart';
import 'package:hawalayk/features/booking/presentation/view/booking_view.dart';
import 'package:hawalayk/features/booking/presentation/view/payment_view.dart';
import 'package:hawalayk/features/favorites/presentation/view/favorites_view.dart';
import 'package:hawalayk/features/map/presentation/view/map_view.dart';
import 'package:hawalayk/features/menu/presentation/manager/menu_cubit.dart';
import 'package:hawalayk/features/menu/presentation/view/menu_view.dart';
import 'package:hawalayk/features/place_details/presentation/manager/place_details_cubit.dart';
import 'package:hawalayk/features/place_details/presentation/view/place_details_view.dart';
import 'package:hawalayk/features/profile/presentation/view/edit_profile_view.dart';
import 'package:hawalayk/features/profile/presentation/view/profile_view.dart';
import 'package:hawalayk/features/search/presentation/view/search_view.dart';
import 'package:hawalayk/features/shell/presentation/view/main_shell.dart';
import 'package:hawalayk/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:hawalayk/features/onboarding/presentation/view/onboarding_view.dart';
import 'package:hawalayk/features/splash/presentation/manager/splash_cubit.dart';
import 'package:hawalayk/features/splash/presentation/view/splash_view.dart';
import 'package:hawalayk/features/profile/presentation/view/payments_history_view.dart';
import 'package:hawalayk/features/profile/presentation/view/active_bookings_view.dart';
/// 🧭 كل التنقل بالتطبيق من هون.
///
/// قواعد:
///  - المسارات بـ AppRoutes (ما في نصوص مسارات داخل الشاشات).
///  - الـ Cubit الخاص بشاشة وحدة (PlaceDetails/Menu/Booking/Payment/Confirmation) بيتعمل هون
///    بـ BlocProvider وبيتسكّر لحاله لما تطلع من الشاشة.
///  - بيانات الحجز بتنتقل من BookingView لـ PaymentView بـ state.extra (BookingDraft).
///  - الـ Cubits العامة (Auth, Places, Map, Favorites...) موفّرة بـ app.dart.
///
/// TODO(العضو 5): redirect حسب حالة تسجيل الدخول (AuthCubit).
abstract class AppRouter {
  static final _rootKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<SplashCubit>(),
          child: const SplashView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<OnboardingCubit>(),
          child: const OnboardingView(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterView(),
      ),

      // ---- التابات الرئيسية ----
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.map, builder: (context, state) => const MapView()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.search, builder: (context, state) => const SearchView()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.favorites, builder: (context, state) => const FavoritesView()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => const ProfileView(),
              routes: [
                GoRoute(
                path: 'payments',
                parentNavigatorKey: _rootKey, // فوق الشريط السفلي
                builder: (context, state) => const PaymentsHistoryView(),
                ),
                GoRoute(
                path: 'bookings',
                parentNavigatorKey: _rootKey, // فوق الشريط السفلي
                 builder: (context, state) => const ActiveBookingsView(),
                 ),
                GoRoute(
                  path: 'edit',
                  builder: (context, state) => const EditProfileView(),
                ),
              ],
            ),
          ]),
        ],
      ),

      // ---- تفاصيل المكان + المينيو + الحجز + الدفع ----
      GoRoute(
        path: AppRoutes.placeDetailsPattern,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<PlaceDetailsCubit>(),
          child: PlaceDetailsView(placeId: state.pathParameters['id']!),
        ),
        routes: [
          GoRoute(
            path: 'menu',
            builder: (context, state) => BlocProvider(
              create: (_) => sl<MenuCubit>(),
              child: MenuView(placeId: state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: 'booking',
            builder: (context, state) => BlocProvider(
              create: (_) => sl<BookingCubit>(),
              child: BookingView(placeId: state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: 'payment',
            // الدفع بيحتاج بيانات الحجز (extra). إذا ما وصلت (فتح مباشر/استرجاع)
            // بنرجّع المستخدم لشاشة الحجز.
            redirect: (context, state) => state.extra is BookingDraft
                ? null
                : AppRoutes.placeBooking(state.pathParameters['id']!),
            builder: (context, state) => BlocProvider(
              create: (_) => sl<PaymentCubit>(),
              child: PaymentView(draft: state.extra! as BookingDraft),
            ),
          ),
        ],
      ),

      GoRoute(
        path: AppRoutes.bookingConfirmationPattern,
        builder: (context, state) => BlocProvider(
          create: (_) => sl<BookingConfirmationCubit>(),
          child: BookingConfirmationView(
            bookingId: state.pathParameters['bookingId']!,
          ),
        ),
      ),
    ],
  );
}
