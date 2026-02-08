import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerce/features/products/presentation/controllers/product_list_controller.dart';
import 'package:ecommerce/features/shared/presentation/widgets/product_card.dart';
import 'package:ecommerce/features/shared/presentation/widgets/shimmer_widgets.dart';
import 'package:ecommerce/app/routes.dart';

class ProductListScreen extends StatefulWidget {
  final String? categoryId;
  final String? categoryName;

  const ProductListScreen({super.key, this.categoryId, this.categoryName});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    await Get.find<ProductListController>().fetchProducts(
      categoryId: widget.categoryId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName ?? 'All Products')),
      body: RefreshIndicator(
        onRefresh: _loadProducts,
        child: GetBuilder<ProductListController>(
          builder: (controller) {
            if (controller.inProgress) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return const ProductCardShimmer();
                },
              );
            }

            if (controller.productList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No products found',
                      style: TextStyle(fontSize: 18, color: Colors.grey[600]),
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
              itemCount: controller.productList.length,
              itemBuilder: (context, index) {
                final product = controller.productList[index];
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
      ),
    );
  }
}
