import 'package:get/get.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/urls.dart';
import 'package:ecommerce/features/shared/data/models/category_model.dart';

class CategoryController extends GetxController {
  bool _inProgress = false;
  String _errorMessage = '';
  List<CategoryModel> _categoryList = [];

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;
  List<CategoryModel> get categoryList => _categoryList;

  Future<bool> fetchCategories() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    final NetworkResponse response = await NetworkCaller.getRequest(
      url: Urls.categories,
    );

    if (response.isSuccess) {
      _errorMessage = '';
      _categoryList = [];

      if (response.responseData != null &&
          response.responseData['data'] != null &&
          response.responseData['data']['results'] != null) {
        for (var item in response.responseData['data']['results']) {
          _categoryList.add(CategoryModel.fromJson(item));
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
