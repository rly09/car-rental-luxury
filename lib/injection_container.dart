import 'package:carrental/data/datasources/local_car_data_source.dart';
import 'package:carrental/data/repositories/car_repository_impl.dart';
import 'package:carrental/domain/repositories/car_repository.dart';
import 'package:carrental/domain/usecases/get_cars.dart';
import 'package:carrental/presentation/bloc/car_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void initInjection() {
  try {
    getIt.registerLazySingleton<LocalCarDataSource>(
      () => LocalCarDataSource(),
    );
    getIt.registerLazySingleton<CarRepository>(
          () => CarRepositoryImpl(getIt<LocalCarDataSource>()),
    );
    getIt.registerLazySingleton<GetCars>(
          () => GetCars(getIt<CarRepository>()),
    );
    getIt.registerFactory(()=>CarBloc(getCars: getIt<GetCars>()));

  } catch (e) {
    throw e;
  }
}
