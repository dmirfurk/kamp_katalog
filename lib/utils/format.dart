// 1850.0 -> "1.850 ₺"
String formatPrice(double price) {
  final text = price.toStringAsFixed(0);
  final buffer = StringBuffer();
  for (int i = 0; i < text.length; i++) {
    if (i > 0 && (text.length - i) % 3 == 0) buffer.write('.');
    buffer.write(text[i]);
  }
  return '$buffer ₺';
}
