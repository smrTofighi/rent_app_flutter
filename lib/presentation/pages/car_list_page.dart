import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rent_app_flutter/data/models/car_model.dart';
import 'package:rent_app_flutter/presentation/bloc/car_bloc.dart';
import 'package:rent_app_flutter/presentation/widgets/car_card.dart';

class CarListPage extends StatefulWidget {
  const CarListPage({super.key});

  @override
  State<CarListPage> createState() => _CarListPageState();
}

class _CarListPageState extends State<CarListPage> {
  void showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('به علت کندی سرور تصاویر دیر نمایش میدهد')),
    );
  }
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(
        Duration(seconds: 2),
            () => showSnackbar(),
      );
    });

  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CarBloc()..add(GetCarListEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('انتخاب خودرو'),
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        body:
        BlocBuilder<CarBloc, CarState>(
          builder: (context, state) {
            if (state is CarLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is CarLoadedState) {
              return ListView.builder(
                itemBuilder: (context, index) =>
                    CarCard(car: state.cars[index]).animate().fade(),
                itemCount: state.cars.length,
              );
            }
            if (state is CarFailureState) {
              return Center(child: Text(state.message));
            }
            return Container();
          },
        ),

      ),
    );
  }
}
