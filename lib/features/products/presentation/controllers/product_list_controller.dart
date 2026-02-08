import 'package:get/get.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/urls.dart';
import 'package:ecommerce/features/shared/data/models/product_model.dart';

class ProductListController extends GetxController {
  bool _inProgress = false;
  String _errorMessage = '';
  List<ProductModel> _productList = [];

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;
  List<ProductModel> get productList => _productList;

  Future<bool> fetchProducts({
    String? categoryId,
    String? brandId,
    String? remark,
  }) async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    String url = Urls.products;
    List<String> queryParams = [];

    if (categoryId != null) queryParams.add('category_id=$categoryId');
    if (brandId != null) queryParams.add('brand_id=$brandId');
    if (remark != null) queryParams.add('remark=$remark');

    if (queryParams.isNotEmpty) {
      url += '?${queryParams.join('&')}';
    }

    final NetworkResponse response = await NetworkCaller.getRequest(url: url);

    if (response.isSuccess) {
      _errorMessage = '';
      _productList = [];

      if (response.responseData != null &&
          response.responseData['data'] != null &&
          response.responseData['data']['results'] != null) {
        for (var item in response.responseData['data']['results']) {
          _productList.add(ProductModel.fromJson(item));
        }
      }
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }
}
