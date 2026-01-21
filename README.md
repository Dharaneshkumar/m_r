# 🚗 CarRental App

A beautiful and modern Flutter application for car rental services with mock authentication and booking management.

## ✨ Features

### 1. **Welcome/Login Screen**
- Beautiful gradient design with modern UI
- Mock user authentication (accepts any email with password: "password")
- Demo credentials displayed for easy testing
- Smooth animations and transitions

### 2. **Car List Page**
- Displays all available cars with detailed information
- Search functionality to find cars by name, brand, or category
- Category filters (All, Luxury, Sports, Sedan, SUV)
- Beautiful car cards with availability status
- User profile display with welcome message
- Real-time search and filter updates

### 3. **Car Detail Page**
- Comprehensive car information display
- Collapsible app bar with car image
- Detailed specifications (seats, transmission, fuel type, category)
- Feature list with visual indicators
- Rating and review count
- Price per day prominently displayed
- Availability status
- Book Now button (disabled for unavailable cars)

### 4. **Booking Form**
- Pre-filled user information from login
- Personal details (name, email, phone)
- Date picker for rental period (start and end dates)
- Location fields (pickup and dropoff)
- Real-time price calculation based on rental duration
- Form validation for all required fields
- Beautiful price summary card
- Smooth booking confirmation flow

### 5. **Booking Confirmation Page**
- Success animation and message
- Complete booking summary
- Vehicle information display
- Rental period details
- Location information
- Customer details
- Payment summary with total amount
- Email confirmation message
- Return to home functionality

## 🏗️ Architecture

The app follows **Clean Architecture** principles with proper separation of concerns:

```
lib/
├── models/           # Data models (Car, Booking, User)
├── providers/        # State management (Riverpod providers)
├── screens/          # UI layer (5 main screens)
└── main.dart         # App entry point
```

## 🎨 Design

- **Primary Color**: Blue (`Colors.blue.shade700`)
- **Accent Color**: Cyan (`Colors.cyan`)
- **Modern UI**: Material Design 3 with gradients and shadows
- **Responsive**: Works on all screen sizes
- **Animations**: Smooth transitions and micro-interactions
- **Premium Feel**: Glassmorphism, vibrant colors, and dynamic elements

## 🛠️ Tech Stack

- **Framework**: Flutter 3.9+
- **State Management**: Riverpod (flutter_riverpod)
- **Mock Data**: In-memory data structures
- **No Backend**: All data managed locally with providers

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK
- Android Studio / Xcode (for running on devices)

### Installation

1. **Navigate to project directory**
   ```bash
   cd /Users/sirigiridharaneshkumar/FlutterDev/m_r
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📝 Usage

1. **Login**
   - Enter any email address
   - Use password: "password"
   - Tap "Login" button

2. **Browse Cars**
   - View all available cars on the list page
   - Use search to find specific cars
   - Filter by category (Luxury, Sports, Sedan, SUV)
   - Tap on any car to view details

3. **View Car Details**
   - See comprehensive car information
   - Check specifications and features
   - View pricing and availability
   - Tap "Book Now" if available

4. **Book a Car**
   - Fill in personal information (pre-filled from login)
   - Select rental start and end dates
   - Enter pickup and dropoff locations
   - Review total price calculation
   - Tap "Confirm Booking"

5. **Confirmation**
   - View complete booking summary
   - Check all details
   - Return to home to book another car

## 🎯 Mock Data

### Available Cars
1. **Tesla Model S** - Luxury Electric ($150/day)
2. **Ford Mustang GT** - Sports Petrol ($120/day)
3. **Honda Civic** - Sedan Petrol ($65/day)
4. **BMW X5** - SUV Diesel ($180/day)
5. **Toyota Camry** - Sedan Hybrid ($75/day)
6. **Jeep Wrangler** - SUV Petrol ($95/day) - Currently Unavailable

### Login Credentials
- **Email**: Any valid email format
- **Password**: password

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.6.1      # State management
```

## 🎯 Key Implementation Details

### State Management
- Uses **Riverpod** for clean, testable state management
- Separate providers for Cars, Auth, and Bookings
- Reactive UI updates based on state changes

### Mock Authentication
- Simple authentication accepting any email with password "password"
- User state managed through AuthProvider
- Persistent user session during app usage

### Booking Flow
- Complete booking workflow from car selection to confirmation
- Real-time price calculation based on rental duration
- Form validation ensuring all required fields are filled

## 🔮 Future Enhancements

- [ ] Backend integration with real API
- [ ] Payment gateway integration
- [ ] User registration and profile management
- [ ] Booking history and management
- [ ] Car reviews and ratings
- [ ] Push notifications for booking updates
- [ ] Dark mode support
- [ ] Multi-language support
- [ ] Advanced filters (price range, features)
- [ ] Map integration for locations

## 👨‍💻 Code Quality

- ✅ Clean architecture
- ✅ Type-safe code
- ✅ Well-documented
- ✅ Follows Flutter best practices
- ✅ Responsive design
- ✅ Modern UI/UX

## 📄 License

This project is created for educational purposes.

---

**Built with ❤️ using Flutter**

