# Project Setup Guide

## 🚀 Quick Start

This is a complete Uber Delivery application built with Flutter, GetX, and MVVM architecture.

### Run the App

```bash
# Get dependencies
flutter pub get

# Run on device/emulator
flutter run

# Run in release mode
flutter run --release
```

## 📁 Project Structure

```
uberdeliveryapp/
├── lib/
│   ├── controllers/
│   │   └── home_controller.dart           # GetX Controller for Home Screen
│   ├── models/
│   │   └── models.dart                    # Data Models (User, Order, Driver, etc)
│   ├── repositories/                      # (Ready for API integration)
│   ├── routes/
│   │   └── app_routes.dart                # Navigation Routes
│   ├── services/                          # (Ready for services)
│   ├── themes/
│   │   └── app_theme.dart                 # Theme & Design System
│   ├── utils/                             # (Ready for utilities)
│   ├── views/
│   │   ├── screens/
│   │   │   ├── splash_screen.dart         # Splash Screen (3 sec animated)
│   │   │   ├── onboarding_screen.dart     # Onboarding (4 pages)
│   │   │   ├── home_screen.dart           # Main Dashboard
│   │   │   ├── new_delivery_screen.dart   # Schedule Delivery
│   │   │   ├── active_deliveries_screen.dart  # Track Deliveries
│   │   │   ├── delivery_tracking_screen.dart  # Live Tracking
│   │   │   ├── wallet_screen.dart         # Wallet & Payments
│   │   │   └── profile_screen.dart        # User Profile
│   │   └── widgets/
│   │       ├── delivery_card.dart         # Delivery Item Card
│   │       └── stat_card.dart             # Statistics Card
│   └── main.dart                          # App Entry Point
├── android/                               # Android Configuration
├── ios/                                   # iOS Configuration
├── pubspec.yaml                           # Dependencies
├── README.md                              # Documentation
├── .gitignore                             # Git Ignore Rules
└── SETUP.md                               # This File
```

## 🎯 Screens Overview

### 1. Splash Screen
- **Duration**: 3 seconds
- **Features**: Logo animation, fade & scale effects
- **Navigation**: Auto-navigates to Onboarding

### 2. Onboarding Screen
- **Pages**: 4-page carousel
- **Content**: Features (Fast, Tracking, Pricing, Security)
- **Animations**: Floating icons with automatic transitions
- **Controls**: Next, Back, Get Started buttons

### 3. Home Screen
- **Components**:
  - Welcome message & profile
  - Quick action buttons (New Delivery, Track)
  - Stats cards (Wallet, Deliveries, Rating)
  - Recent deliveries list
  - Bottom navigation

### 4. New Delivery Screen
- **Inputs**:
  - Pickup location
  - Dropoff location
  - Package description
  - Vehicle type (Bike/Car/Van)
  - Special instructions
- **Features**: 
  - Dynamic price calculation
  - Vehicle selection UI
  - Form validation

### 5. Active Deliveries Screen
- **Tabs**: Active | Completed | Cancelled
- **Features**:
  - Filtered delivery list
  - Status indicators
  - Quick filtering
  - Tap to track

### 6. Delivery Tracking Screen
- **Sections**:
  - Map placeholder (ready for Google Maps)
  - Status badge
  - Pickup & dropoff details
  - Driver information with contact
  - Details tab (distance, fare, vehicle, time)
  - Timeline tab (order flow visualization)

### 7. Wallet Screen
- **Features**:
  - Balance display
  - Add Money button
  - Withdraw button
  - Monthly earnings
  - Transaction history

### 8. Profile Screen
- **Components**:
  - User profile card
  - Stats (Completed, Rating, On-Time%)
  - Account settings
  - Support options
  - Logout functionality

## 🏗️ Architecture: MVVM + GetX

### Model Layer
```
models/
└── models.dart
    ├── User
    ├── DeliveryOrder
    ├── Driver
    ├── Coupon
    └── PaymentMethod
```

### View Layer
```
views/
├── screens/     # Full page widgets
└── widgets/     # Reusable components
```

### ViewModel Layer
```
controllers/
├── home_controller.dart
    ├── Observable state (currentUser, orders, balance)
    ├── Load methods (loadUserData, loadRecentOrders)
    └── Helper methods (getStatusLabel, getStatusColor)
```

### Benefits
- ✅ Reactive UI updates with Obx()
- ✅ Automatic dependency injection
- ✅ Built-in route management
- ✅ State persistence options
- ✅ Memory leak prevention

## 🎨 Design System

### Colors
```dart
Primary:   #000000 (Black)
Secondary: #FFFFFF (White)
Accent:    #00D084 (Green)
Success:   #00D084 - #00A86B (Gradient)
Error:     #FF4444 (Red)
Warning:   #FFA500 (Orange)
Info:      #0066FF (Blue)
```

### Spacing Scale
```dart
xs:  4px
sm:  8px
md:  16px
lg:  24px
xl:  32px
2xl: 48px
```

### Typography
- **Heading XL/Lg/Md/Sm**: Bold, large text
- **Body Lg/Md/Sm**: Regular content
- **Label Lg/Md/Sm**: Interactive elements

### Border Radius
```dart
sm:  8px
md:  12px
lg:  16px
xl:  24px
```

## 🔧 GetX Features Used

### State Management
```dart
// Observable variables
final Rx<User?> currentUser = Rx<User?>(null);
final RxList<DeliveryOrder> orders = RxList<DeliveryOrder>();
final RxDouble balance = RxDouble(0.0);
```

### Reactive UI
```dart
Obx(() => Text(controller.currentUser.value?.name ?? 'Loading'))
```

### Navigation
```dart
Get.toNamed(AppRoutes.home);
Get.back();
Get.offAllNamed(AppRoutes.splash);
```

### Dependency Injection
```dart
final controller = Get.put(HomeController());
final controller = Get.find<HomeController>();
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| get | ^4.6.5 | State Management & Navigation |
| google_fonts | ^6.1.0 | Custom Typography |
| intl | ^0.19.0 | Internationalization |
| cached_network_image | ^3.3.0 | Image Caching |
| smooth_page_indicator | ^1.1.0 | Page Indicators |
| flutter_svg | ^2.0.7 | SVG Support |
| uuid | ^4.0.0 | UUID Generation |
| permission_handler | ^11.4.4 | Permissions |
| geolocator | ^9.0.2 | Location |

## 🔄 Data Flow

```
View (Screen)
    ↓
GetX Obx() Widget
    ↓
Controller (GetxController)
    ↓
Observable State (Rx variables)
    ↓
Update triggers automatic UI rebuild
```

## 🎯 Usage Examples

### Get Controller Data
```dart
final controller = Get.find<HomeController>();
// or
final controller = Get.put(HomeController());
```

### Observe Data
```dart
Obx(() {
  return Text(controller.currentUser.value?.name ?? 'Loading');
})
```

### Navigate
```dart
Get.toNamed(AppRoutes.newDelivery);
Get.back();
Get.offNamed(AppRoutes.home);
```

### Show Snackbar
```dart
Get.snackbar(
  'Success',
  'Delivery scheduled!',
  backgroundColor: AppTheme.accentColor,
  colorText: AppTheme.primaryColor,
);
```

## 📱 Responsive Design

- ✅ Works on all screen sizes
- ✅ SafeArea for notches
- ✅ Flexible layouts with Expanded
- ✅ Responsive padding with MediaQuery

## 🚀 Next Steps to Enhance

### 1. API Integration
```dart
// Create in repositories/
class DeliveryRepository {
  Future<List<DeliveryOrder>> fetchDeliveries() async {
    // API call
  }
}
```

### 2. Add Google Maps
```dart
// Replace map placeholder in delivery_tracking_screen.dart
import 'package:google_maps_flutter/google_maps_flutter.dart';
```

### 3. Implement Payments
```dart
// Stripe, PayPal integration in wallet_screen.dart
```

### 4. Add Notifications
```dart
// Firebase Cloud Messaging setup
```

### 5. Database
```dart
// SQLite, Hive, or Firebase Realtime Database
```

## 🐛 Troubleshooting

### Build Issues
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

### Hot Reload Not Working
```bash
flutter run --no-fast-start
```

### Dependencies Issues
```bash
flutter pub get
cd ios && pod install && cd ..
```

## 📝 Code Style

- ✅ Follow Dart naming conventions
- ✅ Use const constructors
- ✅ Add comments for complex logic
- ✅ Keep files focused and modular
- ✅ Use type safety

## 🔒 Security Best Practices

- [ ] Store sensitive data in secure storage
- [ ] Validate user inputs
- [ ] Use HTTPS for API calls
- [ ] Implement proper error handling
- [ ] Add authentication tokens

## 🧪 Testing

```bash
# Run tests
flutter test

# Generate coverage report
flutter test --coverage
```

## 📊 Performance Tips

- Use `const` constructors
- Implement lazy loading
- Cache images
- Optimize rebuilds with Obx()
- Use listView efficiently

## 📚 Resources

- [Flutter Docs](https://flutter.dev/docs)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Material 3 Design](https://m3.material.io)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 📄 License

MIT License - Feel free to use and modify!

---

**Happy Coding! 🚀**
