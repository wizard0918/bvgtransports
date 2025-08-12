import 'package:bvg_transport/routing/router.dart';
import 'package:bvg_transport/routing/routes.dart';
import 'package:bvg_transport/theme/theme.dart';
import 'package:flutter/material.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: child!,
          ),
        );
      },
      debugShowCheckedModeBanner: false,
      theme: MyAppTheme.appTheme,
      initialRoute: Routes.homeRoute,
      onGenerateRoute: PageRouter.generateRoute,
    );
  }
}
