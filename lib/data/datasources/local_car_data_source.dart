import 'package:carrental/data/models/car.dart';

class LocalCarDataSource {
  Future<List<Car>> getCars() async {
    // Return hardcoded list of luxury cars
    return [
      Car(
        distance: 870,
        fuelCapacity: 78,
        model: 'Ferrari 488 GTB',
        pricePerHour: 250,
        imagePath: 'assets/ferrari.png',
      ),
      Car(
        distance: 920,
        fuelCapacity: 83,
        model: 'Lamborghini Huracán',
        pricePerHour: 280,
        imagePath: 'assets/lemborghini.png',
      ),
      Car(
        distance: 850,
        fuelCapacity: 64,
        model: 'Porsche 911 Turbo S',
        pricePerHour: 220,
        imagePath: 'assets/porsche.png',
      ),
    ];
  }
}
