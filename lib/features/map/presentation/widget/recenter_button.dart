import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - زر العودة لموقع المستخدم
class RecenterButton extends StatelessWidget {
  const RecenterButton({
    super.key,
    required this.isLoading,
    required this.hasLocation,
    required this.onPressed,
  });

  final bool isLoading;
  final bool hasLocation;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.small(
      onPressed: isLoading ? null : onPressed,
      tooltip: hasLocation ? 'العودة لموقعي' : 'تحديد موقعي',
      child: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.my_location),
    );
  }
}
