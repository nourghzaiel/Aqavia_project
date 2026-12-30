import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_state.dart';
import 'package:hawalayk/features/filters/presentation/widget/filter_button.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/location_state.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_state.dart';
import 'package:hawalayk/features/map/presentation/widget/map_attribution.dart';
import 'package:hawalayk/features/map/presentation/widget/map_legend.dart';
import 'package:hawalayk/features/map/presentation/widget/map_place_preview_card.dart';
import 'package:hawalayk/features/map/presentation/widget/map_status_banner.dart';
import 'package:hawalayk/features/map/presentation/widget/place_markers_layer.dart';
import 'package:hawalayk/features/map/presentation/widget/recenter_button.dart';
import 'package:hawalayk/features/map/presentation/widget/user_location_marker.dart';
import 'package:hawalayk/features/places/presentation/manager/places_cubit.dart';
import 'package:hawalayk/features/places/presentation/manager/places_state.dart';
import 'package:hawalayk/features/search/presentation/view/search_view.dart';
import 'package:hawalayk/features/search/presentation/widget/search_results_panel.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';
import 'package:hawalayk/features/route_navigation/presentation/widget/route_info_card.dart';
import 'package:hawalayk/features/route_navigation/presentation/widget/route_polyline_layer.dart';
import 'package:hawalayk/features/route_navigation/presentation/widget/route_start_button.dart';
import 'package:hawalayk/features/route_navigation/presentation/widget/route_status_banner.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// تاب الخريطة بالشريط السفلي: خريطة OSM تفاعلية بتعرض موقع المستخدم
/// والمطاعم والكافيهات (Markers مميزة)، وكرت للمكان المحدد بيفتح صفحة التفاصيل.
///
/// الفلاتر (FiltersCubit) مطبّقة على الـ Markers + زر الفلتر أعلى الخريطة.
/// العضو 3: المسار مضاف هون (RoutePolylineLayer + بانر + كرت المعلومات + زر ابدأ المسار).
class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  late final AnimationController _cameraAnimation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );

  /// أقل تكبير نوصل إلو لما نركّز على مكان
  static const double _focusZoom = 15;

  bool _mapReady = false;
  CameraCommand? _pendingCommand;

  // بيانات الأنيميشن الحالي
  LatLng _fromCenter = AppConstants.defaultCenter;
  LatLng _toCenter = AppConstants.defaultCenter;
  double _fromZoom = AppConstants.defaultZoom;
  double _toZoom = AppConstants.defaultZoom;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _cameraAnimation.addListener(_onCameraTick);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // تحميل الأماكن (من العضو 4) وطلب الموقع أول ما تنفتح الخريطة
      final places = context.read<PlacesCubit>();
      if (places.state.status == ViewStatus.initial) places.loadPlaces();
      final location = context.read<LocationCubit>();
      if (location.state.status == ViewStatus.initial) {
        location.fetchLocation();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cameraAnimation.dispose();
    _mapController.dispose();
    super.dispose();
  }

  /// لما يرجع المستخدم من إعدادات الجهاز وكان في مشكلة بالموقع، منعيد المحاولة تلقائياً
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !mounted) return;
    final location = context.read<LocationCubit>();
    if (location.state.hasIssue) location.fetchLocation();
  }

  // ---------------------------------------------------------------------------
  // الكاميرا
  // ---------------------------------------------------------------------------

  void _onMapReady() {
    _mapReady = true;
    context.read<MapCubit>().onMapReady();
    final pending = _pendingCommand;
    if (pending != null) {
      _pendingCommand = null;
      _animateTo(pending);
    }
  }

  void _handleCameraCommand(CameraCommand command) {
    if (!_mapReady) {
      _pendingCommand = command; // بنطبقو أول ما تجهز الخريطة
      return;
    }
    _animateTo(command);
  }

  void _animateTo(CameraCommand command) {
    final camera = _mapController.camera;
    _fromCenter = camera.center;
    _fromZoom = camera.zoom;
    _toCenter = command.center;
    _toZoom = (command.zoom ?? math.max(camera.zoom, _focusZoom))
        .clamp(AppConstants.minZoom, AppConstants.maxZoom)
        .toDouble();
    _cameraAnimation
      ..stop()
      ..forward(from: 0);
  }

  void _onCameraTick() {
    final t = Curves.easeInOut.transform(_cameraAnimation.value);
    _mapController.move(
      LatLng(
        lerpDouble(_fromCenter.latitude, _toCenter.latitude, t)!,
        lerpDouble(_fromCenter.longitude, _toCenter.longitude, t)!,
      ),
      lerpDouble(_fromZoom, _toZoom, t)!,
    );
  }

  /// العضو 3: لما يجهز مسار جديد منعمل zoom ليظهر كلو على الشاشة
  /// (padding من تحت أكبر عشان الكروت يلي أسفل الخريطة ما تغطي المسار)
  void _fitRoute(RouteInfo route) {
    if (!_mapReady || route.points.length < 2) return;
    _cameraAnimation.stop();
    _mapController.fitCamera(
      CameraFit.coordinates(
        coordinates: route.points,
        padding: const EdgeInsets.fromLTRB(40, 150, 40, 300),
        maxZoom: 17,
      ),
    );
  }

  /// العضو 3: بنحرّك الكاميرا بس إذا المستخدم طلع من الجزء الظاهر من الخريطة
  /// (هيك ما منزعج المستخدم إذا عم يحرّك الخريطة بإيدو)
  void _followUser(LatLng position) {
    if (!_mapReady) return;
    final camera = _mapController.camera;
    if (camera.visibleBounds.contains(position)) return;
    _cameraAnimation.stop();
    _mapController.move(position, camera.zoom);
  }

  // ---------------------------------------------------------------------------
  // الأفعال
  // ---------------------------------------------------------------------------

  /// زر "موقعي": بنرجع للموقع المعروف فوراً وبنحدّثو بالخلفية
  /// (أو بنحاول نحدده وبيتحرك لإلو لما يجهز، وبيطلب الصلاحية إذا لازم).
  void _onRecenter() {
    final location = context.read<LocationCubit>();
    final current = location.state.userLocation;
    if (current != null) context.read<MapCubit>().recenterOn(current);
    location.fetchLocation();
  }

  void _openDetails(Place place) {
    context.push(AppRoutes.placeDetails(place.id));
  }

  // ---------------------------------------------------------------------------
  // الواجهة
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final mapState = context.watch<MapCubit>().state;
    final locationState = context.watch<LocationCubit>().state;
    final placesState = context.watch<PlacesCubit>().state;
    final filter = context.watch<FiltersCubit>().state.filter;

    // الأماكن الظاهرة = كل الأماكن بعد تطبيق الفلاتر (فلتر المسافة بيحتاج موقع المستخدم)
    final visiblePlaces = filter.apply(
      placesState.places,
      userLocation: locationState.userLocation,
    );

    return MultiBlocListener(
      listeners: [
        // أوامر الكاميرا من الـ MapCubit
        BlocListener<MapCubit, MapState>(
          listenWhen: (prev, curr) =>
              curr.cameraCommand != null &&
              prev.cameraCommand != curr.cameraCommand,
          listener: (_, state) => _handleCameraCommand(state.cameraCommand!),
        ),
        // إذا المكان المحدد ما عاد يطابق الفلاتر الجديدة منلغي التحديد
        BlocListener<FiltersCubit, FiltersState>(
          listenWhen: (prev, curr) => prev.filter != curr.filter,
          listener: (context, state) {
            final selected = context.read<MapCubit>().state.selectedPlace;
            final user = context.read<LocationCubit>().state.userLocation;
            if (selected != null &&
                !state.filter.matches(selected, userLocation: user)) {
              context.read<MapCubit>().clearSelection();
            }
          },
        ),
        // العضو 3: أول ما يبدأ مسار جديد منكبّر الكاميرا ليظهر كلو
        // (fitTick بيزيد بس عند بداية مسار، فما بتتحرك الكاميرا مع كل خطوة)
        BlocListener<RouteCubit, RouteState>(
          listenWhen: (prev, curr) =>
              curr.route != null && prev.fitTick != curr.fitTick,
          listener: (_, state) => _fitRoute(state.route!),
        ),
        // العضو 3: إذا المستخدم تحرك وطلع من حدود الشاشة منلحقو
        BlocListener<RouteCubit, RouteState>(
          listenWhen: (prev, curr) =>
              curr.livePosition != null &&
              prev.livePosition != curr.livePosition,
          listener: (_, state) => _followUser(state.livePosition!),
        ),
        // أول ما يتحدد موقع المستخدم (أو يتغير) منروح عليه
        BlocListener<LocationCubit, LocationState>(
          listenWhen: (prev, curr) =>
              curr.userLocation != null &&
              prev.userLocation != curr.userLocation,
          listener: (context, state) =>
              context.read<MapCubit>().recenterOn(state.userLocation!),
        ),
      ],
      child: Material(
        color: AppColors.background,
        child: Stack(
          children: [
            _buildMap(mapState, locationState, visiblePlaces),
            if (!mapState.isReady)
              const ColoredBox(
                color: AppColors.background,
                child: LoadingView(),
              ),
            _buildTopOverlay(
              mapState,
              locationState,
              placesState,
              visiblePlaces,
            ),
            _buildBottomOverlay(mapState, locationState),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(
    MapState mapState,
    LocationState locationState,
    List<Place> visiblePlaces,
  ) {
    // العضو 3: أثناء وجود مسار المؤشر بيتبع الموقع المباشر
    final liveLocation = context.watch<RouteCubit>().state.livePosition;
    final userLocation = liveLocation ?? locationState.userLocation;

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: userLocation ?? AppConstants.defaultCenter,
        initialZoom: AppConstants.defaultZoom,
        minZoom: AppConstants.minZoom,
        maxZoom: AppConstants.maxZoom,
        backgroundColor: AppColors.surface,
        // تحريك + تكبير بالأصابع/السكرول/الدبل تاب، بدون تدوير (بيحافظ على اتجاه الشمال)
        interactionOptions: InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onMapReady: _onMapReady,
        // ضغطة على مكان فاضي = إلغاء التحديد
        onTap: (_, __) => context.read<MapCubit>().clearSelection(),
      ),
      children: [
        TileLayer(
          // تغيير الـ key بيعيد تحميل كل الـ tiles (زر إعادة المحاولة)
          key: ValueKey('tiles-${mapState.tilesReloadKey}'),
          urlTemplate: AppConstants.osmTileUrl,
          userAgentPackageName: AppConstants.userAgentPackageName,
          maxNativeZoom: 19,
          errorTileCallback: (tile, error, stackTrace) =>
              context.read<MapCubit>().onTileError(),
        ),
        // العضو 3: مسار الوصول (تحت موقع المستخدم والدبابيس)
        const RoutePolylineLayer(),
        // موقع المستخدم (تحت دبابيس الأماكن)
        if (userLocation != null)
          MarkerLayer(
            markers: [
              Marker(
                point: userLocation,
                width: UserLocationMarker.size,
                height: UserLocationMarker.size,
                child: const UserLocationMarker(),
              ),
            ],
          ),
        // المطاعم والكافيهات
        PlaceMarkersLayer(
          places: visiblePlaces,
          selectedPlaceId: mapState.selectedPlace?.id,
          onPlaceTap: context.read<MapCubit>().selectPlace,
        ),
      ],
    );
  }

  Widget _buildTopOverlay(
    MapState mapState,
    LocationState locationState,
    PlacesState placesState,
    List<Place> visiblePlaces,
  ) {
    final location = context.read<LocationCubit>();
    final banners = <Widget>[];

    if (mapState.tilesFailed) {
      banners.add(
        MapStatusBanner(
          icon: Icons.wifi_off_rounded,
          message: 'تعذّر تحميل الخريطة، تأكد من اتصالك بالإنترنت',
          actionLabel: 'إعادة المحاولة',
          onAction: context.read<MapCubit>().reloadTiles,
        ),
      );
    }

    if (locationState.hasIssue) {
      final needsSettings =
          locationState.issue == LocationIssue.serviceDisabled ||
          locationState.issue == LocationIssue.permissionDeniedForever;
      banners.add(
        MapStatusBanner(
          icon: Icons.location_off_rounded,
          message: locationState.message ?? 'تعذّر تحديد موقعك',
          actionLabel: needsSettings ? 'فتح الإعدادات' : 'إعادة المحاولة',
          onAction: needsSettings
              ? location.openSettings
              : location.fetchLocation,
          onClose: location.dismissIssue,
        ),
      );
    }

    if (placesState.status == ViewStatus.failure) {
      banners.add(
        MapStatusBanner(
          icon: Icons.error_outline_rounded,
          message: placesState.errorMessage ?? 'تعذّر تحميل الأماكن',
          actionLabel: 'إعادة المحاولة',
          onAction: context.read<PlacesCubit>().loadPlaces,
        ),
      );
    } else if (placesState.status == ViewStatus.loading) {
      banners.add(
        const MapStatusBanner(
          icon: Icons.hourglass_top_rounded,
          message: 'جاري تحميل الأماكن...',
        ),
      );
    } else if (placesState.status == ViewStatus.success &&
        placesState.places.isEmpty) {
      banners.add(
        const MapStatusBanner(
          icon: Icons.search_off_rounded,
          message: 'ما في مطاعم أو كافيهات لعرضها حالياً',
        ),
      );
    }

    // العضو 3: بانر المسار (تحميل / خطأ / لا إنترنت / لا يوجد مسار)
    final routeState = context.watch<RouteCubit>().state;
    if (routeState.isLoading || routeState.hasFailure) {
      banners.add(const RouteStatusBanner());
    }

    // في أماكن بس الفلاتر شالتها كلها
    if (placesState.status == ViewStatus.success &&
        placesState.places.isNotEmpty &&
        visiblePlaces.isEmpty) {
      banners.add(
        MapStatusBanner(
          icon: Icons.filter_alt_off_rounded,
          message: 'ما في أماكن مطابقة للفلاتر المختارة',
          actionLabel: 'مسح الفلاتر',
          onAction: context.read<FiltersCubit>().clearFilters,
        ),
      );
    }
    final isSearchResultsVisible = context
        .watch<SearchCubit>()
        .state
        .query
        .isNotEmpty;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // أولاً: البحث والفلاتر
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SearchView(
                      showResults: false,
                      onPlaceSelected: context.read<MapCubit>().selectPlace,
                    ),
                  ),
                  AppSpacing.gapSm,
                  const FilterButton(),
                ],
              ),

              AppSpacing.gapSm,

              // ثانياً: مفتاح الخريطة تحت حقل البحث
              if (!isSearchResultsVisible) ...[
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: MapLegend(),
                ),
                AppSpacing.gapSm,
              ],

              // ثالثاً: نتائج البحث
              SearchResultsPanel(
                onPlaceSelected: context.read<MapCubit>().selectPlace,
              ),

              for (final banner in banners) ...[AppSpacing.gapSm, banner],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomOverlay(MapState mapState, LocationState locationState) {
    final selected = mapState.selectedPlace;
    final user = locationState.userLocation;
    final routeState = context.watch<RouteCubit>().state;

    // Scaffold الشل (extendBody) بيضيف ارتفاع الشريط السفلي لـ padding.bottom
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final isSearchResultsVisible = context
        .watch<SearchCubit>()
        .state
        .query
        .isNotEmpty;
    return Positioned(
      left: AppSpacing.md,
      right: AppSpacing.md,
      bottom: bottomInset + AppSpacing.sm,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // زر ابدأ المسار (العضو 3) بجنب زر موقعي
          Row(
            children: [
              if (selected != null &&
                  !routeState.isRoutingTo(selected) &&
                  !isSearchResultsVisible)
                RouteStartButton(place: selected),
              const Spacer(),
              RecenterButton(
                isLoading: locationState.isLocating,
                hasLocation: locationState.hasLocation,
                onPressed: _onRecenter,
              ),
            ],
          ),
          AppSpacing.gapSm,
          // كرت معلومات الرحلة (بيظهر بس إذا في مسار جاهز)
          if (routeState.hasRoute) ...[const RouteInfoCard(), AppSpacing.gapSm],
          if (selected != null) ...[
            MapPlacePreviewCard(
              place: selected,
              distanceKm: user == null
                  ? null
                  : distanceInKm(user, selected.position),
              onClose: context.read<MapCubit>().clearSelection,
              onOpenDetails: () => _openDetails(selected),
            ),
            AppSpacing.gapSm,
          ],
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: MapAttribution(),
          ),
        ],
      ),
    );
  }
}
