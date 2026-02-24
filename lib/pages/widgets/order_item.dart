import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/models/order.dart';
import 'package:flutter_gricplant_project_ui/pages/widgets/order_product.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({
    super.key,
    required this.order,
    required this.visibleProduct,
  });

  final Order order;
  final int visibleProduct;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalPrice = order.products.fold(0.0, (sum, e) => sum + e.price);
    final products = order.products.take(visibleProduct).toList();

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      elevation: .1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "Order: ${order.id}",
                  style: theme.textTheme.titleSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text(
                  "(${order.products.length} Item)",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(width: 4),
                Text("\$${totalPrice.toStringAsFixed(2)}"),
              ],
            ),
            SizedBox(height: 20),
            ...List.generate(products.length, (index) {
              return OrderProduct(order: order, product: products[index]);
            }),
          ],
        ),
      ),
    );
  }
}
