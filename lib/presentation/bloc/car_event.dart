part of 'car_bloc.dart';

@immutable
sealed class CarEvent {}

class GetCarListEvent extends CarEvent {}
