sealed class AppEvent {
  const AppEvent();
}

// EXAMPLE
// final class CartItemsChanged extends AppEvent {
//   const CartItemsChanged({required this.updatedAt});

//   final DateTime updatedAt;
// }

final class ServerHasNewMenuCatalog extends AppEvent {}
