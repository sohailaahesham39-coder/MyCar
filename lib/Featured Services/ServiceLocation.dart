class ServiceLocation {
  final String name;
  final String address;
  final bool isOpen;
  final double rating;
  final double price;
  final int estimatedArrivalTime;
  final List<String> vehicleTypes;
  final bool has24HourService;
  final String phoneNumber;
  final double latitude;
  final double longitude;
  final String description;
  final List<String> services; // <-- Add this line

  ServiceLocation({
    required this.name,
    required this.address,
    required this.isOpen,
    required this.rating,
    required this.price,
    required this.estimatedArrivalTime,
    required this.vehicleTypes,
    required this.has24HourService,
    required this.phoneNumber,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.services, // <-- Add this line
  });
}


ServiceLocation location = ServiceLocation(
  name: "AutoCare Garage",
  address: "123 Main Street, City",
  isOpen: true,
  rating: 4.5,
  price: 49.99,
  estimatedArrivalTime: 30,
  vehicleTypes: ["Sedan", "SUV", "Truck"],
  has24HourService: true,
  phoneNumber: "+1234567890",
  latitude: 37.7749,
  longitude: -122.4194,
  description: "Complete vehicle inspection and repair services.",
  services: ["Oil Change", "Tire Replacement", "Brake Check"], // <-- Add services here
);
