import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/models/order.dart';
import 'package:flutter_gricplant_project_ui/models/product.dart';
import 'package:flutter_gricplant_project_ui/pages/order_detail.dart';

class OrderProduct extends StatelessWidget {
  const OrderProduct({super.key, required this.product, required this.order});

  final Product product;
  final Order order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OrderDetail(order: order)),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 90,
            height: 90,
            margin: EdgeInsets.only(right: 12, bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(product.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: theme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  product.description,
                  style: theme.textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$ ${product.price.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Qty: ${Random().nextInt(4) + 1}"),
                  ],
                ),
                if (order.products.length > 1) SizedBox(height: 12),
                if (order.products.length > 1)
                  TextButton.icon(
                    onPressed: () {
                      showModalBottomSheet(
                        showDragHandle: true,
                        isScrollControlled: true,
                        context: context,
                        builder: (context) {
                          return Container(
                            height: MediaQuery.of(context).size.height * 0.5,
                            child: ListView.builder(
                              padding: EdgeInsets.all(14),
                              itemCount: order.products.length,
                              itemBuilder: (context, index) {
                                final product = order.products[index];
                                return OrderProduct(
                                  product: product,
                                  order: order,
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                    label: Text("View all"),
                    icon: Icon(Icons.arrow_right),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
