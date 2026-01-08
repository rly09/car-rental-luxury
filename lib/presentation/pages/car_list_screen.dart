import 'package:carrental/presentation/bloc/car_bloc.dart';
import 'package:carrental/presentation/bloc/car_event.dart';
import 'package:carrental/presentation/bloc/car_state.dart';
import 'package:carrental/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carrental/injection_container.dart';

class CarListScreen extends StatelessWidget {
  const CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Choose Your Car"),
      ),
      body: BlocProvider(
        create: (_) => getIt<CarBloc>()..add(LoadCars()),
        child: BlocBuilder<CarBloc, CarState>(
          builder: (context, state) {
            if (state is CarsLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is CarsLoaded) {
              return ListView.builder(
                itemCount: state.cars.length,
                itemBuilder: (context, index) {
                  return CarCard(car: state.cars[index]);
                },
              );
            } else if (state is CarsError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return Container();
          },
        ),
      ),
    );
  }
}
