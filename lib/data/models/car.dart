class Car {
  final String model;
  final double distance;
  final double fuelCapacity;
  final double pricePerHour;
  final String imagePath;

  Car({
    required this.distance,
    required this.fuelCapacity,
    required this.model,
    required this.pricePerHour,
    required this.imagePath,
  });

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      model: map['model'],
      distance: map['distance'],
      fuelCapacity: map['fuelCapacity'],
      pricePerHour: map['pricePerHour'],
      imagePath: map['imagePath'],
    );
  }
}
