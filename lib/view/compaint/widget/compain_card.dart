import 'package:flutter/material.dart';

class ComplaintCard extends StatelessWidget {
  final String? complaintNumber;
  final String? dateTime;
  final String? complaintStatus;

  const ComplaintCard({
    super.key,
    required this.complaintNumber,
    required this.dateTime,
    required this.complaintStatus,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (complaintStatus) {
      case 'In Progress':
        statusColor = Colors.orange;
        break;
      case 'Solved':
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
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: const Text(
                'Complaint Number:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(complaintNumber!),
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
                'Complaint Status:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                complaintStatus!,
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
