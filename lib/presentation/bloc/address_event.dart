part of 'address_bloc.dart';

@immutable
sealed class AddressEvent {}

final class GetAddressLocationEvent extends AddressEvent {
  final GeoPoint location;

  GetAddressLocationEvent({required this.location});
}
