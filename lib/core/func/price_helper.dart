import 'package:hawalayk/core/util/app_constants.dart';

/// تنسيق السعر للعرض: 1500 → "1,500 ل.س"
String formatPrice(double value) {
  final isWhole = value == value.roundToDouble();
  final text = isWhole ? value.round().toString() : value.toStringAsFixed(2);
  final parts = text.split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  final number = parts.length > 1 ? '$intPart.${parts[1]}' : intPart;
  return '$number ${AppConstants.currency}';
}
