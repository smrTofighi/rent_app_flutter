import 'package:dartz/dartz.dart';
import 'package:rent_app_flutter/core/errors/failure.dart';
import 'package:rent_app_flutter/core/errors/server_exception.dart';
import 'package:rent_app_flutter/data/models/car_model.dart';
import 'package:rent_app_flutter/data/source/car_firebase_service.dart';
import 'package:rent_app_flutter/domain/entities/address_entity.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/domain/repository/car_repository.dart';
import 'package:rent_app_flutter/locator.dart';
import 'package:geocoding/geocoding.dart';

class CarRepositoryImpl implements CarRepository {
  @override
  Future<Either<Failure, List<CarEntity>>> getCarList() async {
    try {
      List<CarModel> carList = await locator<CarFirebaseService>().getCarList();
      List<CarEntity> carEntities = carList.map((e) => e.carEntity()).toList();
      return Right(carEntities);
    } on Exception catch (e) {
      return Left(Failure(e.toString()));
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, AddressEntity>> getAddress(
    double lat,
    double lng,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        lat,
        lng,


        //  localeIdentifier: "fa", // زبان فارسی
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address =
           "${place.locality}, ${place.administrativeArea}";
        return Right(AddressEntity(address: address));
      }
      return Left(Failure("آدرسی پیدا نشد"));
    } catch (e) {
      print("خطا در دریافت آدرس: $e");
      return Left(Failure(e.toString()));
    }
  }
}
