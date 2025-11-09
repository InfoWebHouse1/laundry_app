import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:one/utills/routes/routes.dart';
import 'package:one/utills/routes/routes_name.dart';
import 'package:one/view_model/auth_view_model.dart';
import 'package:one/view_model/complaint_view_model.dart';
import 'package:one/view_model/damage_view_model.dart';
import 'package:one/view_model/home_view_model.dart';
import 'package:one/view_model/laundary_view_model.dart';
import 'package:one/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.orange.shade300, // status bar color
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) => LaundaryViewModel()),
        ChangeNotifierProvider(create: (_) => ComplaintViewModel()),
        ChangeNotifierProvider(create: (_) => DamageViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Laundry',
        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),
        initialRoute: RoutesName.splash,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}

// class RequestLaundry extends StatelessWidget {
//   final List<Person> people = [
//     Person('Uniform 1', 'assets/images/person1.jpg'),
//     Person('Uniform 2', 'assets/images/person2.jpg'),
//     Person('Uniform 3', 'assets/images/person3.jpg'),
//     Person('Uniform 4', 'assets/images/person4.jpg'),
//     Person('Uniform 5', 'assets/images/person5.jpg'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'RequestLaundry',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: Scaffold(
//         body: ListView.builder(
//           itemCount: people.length,
//           itemBuilder: (context, index) {
//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: AssetImage(people[index].imagePath),
//               ),
//               title: Text(people[index].name),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
//
// class Person {
//   final String name;
//   final String imagePath;
//
//   Person(this.name, this.imagePath);
// }
