import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/error_view.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/core/widget/section_title.dart';
import 'package:hawalayk/features/favorites/presentation/widget/favorite_button.dart';
import 'package:hawalayk/features/place_details/presentation/manager/place_details_cubit.dart';
import 'package:hawalayk/features/place_details/presentation/manager/place_details_state.dart';
import 'package:hawalayk/features/place_details/presentation/place_share_actions.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_actions.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_features_chips.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_gallery.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_quick_actions.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_share_card.dart';
import 'package:hawalayk/features/place_details/presentation/widget/share_location_pill.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_info_section.dart';
import 'package:hawalayk/features/place_details/presentation/widget/place_location_card.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// تفاصيل المطعم/الكافيه: الصور، الاسم، التقييم، الحالة، الخصائص، الموقع،
/// وأزرار: عرض المينيو، حجز طاولة، مشاركة الموقع.
class PlaceDetailsView extends StatefulWidget {
  const PlaceDetailsView({super.key, required this.placeId});

  final String placeId;

  @override
  State<PlaceDetailsView> createState() => _PlaceDetailsViewState();
}

class _PlaceDetailsViewState extends State<PlaceDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<PlaceDetailsCubit>().load(widget.placeId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaceDetailsCubit, PlaceDetailsState>(
      builder: (context, state) {
        switch (state.status) {
          case ViewStatus.initial:
          case ViewStatus.loading:
            return Scaffold(
              appBar: AppBar(),
              body: const LoadingView(),
            );
          case ViewStatus.failure:
            return Scaffold(
              appBar: AppBar(),
              body: ErrorView(
                message: state.errorMessage ?? 'تعذّر تحميل تفاصيل المكان',
                onRetry: () =>
                    context.read<PlaceDetailsCubit>().load(widget.placeId),
              ),
            );
          case ViewStatus.success:
            return _PlaceDetailsBody(place: state.place!);
        }
      },
    );
  }
}

class _PlaceDetailsBody extends StatelessWidget {
  const _PlaceDetailsBody({required this.place});

  final Place place;

  /// بيفتح خريطة التطبيق (جوا التطبيق) ويحدد المكان ويحرّك الكاميرا عليه
  void _showOnMap(BuildContext context, Place place) {
    context.read<MapCubit>().selectPlace(place);
    context.go(AppRoutes.map);
  }

  @override
  Widget build(BuildContext context) {
    final userLocation = context.select(
      (LocationCubit cubit) => cubit.state.userLocation,
    );
    final distanceKm = userLocation == null
        ? null
        : distanceInKm(userLocation, place.position);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  PlaceGallery(
                    images: place.images,
                    actions: [
                      FavoriteButton(placeId: place.id),
                      ShareLocationPill(
                        onTap: () => copyPlaceLink(context, place),
                      ),
                    ],
                  ),
                  // الكرت بيغطي طرف الصورة السفلي (زوايا علوية دائرية)
                  Transform.translate(
                    offset: const Offset(0, -24),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.md,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PlaceInfoSection(place: place, distanceKm: distanceKm),
                          AppSpacing.gapMd,
                          PlaceFeaturesChips(place: place),
                          AppSpacing.gapLg,
                          PlaceQuickActions(
                            onBook: () => context.push(AppRoutes.placeBooking(place.id)),
                            onMenu: () => context.push(AppRoutes.placeMenu(place.id)),
                          ),
                          AppSpacing.gapLg,
                          const SectionTitle(title: 'الموقع'),
                          AppSpacing.gapSm,
                          PlaceLocationCard(
                            place: place,
                            onShowOnMap: () => _showOnMap(context, place),
                          ),
                          AppSpacing.gapMd,
                          PlaceShareCard(
                            onShare: () => copyPlaceLink(context, place),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          PlaceActions(
            onBook: () => context.push(AppRoutes.placeBooking(place.id)),
          ),
        ],
      ),
    );
  }
}
