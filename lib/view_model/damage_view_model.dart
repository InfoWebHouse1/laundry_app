import 'package:flutter/foundation.dart';
import 'package:one/data/response/api_response.dart';
import 'package:one/model/damage_model.dart';
import 'package:one/repository/damage_repo.dart';

class DamageViewModel extends ChangeNotifier {
  final _damageRepo = DamageRepository();

  ApiResponse<DamageModel> defaultDamageData = ApiResponse.loading();

  setComplaintCardsData(ApiResponse<DamageModel> response) {
    defaultDamageData = response;
    notifyListeners();
    if (kDebugMode) {
      print("Responce Status: $response");
    }
  }

  Future<void> fetchDamageCardData() async {
    setComplaintCardsData(ApiResponse.loading());
    if (kDebugMode) {
      print("From Api: ${_damageRepo.fetchDamageCardApi()}");
    }
    _damageRepo.fetchDamageCardApi().then((value) {
      setComplaintCardsData(ApiResponse.completed(value));
      if (kDebugMode) {
        print("Data-fetch After Complete: ${value.data![0].name}");
      }
    }).onError((error, stackTrace) {
      setComplaintCardsData(ApiResponse.error(error.toString()));
    });
  }
}
