import 'package:flutter/material.dart';
import 'package:grid_view_flutter_provider/controller/cartprovider.dart';
import 'package:provider/provider.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<Cartprovider>(context);
    

    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping Cart  items"),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
      ),
      body:
           Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartProvider.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartProvider.cartItems[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: ListTile(
                          leading: Image.network(
                            item.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.productname),
                          subtitle: Text("Price: ₹${item.price}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () {
                              Provider.of<Cartprovider>(context, listen: false)
                                  .removeFromCart(item);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
              ],
            ),
    );
  }
}
