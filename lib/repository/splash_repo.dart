import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/utills/app_url.dart';

class SplashRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> checkedLogedInUserApi() async {
    try {
      dynamic response = await _apiServices.getGetApiResponse(
        AppUrl.LOGEDIN_USER_END_POINTS,
        headers: {'Authorization': 'token ${AppUrl.API_KEY}:${AppUrl.API_SECRET}'},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
