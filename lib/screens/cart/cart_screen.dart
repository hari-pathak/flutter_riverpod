import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice_riverpod/providers/carts_provider.dart';



class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {

    final cartProducts = ref.watch(cartNotifierProvider);

    return  Scaffold(
      appBar: AppBar(
        title: Text("Your Cart"),
        centerTitle: true,
      ),

      body: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: cartProducts.map((product) {
            return Container(
              padding: EdgeInsets.only(top: 10, bottom: 10),
              child: Row(
                children: [
                  Image.asset(product.image, width: 60, height: 60,),
                  SizedBox(width: 10,),
                  Text('${product.title}...'),
                  const Expanded(child: SizedBox()),
                  Text('£${product.price}'),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
