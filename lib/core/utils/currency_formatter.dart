/// Formats numeric amounts with thousands separators (e.g. 20000 -> "20,000"),
/// matching the amount formatting used across the design (balances,
/// loan amounts, payments).
abstract class CurrencyFormatter {
  CurrencyFormatter._();

  static String format(double value) {
    final parts = value.toStringAsFixed(2).split('.');
    final whole = parts[0];
    final decimal = parts[1];
    final buffer = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final remaining = whole.length - i;
      if (i != 0 && remaining % 3 == 0) buffer.write(',');
      buffer.write(whole[i]);
    }
    return decimal == '00' ? buffer.toString() : '${buffer.toString()}.$decimal';
  }
}
