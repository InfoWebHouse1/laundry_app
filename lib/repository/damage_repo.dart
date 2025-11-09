import 'package:flutter/foundation.dart';
import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/model/damage_model.dart';
import 'package:one/utills/app_url.dart';

class DamageRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<DamageModel> fetchDamageCardApi() async {
    try {
      var response = await _apiServices.getGetApiResponse(
        AppUrl.DAMAGE_SCREEN_CARD_DATA,
        headers: {'Authorization': 'token ${AppUrl.API_KEY}:${AppUrl.API_SECRET}'},
      );
      if (kDebugMode) {
        print("Data Resp: $response");
      }
      return response = DamageModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
