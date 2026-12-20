import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/corner_waves.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_cubit.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_state.dart';
import 'package:hawalayk/features/auth/presentation/widget/auth_button.dart';
import 'package:hawalayk/features/auth/presentation/widget/auth_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context
          .read<AuthCubit>()
          .register(_name.text, _email.text, _phone.text);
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
                const SnackBar(content: Text('تعذّر إنشاء الحساب')),
              );
            }
          },
          builder: (context, state) => SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(AppAssets.logo, height: 110),
                      const SizedBox(height: 12),
                      const Text(
                        'إنشاء حساب',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // const Text(
                      //   'أهلاً بك! يرجى ملء البيانات لإنشاء حسابك',
                      //   textAlign: TextAlign.center,
                      //   style: TextStyle(color: AppColors.textSecondary),
                      // ),
                      const SizedBox(height: 20),
                      AuthTextField(
                        controller: _name,
                        hint: 'الاسم الكامل',
                        icon: Icons.person_outline,
                        isEmail: false,
                        validator: (v) =>
                            (v?.trim().length ?? 0) >= 2 ? null : 'أدخل اسمك',
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        controller: _email,
                        hint: 'البريد الإلكتروني',
                        icon: Icons.email_outlined,
                        validator: (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                .hasMatch(v?.trim() ?? '')
                            ? null
                            : 'أدخل بريد صحيح',
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        controller: _phone,
                        hint: 'رقم الجوال',
                        icon: Icons.phone_outlined,
                        isEmail: false,
                        keyboardType: TextInputType.phone,
                        validator: (v) =>
                            RegExp(r'^\+?[0-9]{7,15}$').hasMatch(v?.trim() ?? '')
                                ? null
                                : 'أدخل رقم جوال صحيح',
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        controller: _password,
                        hint: 'كلمة السر',
                        icon: Icons.lock_outline,
                        isPassword: true,
                        validator: (v) => (v?.length ?? 0) >= 6
                            ? null
                            : 'كلمة السر 6 أحرف على الأقل',
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        controller: _confirm,
                        hint: 'تأكيد كلمة السر',
                        icon: Icons.lock_outline,
                        isPassword: true,
                        validator: (v) => v == _password.text
                            ? null
                            : 'كلمتا السر غير متطابقتين',
                      ),
                      const SizedBox(height: 20),
                      AuthButton(
                        label: 'إنشاء حساب',
                        isLoading: state.status == ViewStatus.loading,
                        onPressed: _submit,
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => context.pop(),
                        child: Text.rich(
                          TextSpan(
                            text: 'لديك حساب بالفعل؟ ',
                            style: AppTextStyles.body
                                .copyWith(color: AppColors.textSecondary),
                            children: const [
                              TextSpan(
                                text: 'تسجيل الدخول',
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
      ),
    );
  }
}
