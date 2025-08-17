import 'package:flutter/material.dart';
import 'package:practice_riverpod/screens/cart/cart_screen.dart';

class CartIcon extends StatelessWidget {
  const CartIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return CartScreen();
            }));
          },
          icon: Icon(Icons.shopping_bag_outlined),
        ),
        Positioned(child: Container(
          width: 18,
          height: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.blueAccent,
          ),
        ),
        ),
      ],
    );
  }
}
