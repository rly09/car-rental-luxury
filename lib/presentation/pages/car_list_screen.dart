import 'package:carrental/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';

import '../../data/models/Car.dart';

class CarListScreen extends StatelessWidget {
  final List<Car> cars = [
    Car(
      distance: 870,
      fuelCapacity: 50,
      model: 'Fortuner GR',
      pricePerHour: 45,
    ),
    Car(
      distance: 870,
      fuelCapacity: 50,
      model: 'Fortuner GR',
      pricePerHour: 45,
    ),
    Car(
      distance: 870,
      fuelCapacity: 50,
      model: 'Fortuner GR',
      pricePerHour: 45,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Choose your car"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return CarCard(car: cars[index]);
        },
      ),
    );
  }
}
