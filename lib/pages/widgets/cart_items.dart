import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/models/product.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key, required this.cartItem});
  final Product cartItem;
  

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.all(12),
        child: Icon(Icons.delete_outline, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        final complete = Completer<bool>();
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: Duration(seconds: 3),
            content: Text("Removed from cart"),
            action: SnackBarAction(
              label: "Keep",
              onPressed: () {
                complete.complete(false);
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );

        Timer(Duration(seconds: 3), () {
          if (!complete.isCompleted) {
            complete.complete(true);
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          }
        });

        return await complete.future;
      },
      child: SizedBox(
        height: 126,
        child: Card(
          clipBehavior: Clip.antiAlias,
          elevation: .1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            side: BorderSide(width: .2, color: Colors.grey.shade400),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Image of the product
                Container(
                  width: 90,
                  height: double.infinity,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(cartItem.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // other information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cartItem.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      SizedBox(height: 2),
                      Text(
                        cartItem.description,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "\$${cartItem.price}",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          SizedBox(
                            height: 30,
                            child: ToggleButtons(
                              onPressed: (index) {
                                if (index == 0) {
                                  // remove item from cart
                                }

                                if (index == 2) {
                                  // add item to cart
                                }
                              },
                              borderRadius: BorderRadius.circular(8),
                              selectedBorderColor: Theme.of(
                                context,
                              ).colorScheme.primary,
                              constraints: BoxConstraints(
                                minHeight: 30,
                                minWidth: 30,
                              ),
                              isSelected: [true, false, true],
                              children: [
                                Icon(Icons.remove, size: 20),
                                Text("1"),
                                Icon(Icons.add, size: 20),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
