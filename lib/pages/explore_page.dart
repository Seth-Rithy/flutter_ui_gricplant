import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/data/products.dart';
import 'package:flutter_gricplant_project_ui/pages/widgets/product_cart.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Filter And Search TextField
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search here...",
                      contentPadding: EdgeInsets.all(12),
                      isDense: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1,
                          color: Colors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(99)),
                      ),
                      prefixIcon: Icon(Icons.search, color: Colors.red),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: IconButton.filled(
                    onPressed: () {},
                    icon: Icon(Icons.filter_list),
                  ),
                ),
              ],
            ),
          ),

          // consultantion  card
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SizedBox(
              height: 170,
              child: Card(
                color: Colors.green.shade50,
                elevation: .1,
                shadowColor: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      // Text here like this
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Free Consultation",
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text("Get free consultation from our experts"),
                            FilledButton(
                              onPressed: () {},
                              child: Text("Call now"),
                            ),
                          ],
                        ),
                      ),
                      // image here
                      Image.asset("assets/contact_us.png", height: 140),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // title featured products
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Featured Products",
                style: Theme.of(context).textTheme.titleMedium,
              ),

              TextButton(onPressed: () {}, child: Text("See all")),
            ],
          ),

          // show featured products
          GridView.builder(
            itemCount: products.length,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.9,
            ),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCart(product: product);
            },
          ),

          //
        ],
      ),
    );
  }
}
