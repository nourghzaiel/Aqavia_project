import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';
import 'package:hawalayk/core/widget/circle_icon_button.dart';
import 'package:hawalayk/features/favorites/presentation/manager/favorites_cubit.dart';
import 'package:hawalayk/features/places/presentation/manager/places_cubit.dart';
import 'package:hawalayk/features/places/presentation/manager/places_state.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  /// null = الكل
  PlaceType? _type;

  @override
  void initState() {
    super.initState();
    final places = context.read<PlacesCubit>();
    if (places.state.status != ViewStatus.success) places.loadPlaces();
  }

  Widget _chip(String label, PlaceType? type) {
    final selected = _type == type;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: AppColors.primary,
        backgroundColor: AppColors.background,
        checkmarkColor: AppColors.white,
        labelStyle: TextStyle(
          color: selected ? AppColors.white : AppColors.textPrimary,
        ),
        shape: const StadiumBorder(
          side: BorderSide(color: AppColors.goldLight),
        ),
        onSelected: (_) => setState(() => _type = type),
      ),
    );
  }

  Widget _header() {
    return CustomPaint(
      painter: const _WavePainter(),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 60),
          child: Row(
            children: [
              CircleIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                size: 44,
                onTap: () => context.go(AppRoutes.map),
              ),
              const Expanded(
                child: Text(
                  'المفضلة',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search_rounded, color: AppColors.white),
                onPressed: () => context.go(AppRoutes.search),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(Place place) {
    final open = place.status == PlaceStatus.open;
    return GestureDetector(
      onTap: () => context.push(AppRoutes.placeDetails(place.id)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: AppColors.goldLight),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox.square(
                    dimension: 96,
                    child: place.images.isEmpty
                        ? const Icon(Icons.restaurant_rounded)
                        : AppNetworkImage(url: place.images.first),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '★ ${place.rating}',
                        style: const TextStyle(color: AppColors.gold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        open ? 'مفتوح الآن' : 'مغلق',
                        style: TextStyle(
                          color: open ? AppColors.success : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'إزالة من المفضلة',
                  icon: const Icon(Icons.bookmark, color: AppColors.primary),
                  onPressed: () =>
                      context.read<FavoritesCubit>().toggle(place.id),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () =>
                      context.push(AppRoutes.placeMenu(place.id)),
                  child: const Text('عرض المنيو'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: () =>
                      context.push(AppRoutes.placeBooking(place.id)),
                  child: const Text('احجز الآن'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ids = context.select((FavoritesCubit c) => c.state.ids);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            Column(
          children: [
            _header(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  _chip('الكل', null),
                  _chip('مطاعم', PlaceType.restaurant),
                  _chip('مقاهي', PlaceType.cafe),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<PlacesCubit, PlacesState>(
                builder: (context, state) {
                  if (state.status == ViewStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final places = state.places
                      .where((p) =>
                          ids.contains(p.id) &&
                          (_type == null || p.type == _type))
                      .toList();
                  if (places.isEmpty) {
                    return const Center(
                      child: Text('لا توجد أماكن مفضّلة بعد'),
                    );
                  }
                  // المساحة السفلية حتى ما تتغطى البطاقات بالشريط
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
                    children: [for (final p in places) _card(p)],
                  );
                },
              ),
            ),
          ],
        ),
          ],
        ),
      ),
    );
  }
}

/// موجة عنابية متدرّجة بحافة ذهبية. [bottom] بتقلبها لأسفل الشاشة.
class _WavePainter extends CustomPainter {
  const _WavePainter({this.bottom = false});

  final bool bottom;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    if (bottom) {
      canvas.translate(0, h);
      canvas.scale(1, -1);
    }

    Path wave(double left, double middle, double right) => Path()
      ..moveTo(0, left)
      ..cubicTo(w * 0.3, middle, w * 0.7, middle, w, right);

    final edge = wave(h - 36, h + 8, h - 36);
    final fill = Path.from(edge)
      ..lineTo(w, 0)
      ..lineTo(0, 0)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ).createShader(Offset.zero & size),
    );

    final gold = Paint()
      ..style = PaintingStyle.stroke
      ..color = AppColors.gold;
    canvas.drawPath(edge, gold..strokeWidth = 5);
    canvas.drawPath(wave(h - 58, h - 4, h - 50), gold..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) => oldDelegate.bottom != bottom;
}
