import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_state.dart';
import 'package:hawalayk/features/profile/presentation/widget/profile_header.dart';
import 'package:hawalayk/features/profile/presentation/widget/profile_info_section.dart';
import 'package:hawalayk/features/profile/presentation/widget/profile_logout_button.dart';
import 'package:hawalayk/features/profile/presentation/widget/profile_stat_card.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// تاب الملف الشخصي بالشريط السفلي
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().load();
  }

  Future<void> _logout() async {
    await context.read<ProfileCubit>().logout();
    if (mounted) context.go(AppRoutes.login);
  }

  void _soon() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('قريباً')));
  }

  /// "٤ حجوزات" / "حجز واحد": المفرد، الجمع (2-10)، وغير ذلك
  String _count(int n, String one, String few, String many) {
    final word = n == 1 ? one : (n <= 10 ? few : many);
    return '$n $word';
  }

  @override
  Widget build(BuildContext context) {
    // مساحة تحت المحتوى حتى ما يختفي ورا الشريط السفلي العائم (68 + 12 + هامش)
    final bottomPad = MediaQuery.of(context).padding.bottom + 68 + 12 + 24;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final user = state.user;

            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: bottomPad),
              child: Column(
                children: [
                  ProfileHeader(
                    name: user?.name ?? 'مستخدم',
                    phone: user?.phone ?? '',
                    onEdit: () => context.push(AppRoutes.editProfile),
                    onChangePhoto: _soon,
                  ),
                  Padding(
                    padding: AppSpacing.screenPadding,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: ProfileStatCard(
                                icon: Icons.event_available_rounded,
                                label: 'حجوزاتي',
                                value: _count(
                                  state.bookingsCount,
                                  'حجز',
                                  'حجوزات',
                                  'حجزاً',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ProfileStatCard(
                                icon: Icons.bookmark_rounded,
                                label: 'الأماكن المفضلة',
                                value: _count(
                                  state.favoritesCount,
                                  'مكان',
                                  'أماكن',
                                  'مكاناً',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ProfileStatCard(
                                icon: Icons.event_seat_rounded,
                                label: 'المقاعد المحجوزة',
                                value: _count(
                                  state.seatsCount,
                                  'مقعد',
                                  'مقاعد',
                                  'مقعداً',
                                ),
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.gapMd,
                        ProfileSection(
                          title: 'بيانات الحساب',
                          children: [
                            ProfileInfoTile(
                              icon: Icons.mail_outline_rounded,
                              label: 'البريد الإلكتروني',
                              value: user?.email ?? '—',
                              valueLtr: true,
                            ),
                            ProfileInfoTile(
                              icon: Icons.phone_outlined,
                              label: 'رقم الهاتف',
                              value: (user?.phone.isNotEmpty ?? false)
                                  ? user!.phone
                                  : 'غير مضاف',
                              valueLtr: user?.phone.isNotEmpty ?? false,
                            ),
                          ],
                        ),
                        AppSpacing.gapMd,
                        ProfileSection(
                          title: 'المدفوعات والحجوزات',
                          children: [
                            ProfileInfoTile(
                              icon: Icons.credit_card_rounded,
                              label: 'سجل المدفوعات والمنصات المحلية',
                              onTap: _soon,
                            ),
                            ProfileInfoTile(
                              icon: Icons.calendar_month_rounded,
                              label: 'إدارة الحجوزات النشطة',
                              onTap: _soon,
                            ),
                            ProfileInfoTile(
                              icon: Icons.notifications_none_rounded,
                              label: 'تنبيهات الحجوزات',
                              trailing: Switch(
                                value: state.notificationsEnabled,
                                activeTrackColor: AppColors.gold,
                                onChanged: (v) => context
                                    .read<ProfileCubit>()
                                    .setNotifications(v),
                              ),
                            ),
                          ],
                        ),
                        AppSpacing.gapLg,
                        ProfileLogoutButton(onPressed: _logout),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
