import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';

class CarModel {
  final String brand;
  final String model;
  final String engine;
  final int capacity;
  final int fuelTank;
  final int maxRange;
  final int pricePerDay;
  final String coverImage;
  final List<String> colorNames;
  final List<String> colors;
  final List<String> images;
  final Timestamp createdAt;
  final GeoPoint location;
  CarModel({
    required this.brand,
    required this.model,
    required this.engine,
    required this.capacity,
    required this.fuelTank,
    required this.maxRange,
    required this.pricePerDay,
    required this.coverImage,
    required this.colorNames,
    required this.colors,
    required this.images,
    required this.createdAt,
    required this.location
  });

  /// ساخت از JSON
  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      engine: json['engine'] ?? '',
      capacity: json['capacity'] ?? 0,
      fuelTank: json['fuelTank'] ?? 0,
      maxRange: json['maxRange'] ?? 0,
      pricePerDay: json['pricePerDay'] ?? 0,
      coverImage: json['coverImage'] ?? '',
      colorNames: List<String>.from(json['colorName'] ?? []),
      colors: List<String>.from(json['colors'] ?? []),
      images: List<String>.from(json['images'] ?? []),
      createdAt: json['createdAt'] ?? Timestamp.now(),
      location: json['location']
    );
  }

  /// تبدیل به JSON

}

extension CarModelX on CarModel {
  CarEntity carEntity() => CarEntity(
    brand: brand,
    model: model,
    engine: engine,
    capacity: capacity,
    fuelTank: fuelTank,
    maxRange: maxRange,
    pricePerDay: pricePerDay,
    coverImage: coverImage,
    colorNames: colorNames,
    colors: colors,
    images: images,
    createdAt: createdAt,
    location: location
  );
}
