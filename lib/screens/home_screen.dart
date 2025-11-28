import 'package:flutter/material.dart';
import '../core/alhayani_router_manager.dart';
import '../core/alhayani_route_manager.dart';
import '../models/product.dart';
import 'screen_a.dart';
import 'input_number_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  List<Product> get sampleProducts => List.generate(
        5,
        (i) => Product(
          id: i + 1,
          name: "منتج رقم ${i + 1}",
          price: (i + 1) * 12.5,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الرئيسية - ALHAYANI")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "المنتجات المتوفرة:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: sampleProducts.length,
                itemBuilder: (ctx, idx) {
                  final p = sampleProducts[idx];
                  return Card(
                    child: ListTile(
                      title: Text(p.name),
                      subtitle: Text("السعر: ${p.price} ريال"),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        AlhayaniRouterManager.goNamed(
                          AlhayaniRouteManager.details,
                          arguments: p,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                AlhayaniRouterManager.go(const ScreenA());
              },
              child: const Text("فتح الشاشة A"),
            ),

            ElevatedButton(
              onPressed: () {
                AlhayaniRouterManager.goNamed(
                  AlhayaniRouteManager.screenB,
                  arguments: "تم الإرسال من Home",
                );
              },
              child: const Text("فتح الشاشة B مع رسالة"),
            ),

            ElevatedButton(
              onPressed: () async {
                final num = await AlhayaniRouterManager.go(
                  const InputNumberScreen(),
                );
                if (num != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("تم استلام: $num")),
                  );
                }
              },
              child: const Text("فتح شاشة الإدخال وإرجاع نتيجة"),
            ),
          ],
        ),
      ),
    );
  }
}
