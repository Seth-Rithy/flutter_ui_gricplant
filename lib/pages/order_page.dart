import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/data/order_status.dart';
import 'package:flutter_gricplant_project_ui/data/orders.dart';
import 'package:flutter_gricplant_project_ui/pages/widgets/order_item.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final tabs = OrderStatus.values.map((e) => e.name).toList();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Orders"),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: List.generate(tabs.length, (index) => Tab(text: tabs[index])),
          ),
        ),
        body: TabBarView(
          children: List.generate(tabs.length, (index) {
            final filteredOrders = orders
                .where((order) => order.status == OrderStatus.values[index])
                .toList();
            return ListView.separated(
              padding: EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final order = filteredOrders[index];
                return OrderItem(order: order, visibleProduct: 2,);
              },
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemCount: filteredOrders.length,
            );
          }),
        ),
      ),
    );
  }
}
