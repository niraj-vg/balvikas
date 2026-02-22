class Vaccine {
  final String name;
  final int dueMonth; // months after birth

  const Vaccine({required this.name, required this.dueMonth});

  /// Calculate exact due date from date of birth.
  /// Uses proper month arithmetic to avoid overflow.
  DateTime dueDate(DateTime dob) {
    int totalMonths = dob.month + dueMonth;
    int year = dob.year + (totalMonths - 1) ~/ 12;
    int month = ((totalMonths - 1) % 12) + 1;
    int day = dob.day;

    // Clamp day to last valid day of month
    int lastDay = DateTime(year, month + 1, 0).day;
    if (day > lastDay) day = lastDay;

    return DateTime(year, month, day);
  }

  DateTime reminderDate(DateTime dob) {
    return dueDate(dob).subtract(const Duration(days: 2));
  }
}

const List<Vaccine> vaccineSchedule = [
  Vaccine(name: "BCG",           dueMonth: 0),
  Vaccine(name: "Hepatitis B",   dueMonth: 0),
  Vaccine(name: "Pentavalent-1", dueMonth: 2),
  Vaccine(name: "Pentavalent-2", dueMonth: 3),
  Vaccine(name: "Pentavalent-3", dueMonth: 4),
  Vaccine(name: "OPV",           dueMonth: 6),
  Vaccine(name: "Measles / MR",  dueMonth: 9),
  Vaccine(name: "Vitamin A",     dueMonth: 9),
  Vaccine(name: "DPT Booster",   dueMonth: 16),
  Vaccine(name: "DPT",           dueMonth: 60),
  Vaccine(name: "TT",            dueMonth: 120),
];
