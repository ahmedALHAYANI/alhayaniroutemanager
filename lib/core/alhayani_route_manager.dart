import 'package:flutter/material.dart';
import '../models/product.dart';
import '../screens/home_screen.dart';
import '../screens/details_screen.dart';
import '../screens/screen_a.dart';
import '../screens/screen_b.dart';
import '../screens/screen_c.dart';
import '../screens/input_number_screen.dart';

class AlhayaniRouteManager {
  static const home = "/";
  static const details = "/details";
  static const screenA = "/screenA";
  static const screenB = "/screenB";
  static const screenC = "/screenC";
  static const inputNumber = "/inputNumber";

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case details:
        if (args is Product) {
          return MaterialPageRoute(
            builder: (_) => DetailsScreen(product: args),
          );
        }
        return _error("تفاصيل المنتج تتطلب Product");

      case screenA:
        return MaterialPageRoute(builder: (_) => const ScreenA());

      case screenB:
        if (args is String) {
          return MaterialPageRoute(builder: (_) => ScreenB(message: args));
        }
        return _error("Screen B تحتاج String");

      case screenC:
        if (args is Map<String, dynamic>) {
          return MaterialPageRoute(builder: (_) => ScreenC(data: args));
        }
        return _error("Screen C تحتاج Map");

      case inputNumber:
        return MaterialPageRoute(builder: (_) => const InputNumberScreen());
    }
    return _error("الصفحة غير موجودة");
  }

  static Route<dynamic> _error(String msg) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text("خطأ")),
        body: Center(child: Text(msg)),
      ),
    );
  }
}
