import 'package:flutter/material.dart';
import 'core/alhayani_router_manager.dart';
import 'core/alhayani_route_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ALHAYANI Route Demo",
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      navigatorKey: AlhayaniRouterManager.navigatorKey,
      initialRoute: AlhayaniRouteManager.home,
      onGenerateRoute: AlhayaniRouteManager.generateRoute,
    );
  }
}
