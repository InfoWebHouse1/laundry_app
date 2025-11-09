import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/data/response/status.dart';
import 'package:one/view/laundry/widget/order_card.dart';
import 'package:one/view_model/laundary_view_model.dart';
import 'package:provider/provider.dart';

class LaundryScreen extends StatefulWidget {
  const LaundryScreen({super.key});

  @override
  State<LaundryScreen> createState() => _LaundryScreenState();
}

class _LaundryScreenState extends State<LaundryScreen> {
  //LaundaryViewModel laundaryViewModel = LaundaryViewModel();

  @override
  void initState() {
    if (kDebugMode) {
      print("Fetching...");
    }
    Provider.of<LaundaryViewModel>(context, listen: false).fetchOrderCardsApiData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade300,
        automaticallyImplyLeading: false,
        title: const Text("Laundry"),
        centerTitle: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Request"),
        onPressed: () {
          // Open new window
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const RequestLaundryScreen()),
          // );
        },
        backgroundColor: Colors.orange.shade300,
      ),
      body: Consumer<LaundaryViewModel>(
        builder: (context, value, child) {
          switch (value.defaultOrderData.status!) {
            case Status.LOADING:
              return const Center(child: CircularProgressIndicator());
            case Status.ERROR:
              return Text("Message Error: ${value.defaultOrderData.message!.toString()}");
            case Status.COMPLETE:
              return ListView.builder(
                itemCount: value.defaultOrderData.data!.data!.length,
                itemBuilder: (context, index) {
                  if (kDebugMode) {
                    print("data laundry: ${value.defaultOrderData.data!.data![index].name}");
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                    ),
                    //child: Text(value.defaultOrderData.data!.data![index].name.toString()),
                    child: OrderCard(
                      orderNumber: value.defaultOrderData.data!.data![index].name,
                      dateTime: 'June 8, 2023, 10:00 AM',
                      numberOfItems: 5,
                      orderStatus: value.defaultOrderData.data!.data![index].workflowState,
                    ),
                  );
                },
              );
          }
        },
      ),
    );
  }
}


// const SingleChildScrollView(
//         child: Center(
//           child: Column(
//             children: [
//               OrderCard(
//                 orderNumber: '1234',
//                 dateTime: 'June 8, 2023, 10:00 AM',
//                 numberOfItems: 5,
//                 orderStatus: 'In Progress',
//               ),
//               OrderCard(
//                 orderNumber: '6677',
//                 dateTime: 'June 8, 2023, 10:00 AM',
//                 numberOfItems: 5,
//                 orderStatus: 'Delivered',
//               ),
//             ],
//           ),
//         ),
//       ),