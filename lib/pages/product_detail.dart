import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/data/products.dart';
import 'package:flutter_gricplant_project_ui/models/product.dart';


class ProductDetail extends StatefulWidget {
  const ProductDetail({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  bool isShowMonre = false;

  late TapGestureRecognizer _tapGestureRecognizer;

  @override
  void initState() {
    super.initState();
    _tapGestureRecognizer = TapGestureRecognizer()
      ..onTap = () {
        setState(() {
          isShowMonre = !isShowMonre;
        });
      };
  }

  @override
  dispose() {
    super.dispose();
    _tapGestureRecognizer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.bookmark_outline)),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Container(
            height: 250,
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(widget.product.image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Text(
            " ${widget.product.name} ",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Available in stock",
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "\$ ${widget.product.price.toStringAsFixed(2)}",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextSpan(
                      text: "/${widget.product.unit}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          Row(
            children: [
              Icon(Icons.star, color: Colors.amber, size: 16),
              Text("${widget.product.rating} (192)"),
              Spacer(),
              SizedBox(
                height: 30,
                width: 30,
                child: IconButton.filled(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  icon: Icon(Icons.remove),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "5 ${widget.product.unit} ",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 30,
                width: 30,
                child: IconButton.filled(
                  padding: EdgeInsets.zero,
                  onPressed: () {},
                  icon: Icon(Icons.add),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
          Text(
            "Description",
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          SizedBox(
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text:
                        "${isShowMonre ? widget.product.description : widget.product.description.substring(0, widget.product.description.length - 100)}  ...",
                  ),

                  TextSpan(
                    recognizer: _tapGestureRecognizer,
                    text: isShowMonre ? "Read less" : "Read more",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Text(
            "Related Products",
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 8),

          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 80,
                  height: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(products[index].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 10),
            ),
          ),
          SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {},
            label: Text("Add to Cart"),
            icon: Icon(Icons.badge_outlined),
            
          ),
        ],
      ),
    );
  }
}
