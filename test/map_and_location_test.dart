import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/filters/data/model/place_filter.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

class _FakeLocationRepository implements LocationRepository {
  _FakeLocationRepository(this.result);

  Result<LatLng> result;
  int appSettingsCalls = 0;
  int locationSettingsCalls = 0;

  @override
  Future<Result<LatLng>> getCurrentLocation() async => result;

  @override
  Future<void> openAppSettings() async => appSettingsCalls++;

  @override
  Future<void> openLocationSettings() async => locationSettingsCalls++;
}

const _cafe = Place(
  id: '1',
  name: 'كافيه تجريبي',
  type: PlaceType.cafe,
  lat: 33.51,
  lng: 36.27,
  rating: 4.5,
  description: '',
  images: [],
  status: PlaceStatus.open,
);

const _restaurantClosed = Place(
  id: '2',
  name: 'مطعم تجريبي',
  type: PlaceType.restaurant,
  lat: 33.52,
  lng: 36.28,
  rating: 4,
  description: '',
  images: [],
  status: PlaceStatus.closed,
);

const _far = Place(
  id: '3',
  name: 'مكان بعيد',
  type: PlaceType.restaurant,
  lat: 33.61,
  lng: 36.27,
  rating: 4,
  description: '',
  images: [],
  status: PlaceStatus.open,
);

void main() {
  group('Place map extension', () {
    test('position / isCafe / isOpen / typeLabel', () {
      expect(_cafe.position, const LatLng(33.51, 36.27));
      expect(_cafe.isCafe, isTrue);
      expect(_cafe.isOpen, isTrue);
      expect(_cafe.typeLabel, 'كافيه');
      expect(_restaurantClosed.isCafe, isFalse);
      expect(_restaurantClosed.isOpen, isFalse);
      expect(_restaurantClosed.typeLabel, 'مطعم');
    });
  });

  group('PlaceFilter distance', () {
    const user = LatLng(33.51, 36.27);

    test('keeps only places within the max distance', () {
      const filter = PlaceFilter(maxDistanceKm: 1);
      expect(filter.matches(_cafe, userLocation: user), isTrue); // 0 كم
      expect(filter.matches(_far, userLocation: user), isFalse); // ~11 كم
    });

    test('is ignored when the user location is unknown', () {
      const filter = PlaceFilter(maxDistanceKm: 1);
      expect(filter.matches(_far), isTrue);
    });

    test('counts as an active filter and can be cleared', () {
      const filter = PlaceFilter(maxDistanceKm: 2);
      expect(filter.activeCount, 1);
      expect(filter.copyWith(clearMaxDistance: true).maxDistanceKm, isNull);
      expect(filter.copyWith(minRating: 4).maxDistanceKm, 2);
    });

    test('apply filters the list', () {
      const filter = PlaceFilter(maxDistanceKm: 1);
      expect(filter.apply([_cafe, _far], userLocation: user), [_cafe]);
    });
  });

  group('MapCubit', () {
    test('selectPlace selects and emits a camera command; clear resets', () {
      final cubit = MapCubit();
      cubit.selectPlace(_cafe);
      expect(cubit.state.selectedPlace, _cafe);
      expect(cubit.state.cameraCommand?.center, _cafe.position);

      cubit.clearSelection();
      expect(cubit.state.selectedPlace, isNull);
      // أمر الكاميرا ما بينمسح
      expect(cubit.state.cameraCommand, isNotNull);
    });

    test('each camera command has a new id', () {
      final cubit = MapCubit();
      cubit.recenterOn(const LatLng(1, 1));
      final first = cubit.state.cameraCommand!.id;
      cubit.recenterOn(const LatLng(1, 1));
      expect(cubit.state.cameraCommand!.id, isNot(first));
      expect(cubit.state.cameraCommand!.zoom, MapCubit.userZoom);
    });

    test('tiles fail only after repeated errors, reload clears it', () {
      final cubit = MapCubit();
      cubit.onTileError();
      cubit.onTileError();
      expect(cubit.state.tilesFailed, isFalse);
      cubit.onTileError();
      expect(cubit.state.tilesFailed, isTrue);

      cubit.reloadTiles();
      expect(cubit.state.tilesFailed, isFalse);
      expect(cubit.state.tilesReloadKey, 1);
    });

    test('onMapReady marks the map as ready', () {
      final cubit = MapCubit();
      expect(cubit.state.isReady, isFalse);
      cubit.onMapReady();
      expect(cubit.state.isReady, isTrue);
    });
  });

  group('LocationCubit', () {
    test('success stores the user location', () async {
      final repo = _FakeLocationRepository(const Success(LatLng(33.5, 36.2)));
      final cubit = LocationCubit(repo);
      await cubit.fetchLocation();
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.userLocation, const LatLng(33.5, 36.2));
      expect(cubit.state.hasIssue, isFalse);
    });

    test('permission denied forever -> issue + message, opens app settings',
        () async {
      final repo = _FakeLocationRepository(
        const Failed(LocationFailures.permissionDeniedForever),
      );
      final cubit = LocationCubit(repo);
      await cubit.fetchLocation();
      expect(cubit.state.status, ViewStatus.failure);
      expect(cubit.state.issue, LocationIssue.permissionDeniedForever);
      expect(cubit.state.message, isNotEmpty);

      await cubit.openSettings();
      expect(repo.appSettingsCalls, 1);
      expect(repo.locationSettingsCalls, 0);
    });

    test('service disabled opens location settings', () async {
      final repo =
          _FakeLocationRepository(const Failed(LocationFailures.serviceDisabled));
      final cubit = LocationCubit(repo);
      await cubit.fetchLocation();
      await cubit.openSettings();
      expect(repo.locationSettingsCalls, 1);
    });

    test('keeps the last known location when a later fetch fails', () async {
      final repo = _FakeLocationRepository(const Success(LatLng(1, 2)));
      final cubit = LocationCubit(repo);
      await cubit.fetchLocation();

      repo.result = const Failed(LocationFailures.unavailable);
      await cubit.fetchLocation();
      expect(cubit.state.userLocation, const LatLng(1, 2));
      expect(cubit.state.issue, LocationIssue.unavailable);

      cubit.dismissIssue();
      expect(cubit.state.hasIssue, isFalse);
    });
  });
}
