import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/data/products.dart';
import 'package:flutter_gricplant_project_ui/pages/widgets/cart_items.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final cartItems = products.take(4).toList();
  late final totalPrice = cartItems
      .map((e) => e.price)
      .reduce((sum, value) => sum + value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // List of cart items spread in the view
          ...List.generate(cartItems.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CartItems(cartItem: cartItems[index]),
            );
          }),

          SizedBox(height: 16),

          // Total item in cart as well as total price of the cart
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total: \$ ( ${cartItems.length} items )"),
              Text(
                "\$ ( ${totalPrice.toStringAsFixed(2)} )",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),

          // Button to checkout the cart
          SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {},
            label: Text("Process To Checkout"),
            icon: Icon(Icons.arrow_right),
          ),
        ],
      ),
    );
  }
}
