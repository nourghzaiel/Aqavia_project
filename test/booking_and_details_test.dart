import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/func/place_link_helper.dart';
import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/model/user.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/booking/data/RepositoryImplementation/bookings_repository_impl.dart';
import 'package:hawalayk/features/booking/data/data_source/bookings_local_data_source.dart';
import 'package:hawalayk/features/booking/data/model/booking_draft.dart';
import 'package:hawalayk/features/booking/data/model/booking_slots.dart';
import 'package:hawalayk/features/booking/data/model/payment_rules.dart';
import 'package:hawalayk/core/func/payment_validator.dart';
import 'package:hawalayk/features/onboarding/data/RepositoryImplementation/onboarding_repository_impl.dart';
import 'package:hawalayk/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:hawalayk/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:hawalayk/features/splash/presentation/manager/splash_cubit.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_confirmation_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_state.dart';
import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'package:hawalayk/features/menu/presentation/manager/menu_cubit.dart';
import 'package:hawalayk/features/place_details/presentation/manager/place_details_cubit.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';

// ---------------------------------------------------------------- Fakes

const _place = Place(
  id: '1',
  name: 'مطعم تجريبي',
  type: PlaceType.restaurant,
  lat: 33.51,
  lng: 36.27,
  rating: 4.5,
  description: 'وصف',
  images: ['https://example.com/a.jpg'],
  status: PlaceStatus.open,
);

const _user = User(id: 'u1', name: 'سارة', email: 's@x.com', phone: '');

MenuItem _item(String id, String category, {String placeId = '1'}) => MenuItem(
  id: id,
  placeId: placeId,
  name: 'صنف $id',
  description: '',
  price: 100,
  category: category,
  imageUrl: '',
);

class _FakePlacesRepository implements PlacesRepository {
  _FakePlacesRepository({this.places = const [_place], this.menu = const []});

  final List<Place> places;
  final List<MenuItem> menu;

  @override
  Future<Result<List<Place>>> getPlaces() async => Success(places);

  @override
  Future<Result<Place>> getPlaceById(String id) async {
    for (final p in places) {
      if (p.id == id) return Success(p);
    }
    return const Failed(CacheFailure('تعذّر العثور على المكان'));
  }

  @override
  Future<Result<List<MenuItem>>> getMenu(String placeId) async =>
      Success(menu.where((i) => i.placeId == placeId).toList());

  @override
  Future<Result<List<Place>>> searchPlaces(String query) async =>
      Success(places);
}

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository(this.user);

  User? user;

  @override
  User? getCurrentUser() => user;

  @override
  Future<User> login(String email) => throw UnimplementedError();

  @override
  Future<User> register(String name, String email, String phone) =>
      throw UnimplementedError();

  @override
  bool isLoggedIn() => user != null;

  @override
  Future<void> logout() async => user = null;

  @override
  Future<User> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) => throw UnimplementedError();

  @override
  String? getAvatarPath() => null;

  @override
  Future<String> setAvatar(String sourcePath) => throw UnimplementedError();
}

class _FakeFavoritesRepository implements FavoritesRepository {
  @override
  List<String> getFavoriteIds() => const ['1', '2'];

  @override
  Future<List<String>> toggle(String placeId) async {
    final ids = getFavoriteIds().toList();

    if (ids.contains(placeId)) {
      ids.remove(placeId);
    } else {
      ids.add(placeId);
    }

    return ids;
  }
}

Future<BookingsRepositoryImpl> _bookingsRepo([
  Map<String, Object> initial = const {},
]) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  return BookingsRepositoryImpl(BookingsLocalDataSourceImpl(prefs));
}

Booking _booking({
  String id = 'b1',
  String userId = 'u1',
  DateTime? date,
  String time = '19:00',
  int guests = 2,
  DateTime? createdAt,
  BookingStatus status = BookingStatus.confirmed,
}) => Booking(
  id: id,
  userId: userId,
  placeId: '1',
  placeName: 'مطعم تجريبي',
  placeImage: '',
  date: date ?? DateTime(2099, 1, 1),
  time: time,
  guests: guests,
  depositAmount: guests * AppConstants.depositPerGuest,
  createdAt: createdAt ?? DateTime(2026, 12, 20, 12),
  status: status,
);

Future<void> _settle() => Future<void>.delayed(Duration.zero);

// ---------------------------------------------------------------- Tests

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Formatting helpers', () {
    test('formatTime12', () {
      expect(formatTime12('19:00'), '7:00 م');
      expect(formatTime12('12:00'), '12:00 م');
      expect(formatTime12('00:30'), '12:30 ص');
      expect(formatTime12('09:05'), '9:05 ص');
      expect(formatTime12('bad'), 'bad');
    });

    test('formatDate (25 Dec 2026 is a Friday)', () {
      expect(formatDate(DateTime(2026, 12, 25)), 'الجمعة 25 كانون الأول 2026');
    });

    test('formatPrice', () {
      expect(formatPrice(100), '100 ${AppConstants.currency}');
      expect(formatPrice(1500), '1,500 ${AppConstants.currency}');
      expect(formatPrice(1234567), '1,234,567 ${AppConstants.currency}');
      expect(formatPrice(12.5), '12.50 ${AppConstants.currency}');
    });

    test('placeMapsUrl / placeShareText', () {
      expect(
        placeMapsUrl(33.5, 36.2),
        'https://www.google.com/maps/search/?api=1&query=33.5,36.2',
      );
      expect(placeShareText('X', 33.5, 36.2), startsWith('X\n'));
    });
  });

  group('Booking model', () {
    test('toJson / fromJson round trip', () {
      final booking = _booking(date: DateTime(2026, 12, 25));
      expect(Booking.fromJson(booking.toJson()), booking);
    });

    test('isActiveAt: confirmed & in the future only', () {
      final now = DateTime(2026, 12, 20, 12);
      expect(_booking(date: DateTime(2026, 12, 20)).isActiveAt(now), isTrue);
      expect(
        _booking(date: DateTime(2026, 12, 20), time: '11:00').isActiveAt(now),
        isFalse,
      );
      expect(
        _booking(status: BookingStatus.cancelled).isActiveAt(now),
        isFalse,
      );
    });

    test('reference uses the id tail', () {
      expect(_booking(id: '1234567890').reference, 'HW-567890');
      expect(_booking(id: 'ab').reference, 'HW-AB');
    });
  });

  group('BookingSlots', () {
    test('all = 12:00 .. 23:00 every hour', () {
      final all = BookingSlots.all;
      expect(all.length, 12);
      expect(all.first, '12:00');
      expect(all.last, '23:00');
    });

    test('upcomingDays starts today and has the configured length', () {
      final days = BookingSlots.upcomingDays(DateTime(2026, 12, 20, 18));
      expect(days.length, AppConstants.bookingDaysAhead);
      expect(days.first, DateTime(2026, 12, 20));
      expect(days[1], DateTime(2026, 12, 21));
    });

    test('past and too-close slots are unavailable today', () {
      final now = DateTime(2026, 12, 20, 18);
      final slots = BookingSlots.availableFor(DateTime(2026, 12, 20), now);
      expect(slots.first, '19:00'); // 18:00 فات، و19:00 بعد 30 دقيقة
      expect(slots.contains('18:00'), isFalse);
      // يوم تاني: كل الأوقات
      expect(
        BookingSlots.availableFor(DateTime(2026, 12, 21), now).length,
        12,
      );
    });

    test('firstBookableDate moves to tomorrow late at night', () {
      final late = DateTime(2026, 12, 20, 23);
      expect(BookingSlots.firstBookableDate(late), DateTime(2026, 12, 21));
    });
  });

  group('BookingsRepository (SharedPreferences)', () {
    test('adds a booking and reads only the user\'s bookings, newest first',
        () async {
      final repo = await _bookingsRepo();
      final older = _booking(id: 'a', createdAt: DateTime(2026, 12, 1));
      final newer = _booking(id: 'b', createdAt: DateTime(2026, 12, 2));
      final other = _booking(id: 'c', userId: 'u2');
      for (final b in [older, newer, other]) {
        expect((await repo.addBooking(b)), isA<Success<Booking>>());
      }

      final mine = repo.getBookings('u1');
      expect(
        mine.fold((_) => <String>[], (l) => l.map((b) => b.id).toList()),
        ['b', 'a'],
      );
      expect(
        repo.getBookings('u2').fold((_) => 0, (l) => l.length),
        1,
      );
      expect(repo.getBookings('nobody').fold((_) => -1, (l) => l.length), 0);
    });

    test('persists across repository instances (local storage)', () async {
      final repo = await _bookingsRepo();
      await repo.addBooking(_booking(id: 'persisted'));

      final prefs = await SharedPreferences.getInstance();
      final reopened = BookingsRepositoryImpl(BookingsLocalDataSourceImpl(prefs));
      expect(reopened.getBookingById('persisted'), isA<Success<Booking>>());
    });

    test('getBookingById fails for an unknown id', () async {
      final repo = await _bookingsRepo();
      final result = repo.getBookingById('missing');
      expect(result, isA<Failed<Booking>>());
    });

    test('cancelBooking keeps the record with cancelled status', () async {
      final repo = await _bookingsRepo();
      await repo.addBooking(_booking(id: 'x'));
      final cancelled = await repo.cancelBooking('x');
      expect(
        cancelled.fold((_) => null, (b) => b.status),
        BookingStatus.cancelled,
      );
      expect(
        repo.getBookingById('x').fold((_) => null, (b) => b.status),
        BookingStatus.cancelled,
      );
      expect(await repo.cancelBooking('nope'), isA<Failed<Booking>>());
    });

    test('corrupted storage does not block new bookings', () async {
      final repo = await _bookingsRepo({StorageKeys.bookings: '{not json'});
      expect(repo.getBookings('u1').fold((_) => -1, (l) => l.length), 0);
      expect(await repo.addBooking(_booking()), isA<Success<Booking>>());
      expect(repo.getBookings('u1').fold((_) => -1, (l) => l.length), 1);
    });
  });

  group('BookingCubit', () {
    final now = DateTime(2026, 12, 20, 18);
    BookingCubit make() =>
        BookingCubit(_FakePlacesRepository(), clock: () => now);

    test('initial state: today, no time chosen, 2 guests', () {
      final cubit = make();
      expect(cubit.state.date, DateTime(2026, 12, 20));
      expect(cubit.state.time, isNull);
      expect(cubit.state.guests, 2);
      expect(cubit.state.canContinue, isFalse);
      expect(cubit.state.availableSlots.first, '19:00');
      expect(cubit.state.draft, isNull);
    });

    test('loadPlace success / failure', () async {
      final cubit = make();
      await cubit.loadPlace('1');
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.place, _place);

      await cubit.loadPlace('404');
      expect(cubit.state.status, ViewStatus.failure);
      expect(cubit.state.errorMessage, isNotNull);
    });

    test('selecting a time makes the draft ready with the right deposit',
        () async {
      final cubit = make();
      await cubit.loadPlace('1');
      cubit.selectTime('13:00'); // فات الوقت اليوم: بينتجاهل
      expect(cubit.state.time, isNull);

      cubit.selectTime('20:00');
      cubit.incrementGuests(); // 3
      final draft = cubit.state.draft!;
      expect(draft.time, '20:00');
      expect(draft.guests, 3);
      expect(draft.depositAmount, BookingDraft.depositFor(3));
      expect(draft.place, _place);
      expect(cubit.state.canContinue, isTrue);
    });

    test('guests stay within min..max', () {
      final cubit = make();
      for (var i = 0; i < 30; i++) {
        cubit.incrementGuests();
      }
      expect(cubit.state.guests, AppConstants.maxGuests);
      for (var i = 0; i < 30; i++) {
        cubit.decrementGuests();
      }
      expect(cubit.state.guests, AppConstants.minGuests);
    });

    test('changing the date keeps a valid time and clears an invalid one',
        () {
      final cubit = make();
      final tomorrow = DateTime(2026, 12, 21);

      cubit.selectDate(tomorrow);
      cubit.selectTime('13:00'); // متاح بكرا
      expect(cubit.state.time, '13:00');

      cubit.selectDate(DateTime(2026, 12, 20)); // اليوم 13:00 فات
      expect(cubit.state.time, isNull);

      cubit.selectTime('21:00');
      cubit.selectDate(tomorrow); // 21:00 متاح بكرا
      expect(cubit.state.time, '21:00');
    });
  });

  group('PaymentCubit', () {
    final draft = BookingDraft(
      place: _place,
      date: DateTime(2099, 1, 1),
      time: '19:00',
      guests: 3,
      depositAmount: BookingDraft.depositFor(3),
    );

    test('success: saves a confirmed booking linked to the current user',
        () async {
      final repo = await _bookingsRepo();
      final cubit = PaymentCubit(
        repo,
        _FakeAuthRepository(_user),
        processingDuration: Duration.zero,
      );
      final statuses = <ViewStatus>[];
      cubit.stream.listen((s) => statuses.add(s.status));

      await cubit.pay(draft, transactionId: '1234 5678');
      await _settle();

      expect(statuses, [ViewStatus.loading, ViewStatus.success]);
      final booking = cubit.state.booking!;
      expect(booking.userId, _user.id);
      expect(booking.placeId, _place.id);
      expect(booking.placeName, _place.name);
      expect(booking.guests, 3);
      expect(booking.time, '19:00');
      expect(booking.depositAmount, draft.depositAmount);
      expect(booking.status, BookingStatus.confirmed);

      final saved = repo.getBookings(_user.id).fold((_) => 0, (l) => l.length);
      expect(saved, 1);
      await cubit.close();
    });

    test('declined transaction id (ends with 0000): nothing saved, retry works',
        () async {
      final repo = await _bookingsRepo();
      final cubit = PaymentCubit(
        repo,
        _FakeAuthRepository(_user),
        processingDuration: Duration.zero,
      );

      await cubit.pay(draft, transactionId: '1234 0000');
      expect(cubit.state.status, ViewStatus.failure);
      expect(cubit.state.errorMessage, isNotNull);
      expect(cubit.state.booking, isNull);
      expect(repo.getBookings(_user.id).fold((_) => -1, (l) => l.length), 0);

      // إعادة المحاولة ببطاقة تانية
      await cubit.pay(draft, transactionId: '1234 5678');
      expect(cubit.state.status, ViewStatus.success);
      expect(repo.getBookings(_user.id).fold((_) => -1, (l) => l.length), 1);
      await cubit.close();
    });

    test('no logged-in user: fails without saving', () async {
      final repo = await _bookingsRepo();
      final cubit = PaymentCubit(
        repo,
        _FakeAuthRepository(null),
        processingDuration: Duration.zero,
      );
      await cubit.pay(draft);
      expect(cubit.state.status, ViewStatus.failure);
      expect(repo.getBookings('u1').fold((_) => -1, (l) => l.length), 0);
      await cubit.close();
    });

    test('ignores a second pay() while processing', () async {
      final repo = await _bookingsRepo();
      final cubit = PaymentCubit(
        repo,
        _FakeAuthRepository(_user),
        processingDuration: const Duration(milliseconds: 20),
      );
      final first = cubit.pay(draft);
      final second = cubit.pay(draft);
      await Future.wait([first, second]);

      expect(repo.getBookings(_user.id).fold((_) => -1, (l) => l.length), 1);
      expect(cubit.state, isA<PaymentState>());
      await cubit.close();
    });
  });

  group('Transaction id validator + PaymentRules', () {
    test('needs exactly 8 digits', () {
      expect(validateTransactionId('1234 5678'), isNull);
      expect(validateTransactionId('1234 56'), isNotNull);
      expect(validateTransactionId(''), isNotNull);
      expect(validateTransactionId('abcd efgh'), isNotNull);
    });
    test('decline rule', () {
      expect(PaymentRules.isDeclined('4000 0000'), isTrue);
      expect(PaymentRules.isDeclined('1234 5678'), isFalse);
    });
  });

  group('Onboarding + Splash', () {
    Future<OnboardingRepositoryImpl> repo() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      return OnboardingRepositoryImpl(OnboardingLocalDataSourceImpl(prefs));
    }

    test('pages + seen flag persisted', () async {
      final r = await repo();
      expect(r.getPages().length, 5);
      expect(r.hasSeenOnboarding(), isFalse);
      await r.completeOnboarding();
      expect(r.hasSeenOnboarding(), isTrue);
    });

    test('OnboardingCubit tracks page index and completes', () async {
      final r = await repo();
      final cubit = OnboardingCubit(r);
      cubit.onPageChanged(2);
      expect(cubit.state.currentIndex, 2);
      cubit.onPageChanged(99);
      expect(cubit.state.currentIndex, 2);
      await cubit.complete();
      expect(r.hasSeenOnboarding(), isTrue);
      await cubit.close();
    });

    test('SplashCubit routes: login / onboarding / map', () async {
      final r = await repo();
      var cubit = SplashCubit(r, _FakeAuthRepository(null));
      cubit.resolveNextRoute();
      expect(cubit.state.nextRoute, AppRoutes.onboarding);

      await r.completeOnboarding();
      cubit = SplashCubit(r, _FakeAuthRepository(null));
      cubit.resolveNextRoute();
      expect(cubit.state.nextRoute, AppRoutes.login);

      cubit = SplashCubit(r, _FakeAuthRepository(_user));
      cubit.resolveNextRoute();
      expect(cubit.state.nextRoute, AppRoutes.map);
    });
  });


  group('BookingConfirmationCubit', () {
    test('loads a saved booking by id, fails for unknown id', () async {
      final repo = await _bookingsRepo();
      await repo.addBooking(_booking(id: 'k1'));
      final cubit = BookingConfirmationCubit(repo);

      cubit.load('k1');
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.booking?.id, 'k1');

      cubit.load('zzz');
      expect(cubit.state.status, ViewStatus.failure);
      await cubit.close();
    });
  });

  group('MenuCubit', () {
    final items = [
      _item('1', 'dessert'),
      _item('2', 'food'),
      _item('3', 'drink'),
      _item('4', 'food'),
      _item('x', 'food', placeId: '2'),
    ];

    test('groups by category in a stable order and filters by selection',
        () async {
      final cubit = MenuCubit(_FakePlacesRepository(menu: items));
      await cubit.load('1');

      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.placeName, _place.name);
      expect(cubit.state.items.length, 4); // أصناف المكان 1 بس
      expect(cubit.state.categories, ['food', 'drink', 'dessert']);
      expect(cubit.state.selectedCategory, 'food');
      expect(cubit.state.visibleItems.map((i) => i.id), ['2', '4']);

      cubit.selectCategory('dessert');
      expect(cubit.state.visibleItems.map((i) => i.id), ['1']);

      cubit.selectCategory('unknown'); // ما بينقبل
      expect(cubit.state.selectedCategory, 'dessert');
      await cubit.close();
    });

    test('empty menu is a success with no categories', () async {
      final cubit = MenuCubit(_FakePlacesRepository());
      await cubit.load('1');
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.categories, isEmpty);
      expect(cubit.state.selectedCategory, isNull);
      expect(cubit.state.visibleItems, isEmpty);
      await cubit.close();
    });
  });

  group('PlaceDetailsCubit', () {
    test('loads a place, or reports a failure', () async {
      final cubit = PlaceDetailsCubit(_FakePlacesRepository());
      await cubit.load('1');
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.place, _place);

      await cubit.load('404');
      expect(cubit.state.status, ViewStatus.failure);
      expect(cubit.state.errorMessage, 'تعذّر العثور على المكان');
      await cubit.close();
    });
  });

  group('Profile integration', () {
    test('counts only the current user\'s active bookings and their seats',
        () async {
      final repo = await _bookingsRepo();
      await repo.addBooking(_booking(id: 'a', guests: 2)); // نشط
      await repo.addBooking(_booking(id: 'b', guests: 4)); // نشط
      await repo.addBooking(
        _booking(id: 'c', status: BookingStatus.cancelled), // ملغي
      );
      await repo.addBooking(
        _booking(id: 'd', date: DateTime(2020, 1, 1)), // فات
      );
      await repo.addBooking(_booking(id: 'e', userId: 'u2')); // مستخدم تاني

      final cubit = ProfileCubit(
        _FakeAuthRepository(_user),
        repo,
        _FakeFavoritesRepository(),
      );
      cubit.load();

      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.bookingsCount, 2);
      expect(cubit.state.seatsCount, 6);
      expect(cubit.state.favoritesCount, 2);
      await cubit.close();
    });

    test('no user: zero bookings, no crash', () async {
      final repo = await _bookingsRepo();
      final cubit = ProfileCubit(
        _FakeAuthRepository(null),
        repo,
        _FakeFavoritesRepository(),
      );
      cubit.load();
      expect(cubit.state.status, ViewStatus.success);
      expect(cubit.state.bookingsCount, 0);
      expect(cubit.state.seatsCount, 0);
      await cubit.close();
    });
  });
}
