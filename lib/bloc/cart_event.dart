part of 'cart_bloc.dart';

abstract class CartEvents {}

class AddProductEvent extends CartEvents {
  final String name;

  AddProductEvent({required this.name}) : super();
}

class RemoveProductEvent extends CartEvents {
  final String name;
  RemoveProductEvent({required this.name}) : super();
}
