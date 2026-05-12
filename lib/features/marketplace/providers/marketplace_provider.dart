import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/app_models.dart';

/// Cart item with quantity
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}

/// Cart state notifier
class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(ProductModel product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == existingIndex)
            CartItem(product: state[i].product, quantity: state[i].quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [...state, CartItem(product: product)];
    }
  }

  void removeFromCart(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    state = [
      for (final item in state)
        if (item.product.id == productId)
          CartItem(product: item.product, quantity: quantity)
        else
          item,
    ];
  }

  void clearCart() {
    state = [];
  }
}

/// Cart provider
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

/// Cart total price
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.total);
});

/// Cart item count
final cartCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});

/// Wishlist provider
final wishlistProvider = StateNotifierProvider<WishlistNotifier, List<String>>((ref) {
  return WishlistNotifier();
});

class WishlistNotifier extends StateNotifier<List<String>> {
  WishlistNotifier() : super([]);

  void toggle(String productId) {
    if (state.contains(productId)) {
      state = state.where((id) => id != productId).toList();
    } else {
      state = [...state, productId];
    }
  }

  bool isWishlisted(String productId) => state.contains(productId);
}

/// Product categories
final selectedCategoryProvider = StateProvider<int>((ref) => 0);

/// Search query
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Products list (mock data)
final productsProvider = Provider<List<ProductModel>>((ref) {
  return [
    ProductModel(id: '1', name: 'NPK 19-19-19', description: 'Premium Water-Soluble Fertilizer', category: 'Fertilizers', price: 850, originalPrice: 999, rating: 4.5, reviewCount: 234),
    ProductModel(id: '2', name: 'Neem Oil 100%', description: 'Organic Pesticide Solution', category: 'Pesticides', price: 420, originalPrice: 550, rating: 4.7, reviewCount: 189),
    ProductModel(id: '3', name: 'Hybrid Tomato Seeds', description: 'High Yield F1 Variety', category: 'Seeds', price: 320, originalPrice: 400, rating: 4.3, reviewCount: 156),
    ProductModel(id: '4', name: 'Trichoderma Viride', description: 'Bio-Fungicide Agent', category: 'Bio', price: 280, originalPrice: 350, rating: 4.6, reviewCount: 98),
    ProductModel(id: '5', name: 'Urea 46-0-0', description: 'Nitrogen Fertilizer', category: 'Fertilizers', price: 650, originalPrice: 750, rating: 4.2, reviewCount: 312),
    ProductModel(id: '6', name: 'DAP 18-46-0', description: 'Phosphorus Rich Fertilizer', category: 'Fertilizers', price: 1200, originalPrice: 1400, rating: 4.4, reviewCount: 267),
    ProductModel(id: '7', name: 'Chlorpyrifos 20% EC', description: 'Insecticide for Borers', category: 'Pesticides', price: 380, originalPrice: 450, rating: 4.1, reviewCount: 145),
    ProductModel(id: '8', name: 'Hybrid Rice Seeds', description: 'PHB-71 High Yield', category: 'Seeds', price: 580, originalPrice: 700, rating: 4.8, reviewCount: 203),
  ];
});

/// Filtered products based on category and search
final filteredProductsProvider = Provider<List<ProductModel>>((ref) {
  final products = ref.watch(productsProvider);
  final categoryIndex = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final categories = ['All', 'Fertilizers', 'Pesticides', 'Seeds', 'Bio', 'Equipment'];

  var filtered = products;

  // Filter by category
  if (categoryIndex > 0 && categoryIndex < categories.length) {
    filtered = filtered.where((p) => p.category == categories[categoryIndex]).toList();
  }

  // Filter by search
  if (query.isNotEmpty) {
    filtered = filtered.where((p) =>
      p.name.toLowerCase().contains(query) ||
      p.description.toLowerCase().contains(query) ||
      p.category.toLowerCase().contains(query)
    ).toList();
  }

  return filtered;
});
