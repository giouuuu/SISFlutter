import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_kit/core/bloc/UI/ui_state_cubit.dart';
import 'package:flutter_kit/core/pages/layout.dart';
import 'package:flutter_kit/features/auth/presentation/auth/auth_cubit.dart';
import 'package:flutter_kit/features/auth/presentation/page/dashboard_page.dart';
import 'package:flutter_kit/features/auth/presentation/page/employees_page.dart';
import 'package:flutter_kit/features/auth/presentation/page/finance_page.dart';
import 'package:flutter_kit/features/auth/presentation/page/login_page.dart';
import 'package:go_router/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => UiStateCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Themed App',
      theme: FlexThemeData.light(
        fontFamily: "Roboto",
        scheme: FlexScheme.dellGenoa,
        // textTheme: TextTheme(
        //   displayLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        // ),
        subThemesData: const FlexSubThemesData(
          interactionEffects: true,
          tintedDisabledControls: true,
          useM2StyleDividerInM3: true,
          inputDecoratorIsFilled: true,
          inputDecoratorBorderType: FlexInputBorderType.outline,
          alignedDropdown: true,
          navigationRailUseIndicator: true,
          navigationRailLabelType: NavigationRailLabelType.all,
        ),
        visualDensity: FlexColorScheme.comfortablePlatformDensity,
        cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
      ).copyWith(
        scaffoldBackgroundColor:
            FlexThemeData.light(
              scheme: FlexScheme.dellGenoa,
            ).colorScheme.onInverseSurface,
      ),
      darkTheme: FlexThemeData.dark(
        fontFamily: "Roboto",
        scheme: FlexScheme.dellGenoa,
        subThemesData: const FlexSubThemesData(
          interactionEffects: true,
          tintedDisabledControls: true,
          blendOnColors: true,
          useM2StyleDividerInM3: true,
          inputDecoratorIsFilled: true,
          inputDecoratorBorderType: FlexInputBorderType.outline,
          alignedDropdown: true,
          navigationRailUseIndicator: true,
          navigationRailLabelType: NavigationRailLabelType.all,
        ),
        visualDensity: FlexColorScheme.comfortablePlatformDensity,
        cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
      ).copyWith(
        scaffoldBackgroundColor:
            FlexThemeData.dark(
              scheme: FlexScheme.dellGenoa,
            ).colorScheme.onInverseSurface,
      ),

      themeMode: ThemeMode.system, // Uses system theme (light/dark)
      routerConfig: _route,
    );
  }
}

final GoRouter _route = GoRouter(
  initialLocation: "/login",
  routes: <RouteBase>[
    GoRoute(path: "/login", builder: (context, state) => LoginPage()),

    ShellRoute(
      builder: (context, state, child) {
        return LayoutPage(child: child);
      },
      routes: [
        GoRoute(
          path: "/",
          name: "home",
          builder: (context, state) => DashboardPage(),
        ),
        GoRoute(
          path: "/finance",
          name: "finance",
          builder: (context, state) => FinancePage(),
        ),
        GoRoute(
          path: "/employees",
          name: "employees",
          builder: (context, state) => EmployeesPage(),
        ),
        GoRoute(
          path: "/:notFound",
          builder: (context, state) => DashboardPage(),
        ),
      ],
    ),
  ],
  errorBuilder:
      (context, state) => DashboardPage(), // Redirects unknown routes to home
);
