import 'package:flutter/foundation.dart';
import 'package:one/data/response/api_response.dart';
import 'package:one/model/uniform_model.dart';
import 'package:one/repository/home_repo.dart';

class HomeViewModel extends ChangeNotifier {
  final _homeRepo = HomeRepository();

  ApiResponse<UniformModel> defaultUniformData = ApiResponse.loading();

  setComplaintCardsData(ApiResponse<UniformModel> response) {
    defaultUniformData = response;
    notifyListeners();
    if (kDebugMode) {
      print("Responce Status: $response");
    }
  }

  Future<void> fetchUniformCardData() async {
    setComplaintCardsData(ApiResponse.loading());
    if (kDebugMode) {
      print("From Api: ${_homeRepo.fetchUniformCardApi()}");
    }
    _homeRepo.fetchUniformCardApi().then((value) {
      setComplaintCardsData(ApiResponse.completed(value));
      if (kDebugMode) {
        print("Data-fetch After Complete: ${value.data![0].name}");
      }
    }).onError((error, stackTrace) {
      setComplaintCardsData(ApiResponse.error(error.toString()));
    });
  }
}
