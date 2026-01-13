# Medicine Reminder App - Project Structure

## 📁 File Organization

```
m_r/
├── lib/
│   ├── models/
│   │   ├── medicine.dart              # Medicine data model with Hive annotations
│   │   └── medicine.g.dart            # Generated Hive adapter
│   │
│   ├── repositories/
│   │   └── medicine_repository.dart   # Data layer - CRUD operations
│   │
│   ├── services/
│   │   └── notification_service.dart  # Notification & alarm scheduling
│   │
│   ├── providers/
│   │   └── medicine_provider.dart     # Riverpod state management
│   │
│   ├── screens/
│   │   ├── home_screen.dart           # Main screen - medicine list
│   │   └── add_medicine_screen.dart   # Add medicine form
│   │
│   └── main.dart                      # App entry point
│
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml        # Android permissions configured
│
├── ios/
│   └── Runner/
│       └── Info.plist                 # iOS configuration
│
├── pubspec.yaml                       # Dependencies
└── README.md                          # Documentation

```

## 🔄 Data Flow

```
User Action (UI)
    ↓
Consumer Widget (Riverpod)
    ↓
Provider/Notifier
    ↓
Repository (Hive)
    ↓
Local Storage
    ↓
Notification Service
    ↓
Scheduled Alarm
```

## 🎨 Color Scheme

- **Primary (Teal)**: `Colors.teal` - Used for AppBar, icons, borders
- **Accent (Orange)**: `Colors.orange` - Used for buttons, time indicators
- **Background**: `Colors.grey[50]` - Light background
- **Cards**: `Colors.white` - Medicine cards

## 📊 State Management Flow

```dart
// Provider Definition
final medicineProvider = StateNotifierProvider<MedicineNotifier, List<Medicine>>

// Usage in UI
final medicines = ref.watch(medicineProvider);

// Mutations
ref.read(medicineProvider.notifier).addMedicine(...);
ref.read(medicineProvider.notifier).deleteMedicine(...);
```

## 🔔 Notification Flow

1. User adds medicine with time
2. Medicine saved to Hive
3. Notification scheduled with `zonedSchedule`
4. Notification triggers at scheduled time (daily repeat)
5. User receives alert even if app is closed

## ✅ Features Checklist

- [x] Home screen with medicine list
- [x] Medicines sorted by time
- [x] Empty state placeholder
- [x] Add medicine form with validation
- [x] Time picker integration
- [x] Form validation (no empty saves)
- [x] Background notifications/alarms
- [x] Local storage with Hive
- [x] Riverpod state management
- [x] Clean code structure
- [x] Teal & Orange color scheme
- [x] Delete medicine functionality
- [x] Proper error handling
- [x] Android & iOS support

## 🎯 Key Components

### Models
- **Medicine**: Contains id, name, dose, time, and helper methods

### Services
- **NotificationService**: Singleton service for scheduling notifications

### Repositories
- **MedicineRepository**: Handles all Hive operations and sorting

### Providers
- **medicineProvider**: Main state provider
- **medicineRepositoryProvider**: Repository instance
- **notificationServiceProvider**: Notification service instance

### Screens
- **HomeScreen**: ConsumerWidget displaying medicine list
- **AddMedicineScreen**: ConsumerStatefulWidget with form

## 🚀 Running the App

```bash
# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run app
flutter run

# Analyze code
flutter analyze
```

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)
- ⚠️ Web (limited notification support)
- ⚠️ Desktop (limited notification support)

## 🔐 Permissions Required

### Android (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.VIBRATE" />
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.USE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
```

### iOS (Requested at runtime)
- Alert permission
- Badge permission
- Sound permission
