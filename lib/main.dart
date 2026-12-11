import 'package:booking_system_ui/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'core/di/injection.dart';
import 'core/localization/language_switcher.dart';
import 'core/routing/app_router.dart';
import 'core/styles/app_theme.dart';
import 'core/styles/theme_cubit.dart';
import 'features/home/presentation/bloc/home_cubit.dart';
import 'features/my_bookings/presentation/bloc/bookings_cubit.dart';
import 'features/my_favorites/presentation/bloc/favorites_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await configureDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        LanguageController.arabicLocale,
        LanguageController.englishLocale,
      ],
      path: 'assets/translations',
      fallbackLocale: LanguageController.arabicLocale,
      startLocale: LanguageController.arabicLocale,
      saveLocale: true,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeKey = context.locale.toString();
    final isArabic = LanguageController.isArabic(context);
    final fontFamily = isArabic ? 'DINNext' : null;
    final appRouter = GetIt.I.isRegistered<AppRouter>()
        ? GetIt.I<AppRouter>()
        : AppRouter();

    return MultiBlocProvider(
      providers: [
<<<<<<< HEAD
        BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
=======
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
>>>>>>> origin/YJ
        BlocProvider<HomeCubit>(create: (_) => getIt<HomeCubit>()),
        BlocProvider<BookingsCubit>(create: (_) => getIt<BookingsCubit>()),
        BlocProvider<FavoritesCubit>(create: (_) => getIt<FavoritesCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            key: ValueKey('app_$localeKey'),
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            themeMode: themeMode,
            theme: AppTheme.lightTheme.copyWith(
              textTheme: AppTheme.lightTheme.textTheme.apply(
                fontFamily: fontFamily,
              ),
            ),
            darkTheme: AppTheme.darkTheme.copyWith(
              textTheme: AppTheme.darkTheme.textTheme.apply(
                fontFamily: fontFamily,
              ),
            ),
            routerConfig: appRouter.config(),
          );
        },
      ),
    );
  }
}