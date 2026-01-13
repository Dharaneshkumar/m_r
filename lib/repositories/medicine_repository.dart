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
    print('📦 Repository: Adding medicine ${medicine.name} with ID ${medicine.id}');
    await _box?.put(medicine.id, medicine);
    print('📦 Repository: Medicine added. Total in box: ${_box?.length}');
  }

  Future<void> deleteMedicine(String id) async {
    print('📦 Repository: Deleting medicine with ID $id');
    await _box?.delete(id);
  }

  Future<void> updateMedicine(Medicine medicine) async {
    print('📦 Repository: Updating medicine ${medicine.name}');
    await _box?.put(medicine.id, medicine);
  }

  List<Medicine> getAllMedicines() {
    final medicines = _box?.values.toList() ?? [];
    print('📦 Repository: Getting all medicines. Count: ${medicines.length}');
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
