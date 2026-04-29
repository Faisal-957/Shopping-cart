import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopingcart/cart_screen.dart';
import 'package:shopingcart/viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartViewModel>(
      builder: (context, val, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Badge(
                    backgroundColor: Colors.grey,
                    textColor: Colors.black,
                    label: Text(val.cartItems.length.toString()),
                    child: IconButton(
                      icon: Icon(Icons.shopping_cart),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                    ),
                  ),
                ),
              ],
              leading: Icon(Icons.menu),
              backgroundColor: Colors.white,
              centerTitle: true,
              title: Text(
                "Outfitters",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,

                      physics: NeverScrollableScrollPhysics(),

                      itemCount: val.shoppinglist.length,

                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,

                        crossAxisSpacing: 10,
                        mainAxisSpacing: 20,

                        childAspectRatio: 0.60,
                      ),

                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(color: Colors.white),

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    val.shoppinglist[index].image,

                                    width: double.infinity,

                                    fit: BoxFit.cover,
                                  ),
                                ),

                                SizedBox(height: 10),

                                Row(
                                  children: [
                                    Text(
                                      val.shoppinglist[index].name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Spacer(),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black,
                                      ),
                                      onPressed: () {
                                        val.addToCart(val.shoppinglist[index]);
                                      },
                                      child: Text(
                                        "Add",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                Text(
                                  "\$${val.shoppinglist[index].price}",
                                  style: TextStyle(
                                    color: Colors.pink,
                                    fontSize: 20,
                                  ),
                                ),

                                SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
