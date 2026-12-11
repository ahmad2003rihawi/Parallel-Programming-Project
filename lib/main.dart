import 'package:booking_system_ui/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'core/di/injection.dart'; // تأكد من مسار ملف تهيئة injectable
import 'core/routing/app_router.dart';
import 'core/styles/app_theme.dart';
import 'features/home/presentation/bloc/home_cubit.dart';
import 'features/my_bookings/presentation/bloc/bookings_cubit.dart';
import 'features/my_favorites/presentation/bloc/favorites_cubit.dart';
// import 'generated/local_keys.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await configureDependencies(); // تسجيل الاعتماديات في GetIt عبر injectable

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = GetIt.I.isRegistered<AppRouter>()
        ? GetIt.I<AppRouter>()
        : AppRouter();

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
        BlocProvider<HomeCubit>(create: (_) => getIt<HomeCubit>()),
        BlocProvider<BookingsCubit>(create: (_) => getIt<BookingsCubit>()),
        BlocProvider<FavoritesCubit>(create: (_) => getIt<FavoritesCubit>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,

        // onGenerateTitle: (context) => LocaleKeys.app_title.tr(),
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,

        theme: AppTheme.lightTheme,
        // darkTheme: AppTheme.darkTheme,
        routerConfig: appRouter.config(),
      ),
    );
  }
}
