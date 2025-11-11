class Expense {
  String description;
  double amount;
  String category;
  DateTime _date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required DateTime date,
  }) : _date = date;

  int _dayOfYear() {
    final startOfYear = DateTime(_date.year, 1, 1);
    return _date.difference(startOfYear).inDays + 1;
  }

  int getWeekNumber() {
    final dayOfYear = _dayOfYear();
    return ((dayOfYear - _date.weekday + 10) / 7).floor();
  }

  int getQuarter() {
    return ((_date.month - 1) / 3).floor() + 1;
  }

  bool isWeekend() {
    return _date.weekday == DateTime.saturday ||
           _date.weekday == DateTime.sunday;
  }

  double getAmountRounded() {
    return amount.roundToDouble();
  }

  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  double projectedYearly() {
    return amount * 12;
  }

  String getFormattedAmount() {
    return 'Rp${amount.toStringAsFixed(2)}';
  }
}

void main() {
  var expense = Expense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
    date: DateTime(2025, 11, 10),
  );

  print('Deskripsi: ${expense.description}');
  print('Jumlah: ${expense.getFormattedAmount()}');
  print('Dibulatkan: Rp${expense.getAmountRounded().toStringAsFixed(2)}');
  print('Rata-rata harian (30 hari): Rp${expense.getDailyAverage(30).toStringAsFixed(2)}');
  print('Proyeksi tahunan: Rp${expense.projectedYearly().toStringAsFixed(2)}');
  print('Kuartal: ${expense.getQuarter()}');
  print('Akhir pekan? ${expense.isWeekend()}');
  print('Minggu ke: ${expense.getWeekNumber()}');
}
