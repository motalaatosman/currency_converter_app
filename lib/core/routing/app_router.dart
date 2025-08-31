import 'package:currency_converter_app/core/routing/route_name.dart';
import 'package:currency_converter_app/features/currency/presentation/pages/historical_page.dart';
import 'package:currency_converter_app/features/currency/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        name: RouteName.home,
        builder: (context, state) {
          return const HomePage();
        },
        routes: [
          GoRoute(
            path: '/historical',
            name: RouteName.historical,
            builder: (context, state) {
              final extra = state.extra as Map<String, String>?;
              final fromCurrency = extra?['from'] ?? "USD";
              final toCurrency = extra?['to'] ?? "EUR";
              return HistoricalPage(
                fromCurrency: fromCurrency,
                toCurrency: toCurrency,
              );
            },
          ),
        ],
      ),
    ],
  );
}
