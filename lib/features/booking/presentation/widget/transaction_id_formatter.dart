import 'package:flutter/services.dart';

import 'package:hawalayk/core/func/payment_validator.dart';

/// أرقام فقط، 8 أرقام كحد أقصى، وبتتنسّق "0000 0000".
class TransactionIdFormatter extends TextInputFormatter {
  const TransactionIdFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = digitsOnly(newValue.text);
    if (digits.length > transactionIdLength) {
      digits = digits.substring(0, transactionIdLength);
    }
    final text = digits.length > 4
        ? '${digits.substring(0, 4)} ${digits.substring(4)}'
        : digits;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
