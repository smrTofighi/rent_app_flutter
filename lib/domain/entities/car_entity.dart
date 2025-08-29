import 'package:cloud_firestore/cloud_firestore.dart';

class CarEntity {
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
  CarEntity({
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
}