import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce/features/wishlists/presentation/controllers/wishlist_controller.dart';
import 'package:ecommerce/features/shared/presentation/widgets/product_card.dart';
import 'package:ecommerce/app/routes.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wishlist')),
      body: GetBuilder<WishlistController>(
        builder: (controller) {
          if (controller.wishlistProducts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 100,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Your wishlist is empty',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add products you love to get started',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemCount: controller.wishlistProducts.length,
            itemBuilder: (context, index) {
              final product = controller.wishlistProducts[index];
              return ProductCard(
                product: product,
                onTap: () {
                  Get.toNamed(AppRoutes.productDetails, arguments: product);
                },
              );
            },
          );
        },
      ),
    );
  }
}
