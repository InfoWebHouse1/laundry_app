import 'package:one/data/network/base_ApiServices.dart';
import 'package:one/data/network/network_ApiServices.dart';
import 'package:one/utills/app_url.dart';

class AuthRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
        AppUrl.LOGIN_END_POINTS,
        data,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // Future<dynamic> registerApi(dynamic data) async {
  //   try{
  //     dynamic response = await _apiServices.getPostApiResponse(AppUrl.REGISTER_END_POINTS, data);
  //     return response;
  //   }catch(e){
  //     throw e;
  //   }
  // }
}
