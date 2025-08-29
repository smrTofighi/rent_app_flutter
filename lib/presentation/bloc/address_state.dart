part of 'address_bloc.dart';

@immutable
sealed class AddressState {}

final class AddressLoadingState extends AddressState {}
final class AddressLoadedState extends AddressState {
  final AddressEntity address;

  AddressLoadedState({required this.address});
}
final class AddressFailureState extends AddressState {
  final String message;

  AddressFailureState({required this.message});
}
