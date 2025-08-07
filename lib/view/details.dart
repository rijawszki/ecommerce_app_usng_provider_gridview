import 'package:flutter/material.dart';
import 'package:grid_view_flutter_provider/controller/cartprovider.dart';
import 'package:grid_view_flutter_provider/model/details.dart';
import 'package:provider/provider.dart';

class Details1 extends StatelessWidget {
  const Details1({super.key,});

  @override
  Widget build(BuildContext context) {
    final Products products =
        ModalRoute.of(context)!.settings.arguments as Products;

    return Scaffold(
      appBar: AppBar(
        title: Text(products.productname,style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.grey[800],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title:  Text(products.productname),
                      content: Image.network(products.image, fit: BoxFit.cover),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("Close"),
                        ),
                      ],
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(products.image),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              products.productname,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),Text(
              products.description,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "₹${products.price.toString()}",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Provider.of<Cartprovider>(context, listen: false).addToCart(products);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('"${products.productname}" added to cart!')),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Add to Cart'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
  