import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/data/response/status.dart';
import 'package:one/utills/routes/routes_name.dart';
import 'package:one/view_model/home_view_model.dart';
import 'package:one/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    if (kDebugMode) {
      print("Fetching...");
    }
    Provider.of<HomeViewModel>(context, listen: false).fetchUniformCardData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userPref = Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Jetex'),
        backgroundColor: Colors.orange.shade300,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              userPref.remove().then((value) {
                Navigator.pushNamed(context, RoutesName.login);
              });
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 8.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ListTile(
                title: const Text(
                  'Total Uniform',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: SafeArea(
                  child: Consumer<HomeViewModel>(
                    builder: (context, value, child) {
                      switch (value.defaultUniformData.status!) {
                        case Status.LOADING:
                          return const Align(
                              alignment: Alignment.centerLeft,
                              child: CircularProgressIndicator(
                                color: Colors.cyan,
                              ));
                        case Status.ERROR:
                          return Text("Message Error: ${value.defaultUniformData.message!.toString()}");
                        case Status.COMPLETE:
                          return Text(
                            value.defaultUniformData.data!.data!.length.toString(),
                            style: const TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.cyan,
                            ),
                          );
                      }
                    },
                  ),
                ),
                // subtitle: Text(
                //   '16', // yay dynamic kisi function say call populate kara skty, aor woh function kahan hai agar change kar skty to
                //   // call lay lay phir mujhy text kar dien :-p

                //   style: TextStyle(
                //     fontSize: 24.0,
                //     fontWeight: FontWeight.bold,
                //     color: Colors.cyan,
                //   ),
                // ),
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: Card(
                    elevation: 8.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: const ListTile(
                      title: Text(
                        'Assigned Uniform',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '8',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: Card(
                    elevation: 8.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: const ListTile(
                      title: Text(
                        'In Laundry',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '3',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// ListView.builder(
//                   itemCount: value.defaultUniformData.data!.data!.length,
//                   itemBuilder: (context, index) {
//                     if (kDebugMode) {
//                       print("data laundry: ${value.defaultUniformData.data!.data![index].name}");
//                     }
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8.0,
//                       ),
//                       child: Text(
//                   '16', // yay dynamic kisi function say call populate kara skty, aor woh function kahan hai agar change kar skty to
//                   // call lay lay phir mujhy text kar dien :-p

//                   style: TextStyle(
//                     fontSize: 24.0,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.cyan,
//                   ),
//                 ),
                      
//                     );
//                   },
//                               );