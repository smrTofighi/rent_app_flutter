import 'package:dartz/dartz.dart';
import 'package:rent_app_flutter/core/errors/failure.dart';
import 'package:rent_app_flutter/domain/entities/address_entity.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';

abstract class CarRepository {
  Future<Either<Failure, List<CarEntity>>> getCarList();
  Future<Either<Failure, AddressEntity>> getAddress(double lat, double lng);


}