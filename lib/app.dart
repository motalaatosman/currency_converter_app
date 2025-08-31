import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/routing/app_router.dart';
import 'core/setup/blocs_setup.dart';
import 'core/theme/app_theme_manager.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: blocs,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Currency Converter',
        theme: AppTheme().light,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
