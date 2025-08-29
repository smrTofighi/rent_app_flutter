import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rent_app_flutter/core/errors/server_exception.dart';
import 'package:rent_app_flutter/data/models/car_model.dart';

abstract class CarFirebaseService {
  Future<List<CarModel>> getCarList();
}

class CarFirebaseServiceImpl implements CarFirebaseService {
  @override
  Future<List<CarModel>> getCarList() async{
    try {
      List<CarModel> carList = [];
      var data = await FirebaseFirestore.instance.collection('cars').get();
      for (var car in data.docs){
        var carModel = CarModel.fromJson(car.data());
        carList.add(carModel);
      }
      return carList;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}