import 'package:get/get.dart';
import 'package:ecommerce/features/shared/data/models/product_model.dart';

class WishlistController extends GetxController {
  final List<ProductModel> _wishlistProducts = [];

  List<ProductModel> get wishlistProducts => _wishlistProducts;

  bool isInWishlist(String? productId) {
    if (productId == null) return false;
    return _wishlistProducts.any((product) => product.id == productId);
  }

  void toggleWishlist(ProductModel product) {
    if (product.id == null) return;

    if (isInWishlist(product.id)) {
      _wishlistProducts.removeWhere((p) => p.id == product.id);
      Get.snackbar(
        'Removed from Wishlist',
        '${product.name} has been removed from your wishlist',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      _wishlistProducts.add(product);
      Get.snackbar(
        'Added to Wishlist',
        '${product.name} has been added to your wishlist',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
    update();
  }

  void addToWishlist(ProductModel product) {
    if (product.id == null) return;
    if (!isInWishlist(product.id)) {
      _wishlistProducts.add(product);
      Get.snackbar(
        'Added to Wishlist',
        '${product.name} has been added to your wishlist',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      update();
    }
  }

  void removeFromWishlist(String productId) {
    _wishlistProducts.removeWhere((product) => product.id == productId);
    Get.snackbar(
      'Removed from Wishlist',
      'Product has been removed from your wishlist',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
    update();
  }

  int get wishlistCount => _wishlistProducts.length;
}
