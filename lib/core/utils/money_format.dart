/// Formats a whole-rupee amount for display.
/// Examples: 750 becomes "\u20B9750", 12500 becomes "\u20B912,500".
String formatInr(int amount) {
  final digits = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    buffer.write(digits[i]);
    final remaining = digits.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) {
      buffer.write(',');
    }
  }
  final sign = amount < 0 ? '-' : '';
  return '$sign\u20B9$buffer';
}
