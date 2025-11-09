import 'package:flutter/material.dart';
import 'package:one/utills/components.dart';
import 'package:one/utills/utills.dart';
import 'package:one/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your Password',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 24.0),
            CustomButton(
              title: "Login",
              loading: authViewModel.loading,
              onPress: () {
                if (_emailController.text.isEmpty) {
                  Utils.flushBarErrorMessages("Please enter email.", context);
                } else if (_passwordController.text.isEmpty) {
                  Utils.flushBarErrorMessages("Please enter password.", context);
                } else if (_passwordController.text.length < 6) {
                  Utils.flushBarErrorMessages("Please enter 6 digit password.", context);
                } else {
                  Map data = {
                    "usr": _emailController.text,
                    "pwd": _passwordController.text,
                  };
                  // Map data = {
                  //   "email": "eve.holt@reqres.in",
                  //   "password": "cityslicka",
                  // };
                  authViewModel.loginApi(data, context);
                  Utils.toastMessage("Api Hit");
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
