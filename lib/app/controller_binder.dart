import 'package:get/get.dart';
import 'package:ecommerce/app/controllers/auth_controller.dart';
import 'package:ecommerce/features/auth/presentation/controllers/login_controller.dart';
import 'package:ecommerce/features/auth/presentation/controllers/sign_up_controller.dart';
import 'package:ecommerce/features/auth/presentation/controllers/verify_otp_controller.dart';
import 'package:ecommerce/features/home/presentation/controllers/home_slider_controller.dart';
import 'package:ecommerce/features/products/presentation/controllers/product_list_controller.dart';
import 'package:ecommerce/features/products/presentation/controllers/product_details_controller.dart';
import 'package:ecommerce/features/products/presentation/controllers/add_to_cart_controller.dart';
import 'package:ecommerce/features/carts/presentation/controllers/cart_list_controller.dart';
import 'package:ecommerce/features/wishlists/presentation/controllers/wishlist_controller.dart';
import 'package:ecommerce/features/shared/presentation/controllers/category_controller.dart';
import 'package:ecommerce/features/shared/presentation/controllers/main_nav_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    // Global Controllers
    Get.put(AuthController());
    Get.put(MainNavController());
    Get.put(CategoryController());
    Get.put(ProductListController());
    Get.put(CartListController());
    Get.put(WishlistController());

    // Feature Controllers
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => SignUpController());
    Get.lazyPut(() => VerifyOtpController());
    Get.lazyPut(() => HomeSliderController());
    Get.lazyPut(() => ProductDetailsController());
    Get.lazyPut(() => AddToCartController());
  }
}
