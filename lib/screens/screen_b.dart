import 'package:flutter/material.dart';
import '../core/alhayani_router_manager.dart';

class ScreenB extends StatelessWidget {
  final String message;
  const ScreenB({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Screen B")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("الرسالة المستلمة: $message"),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => AlhayaniRouterManager.back("رد من B"),
              child: const Text("رجوع مع رد"),
            ),
          ],
        ),
      ),
    );
  }
}
