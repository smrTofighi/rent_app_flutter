part of 'car_bloc.dart';

@immutable
sealed class CarState {}

final class CarLoadingState extends CarState {}
final class CarLoadedState extends CarState {
  final List<CarEntity> cars;
  CarLoadedState(this.cars);
}
final class CarFailureState extends CarState {
  final String message;
  CarFailureState(this.message);
}
