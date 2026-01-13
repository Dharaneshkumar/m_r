# 💊 Medicine Reminder App

A beautiful and functional Flutter application for managing daily medicine reminders with background notifications.

## ✨ Features

### 1. **Home Screen**
- Displays a list of all medicines with their details (Name, Dose, Time)
- Medicines are automatically sorted by time (earliest first)
- Beautiful empty state with placeholder text when no medicines are added
- Swipe-to-delete functionality for easy medicine removal
- Teal and Orange color scheme for a modern, clean look

### 2. **Add Medicine Screen**
- Simple, intuitive form with validation
- Time picker for scheduling medicine reminders
- Form validation prevents saving empty entries
- Real-time feedback with success/error messages
- Beautiful UI with custom input decorations

### 3. **Alarm & Notification System**
- Background notifications trigger at scheduled times
- Works even when the app is closed or in the background
- Daily repeating reminders
- Customized notification with medicine name and dose
- Uses `flutter_local_notifications` with timezone support

### 4. **Local Storage**
- Uses **Hive** for fast, efficient local storage
- No backend required - all data stored locally
- Persistent data across app restarts
- Type-safe data models with code generation

## 🏗️ Architecture

The app follows **Clean Architecture** principles with proper separation of concerns:

```
lib/
├── models/           # Data models (Medicine)
├── repositories/     # Data layer (MedicineRepository)
├── services/         # Business logic (NotificationService)
├── providers/        # State management (Riverpod providers)
├── screens/          # UI layer (HomeScreen, AddMedicineScreen)
└── main.dart         # App entry point
```

## 🎨 Design

- **Primary Color**: Teal (`Colors.teal`)
- **Accent Color**: Orange (`Colors.orange`)
- **Modern UI**: Material Design 3 with custom styling
- **Responsive**: Works on all screen sizes
- **Animations**: Smooth transitions and interactions

## 🛠️ Tech Stack

- **Framework**: Flutter 3.9+
- **State Management**: Riverpod (flutter_riverpod)
- **Local Storage**: Hive + Hive Flutter
- **Notifications**: flutter_local_notifications
- **Time Management**: timezone package
- **Code Generation**: build_runner + hive_generator

## 📱 Permissions

### Android
- `RECEIVE_BOOT_COMPLETED` - Reschedule alarms after device restart
- `VIBRATE` - Vibrate on notification
- `SCHEDULE_EXACT_ALARM` - Schedule exact alarms (Android 12+)
- `USE_EXACT_ALARM` - Use exact alarm API
- `POST_NOTIFICATIONS` - Show notifications (Android 13+)

### iOS
- Notification permissions requested at runtime
- Alert, badge, and sound permissions

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / Xcode (for running on devices)

### Installation

1. **Clone the repository**
   ```bash
   cd /path/to/m_r
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📝 Usage

1. **Add a Medicine**
   - Tap the "Add Medicine" floating action button
   - Enter medicine name (e.g., "Aspirin")
   - Enter dose (e.g., "1 tablet", "5ml")
   - Select reminder time using the time picker
   - Tap "Save Medicine"

2. **View Medicines**
   - All medicines are displayed on the home screen
   - Sorted automatically by time
   - Each card shows name, dose, and scheduled time

3. **Delete a Medicine**
   - Tap the delete icon on any medicine card
   - Medicine and its notification are removed immediately

4. **Receive Reminders**
   - Notifications appear at scheduled times
   - Work in background and when app is closed
   - Repeat daily at the same time

## 🧪 Testing

The app has been tested for:
- ✅ Form validation (empty fields)
- ✅ Time sorting functionality
- ✅ Local storage persistence
- ✅ Background notifications
- ✅ State management with Riverpod
- ✅ Clean code analysis (no issues)

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.6.1      # State management
  hive: ^2.2.3                   # Local storage
  hive_flutter: ^1.1.0           # Hive Flutter integration
  flutter_local_notifications: ^18.0.1  # Notifications
  timezone: ^0.9.4               # Timezone support
  intl: ^0.19.0                  # Date formatting

dev_dependencies:
  hive_generator: ^2.0.1         # Code generation
  build_runner: ^2.4.13          # Build tools
```

## 🎯 Key Implementation Details

### State Management
- Uses **Riverpod** for clean, testable state management
- Avoids `setState` for better performance and maintainability
- Separates UI from business logic

### Notification Scheduling
- Schedules notifications using `zonedSchedule` for accuracy
- Handles timezone conversions automatically
- Reschedules for next day if time has passed

### Data Persistence
- Hive provides fast, type-safe local storage
- Automatic serialization with code generation
- Efficient queries and updates

## 🔮 Future Enhancements

- [ ] Edit medicine functionality
- [ ] Medicine history/log
- [ ] Multiple reminders per day
- [ ] Custom notification sounds
- [ ] Medicine inventory tracking
- [ ] Dark mode support
- [ ] Export/import data

## 👨‍💻 Code Quality

- ✅ No linting issues
- ✅ Proper error handling
- ✅ Clean architecture
- ✅ Type-safe code
- ✅ Well-documented
- ✅ Follows Flutter best practices

## 📄 License

This project is created for educational purposes.

---

**Built with ❤️ using Flutter**
