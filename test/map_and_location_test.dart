import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';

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
);

void main() {
  group('Place', () {
    test('fromJson / toJson round trip', () {
      final json = {
        'id': 7,
        'name': 'مطعم',
        'type': 'restaurant',
        'lat': 33.5,
        'lng': 36.3,
        'rating': 4,
        'images': ['a.png'],
        'isOpen': false,
        'familyFriendly': true,
      };
      final place = Place.fromJson(json);
      expect(place.id, '7');
      expect(place.isRestaurant, isTrue);
      expect(place.rating, 4.0);
      expect(place.isOpen, isFalse);
      expect(place.position, const LatLng(33.5, 36.3));
      expect(Place.fromJson(place.toJson()), place);
    });

    test('unknown type falls back to restaurant', () {
      expect(PlaceType.fromString('x'), PlaceType.restaurant);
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
