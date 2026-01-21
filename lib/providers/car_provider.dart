import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/car.dart';

class CarNotifier extends StateNotifier<List<Car>> {
  CarNotifier() : super(Car.getMockCars());

  List<Car> getAvailableCars() {
    return state.where((car) => car.isAvailable).toList();
  }

  Car? getCarById(String id) {
    try {
      return state.firstWhere((car) => car.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Car> searchCars(String query) {
    if (query.isEmpty) return state;
    
    final lowerQuery = query.toLowerCase();
    return state.where((car) {
      return car.name.toLowerCase().contains(lowerQuery) ||
             car.brand.toLowerCase().contains(lowerQuery) ||
             car.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<Car> filterByCategory(String category) {
    if (category == 'All') return state;
    return state.where((car) => car.category == category).toList();
  }
}

final carProvider = StateNotifierProvider<CarNotifier, List<Car>>((ref) {
  return CarNotifier();
});
