import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/vaccine.dart';
import '../utils/app_strings.dart';

class VaccineScreen extends StatelessWidget {
  final DateTime dob;
  final String lang;

  const VaccineScreen({super.key, required this.dob, required this.lang});

  _VaccineStatus _getStatus(DateTime dueDate) {
    final now = DateTime.now();
    final todayOnly = DateTime(now.year, now.month, now.day);
    final dueDateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);

    if (dueDateOnly.isBefore(todayOnly)) return _VaccineStatus.overdue;
    if (dueDateOnly.isAtSameMomentAs(todayOnly)) return _VaccineStatus.dueToday;
    return _VaccineStatus.upcoming;
  }

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('dd MMM yyyy');

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.text('vaccine_schedule', lang)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vaccineSchedule.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final vaccine = vaccineSchedule[i];
          final due = vaccine.dueDate(dob);
          final status = _getStatus(due);

          Color statusColor;
          String statusLabel;
          IconData statusIcon;

          switch (status) {
            case _VaccineStatus.overdue:
              statusColor = Colors.red;
              statusLabel = AppStrings.text('overdue', lang);
              statusIcon = Icons.warning;
              break;
            case _VaccineStatus.dueToday:
              statusColor = Colors.orange;
              statusLabel = AppStrings.text('vaccine_due', lang);
              statusIcon = Icons.today;
              break;
            case _VaccineStatus.upcoming:
              statusColor = Colors.green;
              statusLabel = AppStrings.text('upcoming', lang);
              statusIcon = Icons.event_available;
              break;
          }

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            leading: CircleAvatar(
              backgroundColor: statusColor.withOpacity(0.15),
              child: Icon(Icons.vaccines, color: statusColor),
            ),
            title: Text(
              vaccine.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              '${AppStrings.text('vaccine_due', lang)}: ${formatter.format(due)}',
              style: const TextStyle(fontSize: 13),
            ),
            trailing: Chip(
              label: Text(
                statusLabel,
                style: TextStyle(color: statusColor, fontSize: 12),
              ),
              avatar: Icon(statusIcon, color: statusColor, size: 16),
              backgroundColor: statusColor.withOpacity(0.1),
              side: BorderSide(color: statusColor.withOpacity(0.3)),
            ),
          );
        },
      ),
    );
  }
}

enum _VaccineStatus { overdue, dueToday, upcoming }
