import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'package:hawalayk/features/booking/data/data_source/bookings_local_data_source.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  BookingsRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final BookingsLocalDataSource _dataSource;
}
