import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/model/user_model.dart';
import 'package:one/repository/auth_repo.dart';
import 'package:one/utills/routes/routes_name.dart';
import 'package:one/utills/utills.dart';
import 'package:one/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class AuthViewModel with ChangeNotifier {
  final _authRepo = AuthRepository();
  bool _isLoading = false;
  bool get loading => _isLoading;

  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> loginApi(dynamic data, BuildContext context) async {
    setLoading(true);
    _authRepo.loginApi(data).then((value) {
      setLoading(false);
      final userPreference = Provider.of<UserViewModel>(context, listen: false);
      userPreference.saveUser(
        UserModel(
          message: value['message'].toString(),
        ),
      );
      Utils.flushBarErrorMessages("Login Successfully", context);

      Navigator.pushNamed(context, RoutesName.customBNavigation);
      if (kDebugMode) {
        print("Message:$value");
      }
    }).onError((error, stackTrace) {
      setLoading(false);
      Utils.flushBarErrorMessages(error.toString(), context);
      if (kDebugMode) {
        print("Error: ${error.toString()} + Trace: ${stackTrace}");
      }
    });
  }
}
