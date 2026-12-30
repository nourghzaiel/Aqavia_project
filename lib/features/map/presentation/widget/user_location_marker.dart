import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - دائرة موقع المستخدم
class UserLocationMarker extends StatelessWidget {
  const UserLocationMarker({super.key});

  static const double size = 20;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
      ),
    );
  }
}
