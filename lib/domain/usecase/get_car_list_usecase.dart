import 'package:dartz/dartz.dart';
import 'package:rent_app_flutter/core/errors/failure.dart';
import 'package:rent_app_flutter/core/usecase/usecase.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/domain/repository/car_repository.dart';
import 'package:rent_app_flutter/locator.dart';

class GetCarListUseCase implements UseCase<Either<Failure, List<CarEntity>>, dynamic> {
  @override
  Future<Either<Failure, List<CarEntity>>> call({params}) async{
    return await locator<CarRepository>().getCarList();
  }

}