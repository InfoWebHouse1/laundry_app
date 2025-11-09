import 'package:flutter/foundation.dart';
import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/model/complaint_model.dart';
import 'package:one/utills/app_url.dart';

class ComplaintRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<ComplaintModel> fetchComplaintCardApi() async {
    try {
      var response = await _apiServices.getGetApiResponse(
        AppUrl.COMPLAINT_SCREEN_CARD_DATA,
        headers: {'Authorization': 'token ${AppUrl.API_KEY}:${AppUrl.API_SECRET}'},
      );
      if (kDebugMode) {
        print("Data Resp: $response");
      }
      return response = ComplaintModel.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }
}
