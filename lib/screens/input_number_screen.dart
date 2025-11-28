import 'package:flutter/material.dart';
import '../core/alhayani_router_manager.dart';

class InputNumberScreen extends StatefulWidget {
  const InputNumberScreen({super.key});

  @override
  State<InputNumberScreen> createState() => _InputNumberScreenState();
}

class _InputNumberScreenState extends State<InputNumberScreen> {
  double _value = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أدخل رقمًا")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              value: _value,
              min: 0,
              max: 100,
              divisions: 100,
              label: "${_value.toInt()}",
              onChanged: (v) => setState(() => _value = v),
            ),
            ElevatedButton(
              onPressed: () => AlhayaniRouterManager.back(_value.toInt()),
              child: const Text("إرجاع الرقم"),
            ),
          ],
        ),
      ),
    );
  }
}
