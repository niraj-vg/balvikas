import '../models/vaccine.dart';
import 'notification_service.dart';

Future<void> scheduleVaccineNotifications({
  required DateTime dob,
  required String lang,
}) async {
  await NotificationService.cancelAll();

  for (int i = 0; i < vaccineSchedule.length; i++) {
    final vaccine = vaccineSchedule[i];
    final due = vaccine.dueDate(dob);
    final reminder = vaccine.reminderDate(dob);

    final String title = lang == 'mr' ? 'लस आठवण' : 'Vaccine Reminder';
    final String body = lang == 'mr'
        ? "${vaccine.name} लस ${due.day}/${due.month}/${due.year} रोजी आहे."
        : "${vaccine.name} is due on ${due.day}/${due.month}/${due.year}.";

    await NotificationService.scheduleNotification(
      id: i,
      title: title,
      body: body,
      scheduledDate: reminder,
    );
  }
}
