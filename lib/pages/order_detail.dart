import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/data/order_status.dart';
import 'package:flutter_gricplant_project_ui/extension/date.dart';
import 'package:flutter_gricplant_project_ui/models/order.dart';
import 'package:flutter_gricplant_project_ui/pages/widgets/order_item.dart';

class OrderDetail extends StatelessWidget {
  const OrderDetail({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    const steps = OrderStatus.values;
    final activeStep = steps.indexOf(order.status);

    return Scaffold(
      appBar: AppBar(title: Text('Order Details')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          EasyStepper(
            stepRadius: 8,
            activeStepTextColor: Theme.of(context).colorScheme.primary,
            activeStep: activeStep == steps.length - 1
                ? activeStep + 1
                : activeStep,
            lineStyle: LineStyle(
              defaultLineColor: Colors.green.shade300,
              lineLength: MediaQuery.of(context).size.width * .7 / steps.length,
            ),
            steps: List.generate(steps.length, (index) {
              return EasyStep(
                icon: Icon(Icons.local_shipping),
                title: steps[index].name,
                topTitle: true,
                finishIcon: Icon(Icons.done),
              );
            }),
          ),

          SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            elevation: .1,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Id
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order : ${order.id}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Chip(
                        shape: StadiumBorder(),
                        side: BorderSide.none,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(.4),
                        labelPadding: EdgeInsets.zero,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 0,
                        ),
                        avatar: Icon(Icons.fire_truck),
                        label: Text("${steps[activeStep].name}"),
                      ),
                    ],
                  ),

                  // Order status as chip
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Delivery Estimate : "),
                      Text(
                        order.deliveryDate.deliveryDate,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  //
                  SizedBox(height: 16),
                  Text(
                    "Jessi Williams",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  //
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.home, size: 16),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "No. 56, Street 123, Sangkat Boeung Keng Kang 1 Khan Chamkarmon,  Phnom Penh Cambodia",
                        ),
                      ),
                    ],
                  ),

                  //
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.call, size: 16),
                      SizedBox(width: 8),
                      Expanded(child: Text("098 987 2638")),
                    ],
                  ),

                  //
                  SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Payment Method"),
                      Text(
                        "Credit Card **23345",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 16),
          OrderItem(order: order, visibleProduct: 1,),
        ],
      ),
    );
  }
}
