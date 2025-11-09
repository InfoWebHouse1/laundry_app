import 'package:flutter/foundation.dart';
import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/model/order_model.dart';
import 'package:one/utills/app_url.dart';

class LaundaryRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<OrderModel> fetchOrderCardData() async {
    try {
      var response = await _apiServices.getGetApiResponse(
        AppUrl.LAUDARY_SCREEN_CARD_DATA,
        headers: {'Authorization': 'token ${AppUrl.API_KEY}:${AppUrl.API_SECRET}'},
      );
      if (kDebugMode) {
        print("DataRes: $response");
      }
      if (kDebugMode) {
        print("DataRes in Model: ${OrderModel.fromJson(response).data![1].name}");
      }
      return response = OrderModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
