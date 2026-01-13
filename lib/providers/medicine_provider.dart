import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/medicine.dart';
import '../repositories/medicine_repository.dart';
import '../services/notification_service.dart';

// Provider for MedicineRepository
final medicineRepositoryProvider = Provider<MedicineRepository>((ref) {
  return MedicineRepository();
});

// Provider for NotificationService
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

// State Notifier for managing medicines
class MedicineNotifier extends StateNotifier<List<Medicine>> {
  final MedicineRepository _repository;
  final NotificationService _notificationService;

  MedicineNotifier(this._repository, this._notificationService) : super([]) {
    _loadMedicines();
  }

  void _loadMedicines() {
    state = _repository.getAllMedicines();
  }

  Future<void> addMedicine({
    required String name,
    required String dose,
    required DateTime time,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final medicine = Medicine(
      id: id,
      name: name,
      dose: dose,
      time: time,
    );

    print('🔵 Adding medicine: $name at ${time.hour}:${time.minute}');
    await _repository.addMedicine(medicine);
    print('🟢 Medicine saved to repository');
    
    // Schedule notification
    try {
      await _notificationService.scheduleMedicineReminder(
        id: int.parse(id.substring(id.length - 9)), // Use last 9 digits for notification ID
        medicineName: name,
        dose: dose,
        scheduledTime: time,
      );
      print('🟢 Notification scheduled successfully');
    } catch (e) {
      print('🔴 Error scheduling notification: $e');
    }

    _loadMedicines();
    print('🟢 Medicines reloaded. Total count: ${state.length}');
  }

  Future<void> deleteMedicine(Medicine medicine) async {
    await _repository.deleteMedicine(medicine.id);
    
    // Cancel notification
    final notificationId = int.parse(medicine.id.substring(medicine.id.length - 9));
    await _notificationService.cancelNotification(notificationId);
    
    _loadMedicines();
  }

  Future<void> updateMedicine(Medicine medicine) async {
    await _repository.updateMedicine(medicine);
    
    // Reschedule notification
    final notificationId = int.parse(medicine.id.substring(medicine.id.length - 9));
    await _notificationService.cancelNotification(notificationId);
    await _notificationService.scheduleMedicineReminder(
      id: notificationId,
      medicineName: medicine.name,
      dose: medicine.dose,
      scheduledTime: medicine.time,
    );
    
    _loadMedicines();
  }
}

// Provider for MedicineNotifier
final medicineProvider = StateNotifierProvider<MedicineNotifier, List<Medicine>>((ref) {
  final repository = ref.watch(medicineRepositoryProvider);
  final notificationService = ref.watch(notificationServiceProvider);
  return MedicineNotifier(repository, notificationService);
});
