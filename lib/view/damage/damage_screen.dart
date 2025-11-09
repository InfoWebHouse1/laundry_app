import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:one/data/response/status.dart';
import 'package:one/view/damage/widget/damage_card.dart';
import 'package:one/view_model/damage_view_model.dart';
import 'package:provider/provider.dart';

class DamageScreen extends StatefulWidget {
  const DamageScreen({Key? key}) : super(key: key);

  @override
  _DamageScreenState createState() => _DamageScreenState();
}

class _DamageScreenState extends State<DamageScreen> {
  @override
  void initState() {
    if (kDebugMode) {
      print("Fetching...");
    }
    Provider.of<DamageViewModel>(context, listen: false).fetchDamageCardData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange.shade300,
        automaticallyImplyLeading: false,
        title: const Text('Damage'),
        centerTitle: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Damage"),
        onPressed: () {
          // Open new window
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const RequestLaundryScreen()),
          // );
        },
        backgroundColor: Colors.orange.shade300,
      ),
      body: Consumer<DamageViewModel>(
        builder: (context, value, child) {
          switch (value.defaultDamageData.status!) {
            case Status.LOADING:
              return const Center(child: CircularProgressIndicator());
            case Status.ERROR:
              return Text("Message Error: ${value.defaultDamageData.message!.toString()}");
            case Status.COMPLETE:
              return ListView.builder(
                itemCount: value.defaultDamageData.data!.data!.length,
                itemBuilder: (context, index) {
                  if (kDebugMode) {
                    print("data damage: ${value.defaultDamageData.data!.data![index].name}");
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                    ),
                    child: DamageCard(
                      damageNumber: value.defaultDamageData.data!.data![index].name,
                      damageStatus: value.defaultDamageData.data!.data![index].workflowState,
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
