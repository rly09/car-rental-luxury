import 'package:carrental/data/datasources/local_car_data_source.dart';
import 'package:carrental/data/models/car.dart';
import 'package:carrental/domain/repositories/car_repository.dart';

class CarRepositoryImpl implements CarRepository{
  final LocalCarDataSource dataSource;

  CarRepositoryImpl(this.dataSource);

  @override
  Future<List<Car>> fetchCars() {
    return dataSource.getCars();
  }
}