import 'package:flutter/material.dart';
import '../core/alhayani_router_manager.dart';

class ScreenC extends StatelessWidget {
  final Map<String, dynamic> data;
  const ScreenC({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen C")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("البيانات: ${data.toString()}"),
            ElevatedButton(
              onPressed: () =>
                  AlhayaniRouterManager.goAndRemoveUntil(const SizedBox()),
              child: const Text("العودة للرئيسية"),
            ),
          ],
        ),
      ),
    );
  }
}
