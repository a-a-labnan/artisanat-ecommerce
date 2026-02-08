import 'package:ecommerce/app/constants.dart';

class Urls {
  // Authentication
  static String login = '${AppConstants.baseUrl}/auth/login';
  static String signUp = '${AppConstants.baseUrl}/auth/signup';
  static String verifyOtp = '${AppConstants.baseUrl}/auth/verify-otp';
  static String resendOtp = '${AppConstants.baseUrl}/auth/resend-otp';
  static String profile = '${AppConstants.baseUrl}/auth/profile';

  // Products
  static String products = '${AppConstants.baseUrl}/products';
  static String productDetails(String id) =>
      '${AppConstants.baseUrl}/products/$id';

  // Categories
  static String categories = '${AppConstants.baseUrl}/categories';
  static String categoryDetails(String id) =>
      '${AppConstants.baseUrl}/categories/$id';

  // Brands
  static String brands = '${AppConstants.baseUrl}/brands';

  // Cart
  static String cart = '${AppConstants.baseUrl}/cart';
  static String updateCart(String id) => '${AppConstants.baseUrl}/cart/$id';
  static String deleteCart(String id) => '${AppConstants.baseUrl}/cart/$id';

  // Wishlist
  static String wishlist = '${AppConstants.baseUrl}/wishlist';
  static String deleteWishlist(String id) =>
      '${AppConstants.baseUrl}/wishlist/$id';

  // Orders
  static String orders = '${AppConstants.baseUrl}/orders';
  static String order = '${AppConstants.baseUrl}/order';
  static String orderDetails(String id) => '${AppConstants.baseUrl}/orders/$id';
  static String cancelOrder(String id) =>
      '${AppConstants.baseUrl}/orders/$id/cancel';

  // Reviews
  static String review = '${AppConstants.baseUrl}/review';
  static String updateReview(String id) =>
      '${AppConstants.baseUrl}/reviews/$id';
  static String deleteReview(String id) =>
      '${AppConstants.baseUrl}/reviews/$id';
}
