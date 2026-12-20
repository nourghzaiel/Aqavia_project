import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/corner_waves.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_cubit.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_state.dart';
import 'package:hawalayk/features/auth/presentation/widget/auth_button.dart';
import 'package:hawalayk/features/auth/presentation/widget/auth_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(_email.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CornerWaves(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state.status == ViewStatus.success) context.go(AppRoutes.map);
            if (state.status == ViewStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تعذّر تسجيل الدخول')),
              );
            }
          },
          builder: (context, state) => Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(AppAssets.logo, height: 180),
                    const SizedBox(height: 32),
                    AuthTextField(
                      controller: _email,
                      hint: 'البريد الإلكتروني',
                      icon: Icons.email_outlined,
                      validator: (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(v?.trim() ?? '')
                          ? null
                          : 'أدخل بريد صحيح',
                    ),
                    const SizedBox(height: 16),
                    AuthTextField(
                      controller: _password,
                      hint: 'كلمة السر',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      validator: (v) => (v?.length ?? 0) >= 6
                          ? null
                          : 'كلمة السر 6 أحرف على الأقل',
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton(
                        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('قريباً')),
                        ),
                        child: const Text(
                          'نسيت كلمة السر؟',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    AuthButton(
                      label: 'تسجيل الدخول',
                      isLoading: state.status == ViewStatus.loading,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => context.push(AppRoutes.register),
                      child: const Text.rich(
                        TextSpan(
                          text: 'ما عندك حساب؟ ',
                          style: TextStyle(color: AppColors.textSecondary),
                          children: [
                            TextSpan(
                              text: 'أنشئ حساب',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
