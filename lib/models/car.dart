class Car {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final double pricePerDay;
  final String category;
  final int seats;
  final String transmission;
  final String fuelType;
  final double rating;
  final int reviewCount;
  final bool isAvailable;
  final List<String> features;
  final String description;

  Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.pricePerDay,
    required this.category,
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
    required this.features,
    required this.description,
  });

  static List<Car> getMockCars() {
    return [
      Car(
        id: '1',
        name: 'Model S',
        brand: 'Tesla',
        imageUrl: 'tesla_model_s',
        pricePerDay: 150.0,
        category: 'Luxury',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Electric',
        rating: 4.9,
        reviewCount: 234,
        isAvailable: true,
        features: ['Autopilot', 'Premium Sound', 'Glass Roof', 'Heated Seats'],
        description: 'Experience the future of driving with Tesla Model S. Premium electric sedan with cutting-edge technology.',
      ),
      Car(
        id: '2',
        name: 'Mustang GT',
        brand: 'Ford',
        imageUrl: 'ford_mustang',
        pricePerDay: 120.0,
        category: 'Sports',
        seats: 4,
        transmission: 'Manual',
        fuelType: 'Petrol',
        rating: 4.7,
        reviewCount: 189,
        isAvailable: true,
        features: ['V8 Engine', 'Sport Mode', 'Premium Audio', 'Leather Seats'],
        description: 'Iconic American muscle car with powerful V8 engine and thrilling performance.',
      ),
      Car(
        id: '3',
        name: 'Civic',
        brand: 'Honda',
        imageUrl: 'honda_civic',
        pricePerDay: 65.0,
        category: 'Sedan',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        rating: 4.5,
        reviewCount: 412,
        isAvailable: true,
        features: ['Fuel Efficient', 'Apple CarPlay', 'Backup Camera', 'Cruise Control'],
        description: 'Reliable and fuel-efficient sedan perfect for city driving and long trips.',
      ),
      Car(
        id: '4',
        name: 'X5',
        brand: 'BMW',
        imageUrl: 'bmw_x5',
        pricePerDay: 180.0,
        category: 'SUV',
        seats: 7,
        transmission: 'Automatic',
        fuelType: 'Diesel',
        rating: 4.8,
        reviewCount: 156,
        isAvailable: true,
        features: ['4WD', 'Panoramic Roof', 'Premium Interior', 'Advanced Safety'],
        description: 'Luxury SUV with spacious interior and exceptional comfort for the whole family.',
      ),
      Car(
        id: '5',
        name: 'Camry',
        brand: 'Toyota',
        imageUrl: 'toyota_camry',
        pricePerDay: 75.0,
        category: 'Sedan',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Hybrid',
        rating: 4.6,
        reviewCount: 298,
        isAvailable: true,
        features: ['Hybrid Engine', 'Lane Assist', 'Adaptive Cruise', 'Wireless Charging'],
        description: 'Eco-friendly hybrid sedan combining efficiency with comfort and reliability.',
      ),
      Car(
        id: '6',
        name: 'Wrangler',
        brand: 'Jeep',
        imageUrl: 'jeep_wrangler',
        pricePerDay: 95.0,
        category: 'SUV',
        seats: 5,
        transmission: 'Manual',
        fuelType: 'Petrol',
        rating: 4.4,
        reviewCount: 167,
        isAvailable: false,
        features: ['4x4 Off-road', 'Removable Top', 'All-Terrain Tires', 'Winch'],
        description: 'Adventure-ready SUV built for off-road exploration and outdoor enthusiasts.',
      ),
    ];
  }
}
