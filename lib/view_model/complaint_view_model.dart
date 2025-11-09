import 'package:flutter/foundation.dart';
import 'package:one/data/response/api_response.dart';
import 'package:one/model/complaint_model.dart';
import 'package:one/repository/complaint_repo.dart';

class ComplaintViewModel extends ChangeNotifier {
  final _compaintRepo = ComplaintRepository();

  ApiResponse<ComplaintModel> defaultcomplaintData = ApiResponse.loading();

  setComplaintCardsData(ApiResponse<ComplaintModel> response) {
    defaultcomplaintData = response;
    notifyListeners();
    if (kDebugMode) {
      print("Responce Status: $response");
    }
  }

  Future<void> fetchComplaintCardData() async {
    setComplaintCardsData(ApiResponse.loading());
    if (kDebugMode) {
      print("From Api: ${_compaintRepo.fetchComplaintCardApi()}");
    }
    _compaintRepo.fetchComplaintCardApi().then((value) {
      setComplaintCardsData(ApiResponse.completed(value));
      if (kDebugMode) {
        print("Data-fetch After Complete: ${value.data![0].name}");
      }
    }).onError((error, stackTrace) {
      setComplaintCardsData(ApiResponse.error(error.toString()));
    });
  }
}
