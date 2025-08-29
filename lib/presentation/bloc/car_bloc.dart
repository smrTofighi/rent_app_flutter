import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rent_app_flutter/domain/entities/car_entity.dart';
import 'package:rent_app_flutter/domain/usecase/get_car_list_usecase.dart';
import 'package:rent_app_flutter/locator.dart';

part 'car_event.dart';

part 'car_state.dart';

class CarBloc extends Bloc<CarEvent, CarState> {
  CarBloc() : super(CarLoadingState()) {
    on<GetCarListEvent>((event, emit) async {
      emit(CarLoadingState());
      var result = await locator<GetCarListUseCase>().call();
      result.fold(
        (failure) => emit(CarFailureState(failure.message)),
        (cars) => emit(CarLoadedState(cars)),
      );
    });
  }
}
