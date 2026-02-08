import 'package:get/get.dart';
import 'package:ecommerce/features/shared/data/models/product_model.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartListController extends GetxController {
  bool _inProgress = false;
  String _errorMessage = '';
  final List<CartItem> _cartItems = [];

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;
  List<CartItem> get cartItems => _cartItems;

  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice {
    return _cartItems.fold(0.0, (sum, item) {
      final price = double.tryParse(item.product.price ?? '0') ?? 0.0;
      return sum + (price * item.quantity);
    });
  }

  bool isInCart(String? productId) {
    if (productId == null) return false;
    return _cartItems.any((item) => item.product.id == productId);
  }

  CartItem? getCartItem(String? productId) {
    if (productId == null) return null;
    try {
      return _cartItems.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }

  void addToCart(ProductModel product, {int quantity = 1}) {
    if (product.id == null) return;

    final existingItem = getCartItem(product.id);

    if (existingItem != null) {
      existingItem.quantity += quantity;
      Get.snackbar(
        'Cart Updated',
        'Quantity updated for ${product.name}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      _cartItems.add(CartItem(product: product, quantity: quantity));
      Get.snackbar(
        'Added to Cart',
        '${product.name} has been added to your cart',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }

    update();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    Get.snackbar(
      'Removed from Cart',
      'Product has been removed from your cart',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
    update();
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final item = getCartItem(productId);
    if (item != null) {
      item.quantity = quantity;
      update();
    }
  }

  void incrementQuantity(String productId) {
    final item = getCartItem(productId);
    if (item != null) {
      item.quantity++;
      update();
    }
  }

  void decrementQuantity(String productId) {
    final item = getCartItem(productId);
    if (item != null) {
      if (item.quantity > 1) {
        item.quantity--;
        update();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    _cartItems.clear();
    update();
  }
}
