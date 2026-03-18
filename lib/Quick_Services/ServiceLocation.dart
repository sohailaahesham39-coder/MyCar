class ServiceLocation {
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String address;
  final double rating;
  final bool isOpen;
  final double price;
  final String phoneNumber;

  // Missing properties
  final int estimatedArrivalTime;  // in minutes
  final List<String> vehicleTypes; // e.g., ["Sedan", "SUV", "Truck"]
  final bool has24HourService;     // true if 24/7 service is available

  ServiceLocation({
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.rating,
    required this.isOpen,
    required this.price,
    required this.phoneNumber,
    required this.estimatedArrivalTime,
    required this.vehicleTypes,
    required this.has24HourService,
  });


}
