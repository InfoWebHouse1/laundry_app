import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/data/response/status.dart';
import 'package:one/view/compaint/widget/compain_card.dart';
import 'package:one/view_model/complaint_view_model.dart';
import 'package:provider/provider.dart';

class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  @override
  void initState() {
    if (kDebugMode) {
      print("Fetching...");
    }
    Provider.of<ComplaintViewModel>(context, listen: false).fetchComplaintCardData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade300,
        automaticallyImplyLeading: false,
        title: const Text("Compaint"),
        centerTitle: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Complaint"),
        onPressed: () {
          // Open new window
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const RequestLaundryScreen()),
          // );
        },
        backgroundColor: Colors.orange.shade300,
      ),
      body: Consumer<ComplaintViewModel>(
        builder: (context, value, child) {
          switch (value.defaultcomplaintData.status!) {
            case Status.LOADING:
              return const Center(child: CircularProgressIndicator());
            case Status.ERROR:
              return Text("Message Error: ${value.defaultcomplaintData.message!.toString()}");
            case Status.COMPLETE:
              return ListView.builder(
                itemCount: value.defaultcomplaintData.data!.data!.length,
                itemBuilder: (context, index) {
                  if (kDebugMode) {
                    print("data complaint: ${value.defaultcomplaintData.data!.data![index].name}");
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                    ),
                    child: ComplaintCard(
                      complaintNumber: value.defaultcomplaintData.data!.data![index].name,
                      dateTime: 'June 8, 2023, 10:00 AM',
                      complaintStatus: value.defaultcomplaintData.data!.data![index].workflowState,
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

// Column(
//         children: [
//           ComplaintCard(
//             complaintNumber: '1234',
//             dateTime: 'June 8, 2023, 10:00 AM',
//             complaintStatus: 'In Progress',
//           ),
//           ComplaintCard(
//             complaintNumber: '6677',
//             dateTime: 'June 8, 2023, 10:00 AM',
//             complaintStatus: 'Solved',
//           ),
//         ],
//       ),