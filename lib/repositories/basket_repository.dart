import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';

class BasketRepository {
  static final BasketRepository instance = BasketRepository();

  final Map<String, BasketItem> _items = {};

  List<BasketItem> get contents => List.unmodifiable(_items.values);

  double get total => _items.values.fold(0, (sum, item) => sum + item.subtotal);

  void addTickets(Movie movie, {int quantity = 1}) {
    _validateQuantity(quantity);

    final existing = _items[movie.id];
    _items[movie.id] = BasketItem(
      movie: existing?.movie ?? movie,
      quantity: (existing?.quantity ?? 0) + quantity,
    );
  }

  void removeTickets(String movieId, {int quantity = 1}) {
    _validateQuantity(quantity);

    final existing = _items[movieId];
    if (existing == null) {
      return;
    }

    final remaining = existing.quantity - quantity;
    if (remaining <= 0) {
      _items.remove(movieId);
    } else {
      _items[movieId] = BasketItem(
        movie: existing.movie,
        quantity: remaining,
      );
    }
  }

  void clear() {
    _items.clear();
  }

  void _validateQuantity(int quantity) {
    if (quantity <= 0) {
      throw ArgumentError.value(quantity, 'quantity', 'Must be greater than 0');
    }
  }
}
