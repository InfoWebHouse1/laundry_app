import 'package:flutter/material.dart';

class OrderCard extends StatelessWidget {
  final String? orderNumber;
  final String? dateTime;
  final int? numberOfItems;
  final String? orderStatus;

  const OrderCard({
    super.key,
    required this.orderNumber,
    required this.dateTime,
    required this.numberOfItems,
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (orderStatus) {
      case 'In Progress':
        statusColor = Colors.orange;
        break;
      case 'Delivered':
        statusColor = Colors.green;
        break;
      case 'Cancelled':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.black;
        break;
    }

    return Card(
      elevation: 6.0,
      margin: const EdgeInsets.fromLTRB(8, 0, 8, 20),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: const Text(
                'Order Number:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(orderNumber!),
            ),
            ListTile(
              title: const Text(
                'Date and Time:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(dateTime!),
            ),
            ListTile(
              title: const Text(
                'Order Status:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                orderStatus!,
                style: TextStyle(
                  color: statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
