part of 'cart_bloc.dart';

@immutable
abstract class CartState {}

class CartInitial extends CartState {}

class CartLoaded extends CartState {
  final Map<String, int> cart;

  CartLoaded({required this.cart});

  int getItemCount(String name) {
    return cart[name] ?? 0;
  }
}
