import 'package:get_it/get_it.dart';
import 'package:rent_app_flutter/data/repository/car_repository_impl.dart';
import 'package:rent_app_flutter/data/source/car_firebase_service.dart';
import 'package:rent_app_flutter/domain/repository/car_repository.dart';
import 'package:rent_app_flutter/domain/usecase/get_car_list_usecase.dart';

final locator = GetIt.instance;

Future<void> setupLocator() async {
  locator.registerSingleton<CarFirebaseService>(CarFirebaseServiceImpl());
  locator.registerSingleton<CarRepository>(CarRepositoryImpl());
  locator.registerSingleton<GetCarListUseCase>(GetCarListUseCase());
}
