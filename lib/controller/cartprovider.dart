import 'package:flutter/material.dart';
import 'package:grid_view_flutter_provider/model/details.dart';


class Cartprovider extends ChangeNotifier{
  List <Products>_cartItems = [];

  List<Products> get cartItems => _cartItems;
  void addToCart(Products item) {
    _cartItems.add(item);
    notifyListeners();
  }
  void removeFromCart(Products item) {
    _cartItems.remove(item);
    notifyListeners();
  }
}