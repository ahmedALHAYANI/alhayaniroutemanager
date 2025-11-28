import 'package:flutter/material.dart';
import '../core/alhayani_router_manager.dart';

class ScreenA extends StatelessWidget {
  const ScreenA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen A")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("هذه الشاشة A"),
            ElevatedButton(
              onPressed: () => AlhayaniRouterManager.back("رجعنا من A"),
              child: const Text("رجوع مع نتيجة"),
            ),
          ],
        ),
      ),
    );
  }
}
