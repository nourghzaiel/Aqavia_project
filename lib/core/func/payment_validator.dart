/// التحقق من رقم عملية الدفع (شام كاش). ما في أي بيانات بتنحفظ أو بتنبعث لمكان.
/// بترجّع رسالة الخطأ أو null إذا الحقل صحيح.

const int transactionIdLength = 8;

String digitsOnly(String value) => value.replaceAll(RegExp(r'\D'), '');

String? validateTransactionId(String? value) {
  final digits = digitsOnly(value ?? '');
  if (digits.isEmpty) return 'أدخل رقم عملية الدفع';
  if (digits.length != transactionIdLength) {
    return 'رقم العملية لازم يكون $transactionIdLength أرقام';
  }
  return null;
}
