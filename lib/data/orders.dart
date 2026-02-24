import 'package:flutter_gricplant_project_ui/data/order_status.dart';
import 'package:flutter_gricplant_project_ui/data/products.dart';
import 'package:flutter_gricplant_project_ui/models/order.dart';

List<Order> orders = [
  Order(
    id: "402aje5",
    products: products.reversed.take(3).toList(),
    orderingDate: DateTime.utc(2022, 1, 1),
    deliveryDate: DateTime.utc(2022, 1, 1),
    status: OrderStatus.delivered,
  ), // Order
  Order(
    id: "202204jm",
    products: products.take(1).toList(),
    orderingDate: DateTime.utc(2022, 1, 1),
    deliveryDate: DateTime.utc(2022, 2, 1),
    status: OrderStatus.processing,
  ), // Order
  Order(
    id: "2022w4fm",
    products: products.reversed.skip(3).toList(),
    orderingDate: DateTime.utc(2022, 2, 5),
    deliveryDate: DateTime.utc(2022, 3, 1),
    status: OrderStatus.processing,
  ), // Order
  Order(
    id: "203104jx",
    products: products.reversed.skip(3).toList(),
    orderingDate: DateTime.utc(2022, 1, 1),
    deliveryDate: DateTime.utc(2022, 2, 5),
    status: OrderStatus.processing,
  ),
  Order(
    id: "2022w4fm",
    products: products.reversed.skip(3).toList(),
    orderingDate: DateTime.utc(2022, 2, 5),
    deliveryDate: DateTime.utc(2022, 3, 1),
    status: OrderStatus.processing,
  ),
  Order(
    id: "2022w4fm",
    products: products.reversed.skip(3).toList(),
    orderingDate: DateTime.utc(2022, 2, 5),
    deliveryDate: DateTime.utc(2022, 3, 1),
    status: OrderStatus.processing,
  ),
  Order(
    id: "2022x5gn",
    products: products.take(2).toList(),
    orderingDate: DateTime.utc(2022, 3, 10),
    deliveryDate: DateTime.utc(2022, 3, 15),
    status: OrderStatus.picking,
  ),
  Order(
    id: "2022y6hp",
    products: products.reversed.take(1).toList(),
    orderingDate: DateTime.utc(2022, 4, 12),
    deliveryDate: DateTime.utc(2022, 4, 20),
    status: OrderStatus.shipped,
  ),
  Order(
    id: "2022z7iq",
    products: products.skip(1).take(3).toList(),
    orderingDate: DateTime.utc(2022, 5, 5),
    deliveryDate: DateTime.utc(2022, 5, 5),
    status: OrderStatus.delivered,
  ),
  Order(
    id: "2022a8jr",
    products: products.reversed.skip(2).toList(),
    orderingDate: DateTime.utc(2022, 6, 18),
    deliveryDate: DateTime.utc(2022, 6, 25),
    status: OrderStatus.processing,
  ),
  Order(
    id: "2022b9ks",
    products: products.take(4).toList(),
    orderingDate: DateTime.utc(2022, 7, 22),
    deliveryDate: DateTime.utc(2022, 7, 30),
    status: OrderStatus.picking,
  ),
  Order(
    id: "2022c0lt",
    products: products.reversed.take(2).toList(),
    orderingDate: DateTime.utc(2022, 8, 1),
    deliveryDate: DateTime.utc(2022, 8, 5),
    status: OrderStatus.shipped,
  ),
  Order(
    id: "2022d1mu",
    products: products.skip(4).toList(),
    orderingDate: DateTime.utc(2022, 9, 14),
    deliveryDate: DateTime.utc(2022, 9, 14),
    status: OrderStatus.delivered,
  ),
  Order(
    id: "2022e2nv",
    products: products.take(3).toList(),
    orderingDate: DateTime.utc(2022, 10, 10),
    deliveryDate: DateTime.utc(2022, 10, 18),
    status: OrderStatus.processing,
  ),
  Order(
    id: "2022f3ow",
    products: products.reversed.skip(1).take(2).toList(),
    orderingDate: DateTime.utc(2022, 11, 25),
    deliveryDate: DateTime.utc(2022, 12, 1),
    status: OrderStatus.picking,
  ),
];
