import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';
import 'package:rent_app_flutter/domain/entities/address_entity.dart';
import 'package:rent_app_flutter/domain/repository/car_repository.dart';
import 'package:rent_app_flutter/locator.dart';

part 'address_event.dart';

part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  AddressBloc() : super(AddressLoadingState()) {
    on<GetAddressLocationEvent>((event, emit) async {
      var res = await locator<CarRepository>().getAddress(
        event.location.latitude,
        event.location.longitude,
      );
      res.fold(
        (l) => emit(AddressFailureState(message: l.message)),
        (r) => emit(AddressLoadedState(address: r)),
      );
    });
  }
}
