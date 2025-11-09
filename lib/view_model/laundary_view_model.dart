import 'package:flutter/foundation.dart';
import 'package:one/data/response/api_response.dart';
import 'package:one/model/order_model.dart';
import 'package:one/repository/laundry_repo.dart';

class LaundaryViewModel extends ChangeNotifier {
  final _laundryRepo = LaundaryRepository();

  ApiResponse<OrderModel> defaultOrderData = ApiResponse.loading();

  setOrderCardsData(ApiResponse<OrderModel> response) {
    defaultOrderData = response;
    notifyListeners();
    if (kDebugMode) {
      print("Responce Status: $response");
    }
  }

  Future<void> fetchOrderCardsApiData() async {
    setOrderCardsData(ApiResponse.loading());
    if (kDebugMode) {
      print("From Api: ${_laundryRepo.fetchOrderCardData()}");
    }
    _laundryRepo.fetchOrderCardData().then((value) {
      setOrderCardsData(ApiResponse.completed(value));
      if (kDebugMode) {
        print("Data-fetch After Complete: ${value.data![0].name}");
      }
    }).onError((error, stackTrace) {
      setOrderCardsData(ApiResponse.error(error.toString()));
    });
  }
}
