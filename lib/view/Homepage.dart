import 'package:flutter/material.dart' hide Badge;
import 'package:grid_view_flutter_provider/controller/cartprovider.dart';
import 'package:grid_view_flutter_provider/model/details.dart';
import 'package:badges/badges.dart' as badges;
import 'package:provider/provider.dart';


class Homepage extends StatelessWidget {
  Homepage({super.key});

  final List<Products> products = [
    Products(
      productname: "unpaired-red-nike-sneakers",
      description: "The Vaporfly 4 is the ideal Vaporfly. Nike nailed it. I love running fast in this shoe",
      price: '13999',
      image:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&auto=format&fit=crop&q=60',
    ),
    Products(
      productname: "Onitsuka Tiger MEXICO 66 SD",
      description:
          "A model reinvented with elements inherited from our iconic MEXICO 66 shoe including the Onitsuka Tiger Stripes.",
      price: '12999',
      image:
          'https://images.asics.com/is/image/asics/1183A872_003_SR_RT_GLB?qlt=80&wid=1024&hei=768',
    ),
    Products(
      productname: "Nike Cortez Textile",
      description:
          "Revamped Cortez with modern upgrades while keeping the retro vibe intact.",
      price: '18950',
      image:
          'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/8bd40f1c-94cb-4319-8161-37a3fdd93698/NIKE+CORTEZ.png',
    ),
    Products(
      productname: "Women's Air Jordan I Black Toe",
      description:
          "The original 'Black Toe' colorway, iconic and game-changing in sneaker history.",
      price: '22000',
      image:
          'https://madeforthew.com/wp-content/uploads/2019/08/cropped-air-jordan-1-womens-satin-black-toe-cd0461-016-5-1.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buy from RJ"),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  "/Details",
                  arguments: product,
                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          product.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.productname,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "₹${product.price}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    floatingActionButton: badges.Badge(
    position: badges.BadgePosition.topEnd(top: -5, end: -5),
    badgeContent: Text(
      Provider.of<Cartprovider>(context).cartItems.length.toString(),  
      style: TextStyle(color: Colors.white, fontSize: 10),
    ),
    badgeStyle: badges.BadgeStyle(
      badgeColor: Colors.red,
      padding: EdgeInsets.all(6),
    ),
    child: FloatingActionButton(
      onPressed: () {
        Navigator.pushNamed(context, "/cart");
      },
      child: Icon(Icons.shopping_cart),
      ),
    ));
  }
}
