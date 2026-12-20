import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:hawalayk/core/di/injection_container.dart';
import 'package:hawalayk/core/style/app_theme.dart';
import 'package:hawalayk/core/util/app_router.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_cubit.dart';
import 'package:hawalayk/features/favorites/presentation/manager/favorites_cubit.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';
import 'package:hawalayk/features/places/presentation/manager/places_cubit.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';

class HawalaykApp extends StatelessWidget {
  const HawalaykApp({super.key});

  @override
  Widget build(BuildContext context) {
    // الـ Cubits العامة (مشتركة بين كذا شاشة). الـ GetIt بيحتفظ بنسخة وحدة منها.
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthCubit>()),
        BlocProvider.value(value: sl<PlacesCubit>()),
        BlocProvider.value(value: sl<FiltersCubit>()),
        BlocProvider.value(value: sl<SearchCubit>()),
        BlocProvider.value(value: sl<MapCubit>()),
        BlocProvider.value(value: sl<LocationCubit>()),
        BlocProvider.value(value: sl<RouteCubit>()),
        BlocProvider.value(value: sl<FavoritesCubit>()),
        BlocProvider.value(value: sl<ProfileCubit>()),
      ],
      child: MaterialApp.router(
        title: 'hawalayk',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: AppRouter.router,
        // واجهة عربية RTL
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}
