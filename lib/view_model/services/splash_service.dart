// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/model/user_model.dart';
import 'package:one/repository/splash_repo.dart';
import 'package:one/utills/routes/routes_name.dart';
import 'package:one/view_model/user_view_model.dart';

class SplashServices {
  Future<UserModel> getUserData() => UserViewModel().getUser();
  final _splashRepo = SplashRepository();

  void checkAuthentication(BuildContext context) async {
    getUserData().then((value) async {
      if (kDebugMode) {
        print("Message: ${value.message.toString()}");
      }
      if (value.message.toString() != "Logged In") {
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.login);
      } else {
        _splashRepo.checkedLogedInUserApi();
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.customBNavigation);
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
