import 'package:flutter_gricplant_project_ui/data/order_status.dart';
import 'package:flutter_gricplant_project_ui/models/product.dart';

class Order {
  final String id;
  final List<Product> products;
  final DateTime orderingDate;
  final DateTime deliveryDate;
  final OrderStatus status;

  // Standard Constructor
  Order({
    required this.id,
    required this.products,
    required this.orderingDate,
    required this.deliveryDate,
    required this.status,
  });
}
