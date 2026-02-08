import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce/app/app_theme.dart';
import 'package:ecommerce/app/routes.dart';
import 'package:ecommerce/app/controller_binder.dart';
import 'package:ecommerce/features/auth/presentation/screens/splash_screen.dart';
import 'package:ecommerce/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:ecommerce/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecommerce/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:ecommerce/features/shared/presentation/screens/bottom_nav_holder_screen.dart';
import 'package:ecommerce/features/products/presentation/screens/product_list_screen.dart';
import 'package:ecommerce/features/products/presentation/screens/product_details_screen.dart';
import 'package:ecommerce/features/wishlists/presentation/screens/wishlist_screen.dart';
import 'package:ecommerce/features/carts/presentation/screens/cart_screen.dart';

class Artisanat extends StatelessWidget {
  const Artisanat({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Artisanat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialBinding: ControllerBinder(),
      initialRoute: AppRoutes.splash,
      getPages: [
        GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
        GetPage(name: AppRoutes.signIn, page: () => const SignInScreen()),
        GetPage(name: AppRoutes.signUp, page: () => const SignUpScreen()),
        GetPage(name: AppRoutes.verifyOtp, page: () => const VerifyOtpScreen()),
        GetPage(
          name: AppRoutes.bottomNav,
          page: () => const BottomNavHolderScreen(),
        ),
        GetPage(
          name: AppRoutes.productList,
          page: () => const ProductListScreen(),
        ),
        GetPage(
          name: AppRoutes.productDetails,
          page: () => const ProductDetailsScreen(),
        ),
        GetPage(name: AppRoutes.wishlist, page: () => const WishlistScreen()),
        GetPage(name: AppRoutes.cart, page: () => const CartScreen()),
      ],
    );
  }
}
