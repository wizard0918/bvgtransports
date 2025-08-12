import 'package:bvg_transport/models/routing_model.dart';
import 'package:bvg_transport/routing/routes.dart';
import 'package:bvg_transport/ui/departure_list_screen.dart';
import 'package:bvg_transport/ui/home_screen.dart';
import 'package:bvg_transport/ui/search_station_screen.dart';
import 'package:flutter/material.dart';

class PageRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.homeRoute:
        return _getPageRoute(const HomeScreen(), settings);
      case Routes.searchStationRoute:
        return _getMaterialPageRoute(const SearchStationScreen(), settings);
      case Routes.departureListRoute:
        return _getMaterialPageRoute(
          DepartureListScreen(args: settings.arguments as DepartureScreenArgs),
          settings,
        );
      default:
        return MaterialPageRoute(
          builder: (BuildContext context) => Scaffold(
            body: Center(
              child: Text('The Page ${settings.name} does not exists.'),
            ),
          ),
        );
    }
  }

  static PageRoute _getPageRoute(Widget child, RouteSettings settings) {
    return _FadeRoute(
      child: child,
      routeName: settings.name!,
      arguments: settings.arguments,
    );
  }
}

PageRoute _getMaterialPageRoute(Widget child, RouteSettings settings) {
  return MaterialPageRoute(
    builder: (BuildContext context) => child,
    settings: settings,
  );
}

class _FadeRoute extends PageRouteBuilder {
  final Widget? child;
  final String? routeName;
  final Object? arguments;

  _FadeRoute({this.child, this.routeName, this.arguments})
    : super(
        settings: RouteSettings(name: routeName, arguments: arguments),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => child!,
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => FadeTransition(opacity: animation, child: child),
      );
}
