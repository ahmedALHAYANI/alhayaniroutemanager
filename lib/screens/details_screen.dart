import 'package:flutter/material.dart';
import '../models/product.dart';
import '../core/alhayani_router_manager.dart';
import '../core/alhayani_route_manager.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تفاصيل: ${product.name}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("اسم المنتج: ${product.name}", style: const TextStyle(fontSize: 18)),
            Text("الرقم: ${product.id}"),
            Text("السعر: ${product.price} ريال"),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => AlhayaniRouterManager.back(),
              child: const Text("رجوع"),
            ),

            ElevatedButton(
              onPressed: () {
                AlhayaniRouterManager.goNamed(
                  AlhayaniRouteManager.screenB,
                  arguments: "تم الإرسال من Details",
                );
              },
              child: const Text("فتح الشاشة B مع رسالة"),
            ),
          ],
        ),
      ),
    );
  }
}
