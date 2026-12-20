import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/util/app_routes.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - تصميم شاشة Login + Validation + رسائل الخطأ والنجاح
/// - رابط "إنشاء حساب" → AppRoutes.register
/// - ⚠️ احذفوا زر "دخول مؤقت" لما تنفذوا الدخول الحقيقي
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('TODO: تسجيل الدخول'),
            const SizedBox(height: 16),
            // مؤقت: ليقدر باقي الفريق يشتغل على شاشاتو قبل ما يخلص الـ Auth
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.map),
              child: const Text('دخول مؤقت'),
            ),
            TextButton(
              onPressed: () => context.push(AppRoutes.register),
              child: const Text('إنشاء حساب'),
            ),
          ],
        ),
      ),
    );
  }
}
