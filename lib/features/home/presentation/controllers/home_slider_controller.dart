import 'package:get/get.dart';

class HomeSliderController extends GetxController {
  bool _inProgress = false;
  String _errorMessage = '';
  List<String> _sliderList = [];

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;
  List<String> get sliderList => _sliderList;

  Future<bool> fetchSliders() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    // For now, using mock data since slider endpoint may not be available
    await Future.delayed(const Duration(seconds: 1));
    _sliderList = [
      'https://via.placeholder.com/400x200/07ADAE/FFFFFF?text=Sale+50%+Off',
      'https://via.placeholder.com/400x200/FFA500/FFFFFF?text=New+Arrivals',
      'https://via.placeholder.com/400x200/FF6347/FFFFFF?text=Free+Shipping',
    ];
    isSuccess = true;

    _inProgress = false;
    update();
    return isSuccess;
  }
}
