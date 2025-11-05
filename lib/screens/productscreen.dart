import 'package:cart_app/bloc/cart_bloc.dart';
import 'package:cart_app/models/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<CartBloc, CartState>(
        builder: (_, state) {
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, position) {
              final itemCount = state is CartLoaded
                  ? state.getItemCount(products[position])
                  : 0;

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(child: Text(products[position])),
                    IconButton(
                      onPressed: () {
                        context.read<CartBloc>().add(
                          RemoveProductEvent(name: products[position]),
                        );
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    Text(itemCount.toString()),
                    IconButton(
                      onPressed: () {
                        context.read<CartBloc>().add(
                          AddProductEvent(name: products[position]),
                        );
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
