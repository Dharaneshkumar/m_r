import 'package:hive_flutter/hive_flutter.dart';
import '../models/medicine.dart';

class MedicineRepository {
  static const String _boxName = 'medicines';
  Box<Medicine>? _box;

  Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapter(MedicineAdapter());
    _box = await Hive.openBox<Medicine>(_boxName);
  }

  Future<void> addMedicine(Medicine medicine) async {
    await _box?.put(medicine.id, medicine);
  }

  Future<void> deleteMedicine(String id) async {
    await _box?.delete(id);
  }

  Future<void> updateMedicine(Medicine medicine) async {
    await _box?.put(medicine.id, medicine);
  }

  List<Medicine> getAllMedicines() {
    final medicines = _box?.values.toList() ?? [];
    // Sort by time
    medicines.sort((a, b) {
      final aMinutes = a.time.hour * 60 + a.time.minute;
      final bMinutes = b.time.hour * 60 + b.time.minute;
      return aMinutes.compareTo(bMinutes);
    });
    return medicines;
  }

  Medicine? getMedicine(String id) {
    return _box?.get(id);
  }

  Future<void> clearAll() async {
    await _box?.clear();
  }
}
