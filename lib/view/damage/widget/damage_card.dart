import 'package:flutter/material.dart';

class DamageCard extends StatelessWidget {
  final String? damageNumber;
  final String? damageStatus;

  const DamageCard({
    super.key,
    required this.damageNumber,
    required this.damageStatus,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (damageStatus) {
      case 'Approved':
        statusColor = Colors.green;
        break;
      case 'Rejected':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.orange;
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
                'Damage Number:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(damageNumber!),
            ),
            ListTile(
              title: const Text(
                'Damage Status:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                damageStatus!,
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
