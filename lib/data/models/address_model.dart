import '../../domain/entities/address_entity.dart';

class AddressModel {
  final String address;

  AddressModel({required this.address});
}


extension AddressModelX on AddressModel {
  AddressEntity toAddressEntity() {
    return AddressEntity(address: address);
  }
}