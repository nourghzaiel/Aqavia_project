import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';
import 'package:hawalayk/features/profile/presentation/widget/edit_profile_field.dart';
import 'package:hawalayk/features/profile/presentation/widget/edit_profile_header.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
///
/// تعديل الاسم والإيميل والهاتف والصورة. الصورة المختارة بتنحفظ بس لما تكبس "حفظ".
/// (كلمة السر ما موجودة: التطبيق ما بيخزّن كلمات سر بالنسخة التجريبية.)
class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;

  /// الصورة المختارة ولسا ما انحفظت
  String? _pickedAvatar;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileCubit>().state.user;
    _name = TextEditingController(text: user?.name ?? '');
    _email = TextEditingController(text: user?.email ?? '');
    _phone = TextEditingController(text: user?.phone ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (picked == null || !mounted) return;
      setState(() => _pickedAvatar = picked.path);
    } catch (_) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('تعذّر اختيار الصورة')));
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<ProfileCubit>();
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);

    try {
      await cubit.updateProfile(
        name: _name.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
      );
      final picked = _pickedAvatar;
      if (picked != null) await cubit.changeAvatar(picked);

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('تم حفظ التعديلات')));
      router.pop();
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('تعذّر حفظ التعديلات')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final savedAvatar = context.watch<ProfileCubit>().state.avatarPath;
    // مساحة تحت المحتوى حتى ما يختفي ورا الشريط السفلي العائم
    final bottomPad = MediaQuery.of(context).padding.bottom + 68 + 12 + 24;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: IgnorePointer(child: EditProfileBottomWave()),
            ),
            SingleChildScrollView(
              padding: EdgeInsets.only(bottom: bottomPad),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    EditProfileHeader(
                      name: _name.text,
                      imagePath: _pickedAvatar ?? savedAvatar,
                      onChangePhoto: _pickAvatar,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 24),
                          EditProfileField(
                            controller: _name,
                            label: 'الاسم الكامل',
                            icon: Icons.person_outline_rounded,
                            validator: (v) =>
                                (v?.trim().length ?? 0) >= 2 ? null : 'أدخل اسمك',
                          ),
                          const SizedBox(height: 12),
                          EditProfileField(
                            controller: _email,
                            label: 'البريد الإلكتروني',
                            icon: Icons.mail_outline_rounded,
                            ltr: true,
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) =>
                                RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                        .hasMatch(v?.trim() ?? '')
                                    ? null
                                    : 'أدخل بريد صحيح',
                          ),
                          const SizedBox(height: 12),
                          EditProfileField(
                            controller: _phone,
                            label: 'رقم الهاتف',
                            icon: Icons.phone_outlined,
                            ltr: true,
                            keyboardType: TextInputType.phone,
                            validator: (v) {
                              final t = v?.trim() ?? '';
                              if (t.isEmpty) return null; // الهاتف اختياري
                              return RegExp(r'^\+?[0-9]{7,15}$').hasMatch(t)
                                  ? null
                                  : 'أدخل رقم جوال صحيح';
                            },
                          ),
                          const SizedBox(height: 28),
                          PrimaryButton(
                            label: 'حفظ التعديلات',
                            isLoading: _saving,
                            onPressed: _save,
                          ),
                          const SizedBox(height: 4),
                          TextButton(
                            onPressed: _saving ? null : () => context.pop(),
                            child: Text(
                              'إلغاء',
                              style: AppTextStyles.title
                                  .copyWith(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
