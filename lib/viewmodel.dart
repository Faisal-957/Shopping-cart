import 'package:flutter/material.dart';
import 'package:shopingcart/model.dart';

class CartViewModel extends ChangeNotifier {
  final List<ShoppingCartModel> shoppinglist = [
    ShoppingCartModel(
      name: "Shoes",
      price: "100",
      image: "assets/images/1.jpg",
    ),

    ShoppingCartModel(
      name: "Watch",
      price: "150",
      image: "assets/images/2.jpg",
    ),
    ShoppingCartModel(
      name: "Jeans",
      price: "120",
      image: "assets/images/3.jpg",
    ),
    ShoppingCartModel(name: "Shirt", price: "80", image: "assets/images/4.jpg"),
    ShoppingCartModel(name: "Bag", price: "200", image: "assets/images/5.jpg"),
    ShoppingCartModel(
      name: "Sunglasses",
      price: "90",
      image: "assets/images/6.jpg",
    ),
  ];

  final List<ShoppingCartModel> cartItems = [];

  void addToCart(ShoppingCartModel product) {
    cartItems.add(product);

    notifyListeners();
  }

  void removeFromCart(ShoppingCartModel product) {
    cartItems.remove(product);

    notifyListeners();
  }

  totalPrice() {
    double total = 0;

    for (var item in cartItems) {
      total += double.parse(item.price);
    }

    return total;
  }
}
