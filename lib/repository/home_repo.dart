import 'package:flutter/foundation.dart';
import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/model/uniform_model.dart';
import 'package:one/utills/app_url.dart';

class HomeRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<UniformModel> fetchUniformCardApi() async {
    try {
      var response = await _apiServices.getGetApiResponse(
        AppUrl.UNIFORM_END_POINTS,
        headers: {'Authorization': 'token ${AppUrl.API_KEY}:${AppUrl.API_SECRET}'},
      );
      if (kDebugMode) {
        print("Data Resp: $response");
      }
      return response = UniformModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
