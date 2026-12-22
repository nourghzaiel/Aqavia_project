import 'package:hawalayk/core/func/payment_validator.dart';

/// قواعد الدفع بشام كاش (ما في اتصال حقيقي بالمحفظة بهالنسخة).
/// رقم عملية بينتهي بـ [declinedSuffix] بيتعتبر عملية مرفوضة (لتجربة حالة الفشل)،
/// وأي رقم تاني بينجح.
abstract class PaymentRules {
  static const String declinedSuffix = '0000';

  static bool isDeclined(String transactionId) =>
      digitsOnly(transactionId).endsWith(declinedSuffix);
}
