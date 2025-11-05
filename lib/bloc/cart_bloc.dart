import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvents, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddProductEvent>((event, emit) {
      final currentCart = state is CartLoaded
          ? Map<String, int>.from((state as CartLoaded).cart)
          : <String, int>{};

      if (currentCart.containsKey(event.name)) {
        currentCart[event.name] = currentCart[event.name]! + 1;
      } else {
        currentCart[event.name] = 1;
      }

      emit(CartLoaded(cart: currentCart));
    });

    on<RemoveProductEvent>((event, emit) {
      final currentCart = state is CartLoaded
          ? Map<String, int>.from((state as CartLoaded).cart)
          : <String, int>{};

      if (currentCart.containsKey(event.name)) {
        if (currentCart[event.name]! > 1) {
          currentCart[event.name] = currentCart[event.name]! - 1;
        } else {
          currentCart.remove(event.name);
        }
      }

      emit(CartLoaded(cart: currentCart));
    });
  }
}
