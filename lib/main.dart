import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopingcart/cart_screen.dart';
import 'package:shopingcart/home_screen.dart';
import 'package:shopingcart/viewmodel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => CartViewModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
