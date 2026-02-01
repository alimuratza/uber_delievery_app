# UberDeliver - Modern Delivery App

A beautiful, modern Flutter delivery application built with GetX state management, following MVVM architecture pattern. The app provides a seamless experience for scheduling and tracking deliveries.

## Features

✨ **Splash Screen** - Animated loading screen with smooth transitions

📱 **Onboarding** - 4-step onboarding flow with interactive animations

🏠 **Home Screen** - Dashboard showing wallet, stats, and recent deliveries

📦 **New Delivery** - Schedule new deliveries with multiple vehicle options

🚗 **Vehicle Selection** - Choose between Bike, Car, or Van

📍 **Active Deliveries** - Track all active, completed, and cancelled deliveries

🗺️ **Delivery Tracking** - Real-time tracking with driver info and timeline

💳 **Wallet** - Manage balance, view transactions, add money, and withdraw

👤 **Profile** - User profile with stats, saved addresses, and settings

🎨 **Modern UI** - Clean, intuitive design with smooth animations

🌓 **Dark Mode Support** - Full Material 3 theme support

## Project Structure

```
lib/
├── controllers/              # GetX Controllers (Business Logic)
│   └── home_controller.dart
├── models/                   # Data Models
│   └── models.dart
├── repositories/             # Data Layer (API, Database)
├── routes/                   # Navigation Routes
│   └── app_routes.dart
├── themes/                   # Theme & Styling
│   └── app_theme.dart
├── views/
│   ├── screens/             # UI Screens
│   │   ├── splash_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── home_screen.dart
│   │   ├── new_delivery_screen.dart
│   │   ├── active_deliveries_screen.dart
│   │   ├── delivery_tracking_screen.dart
│   │   ├── wallet_screen.dart
│   │   └── profile_screen.dart
│   └── widgets/             # Reusable Widgets
│       ├── delivery_card.dart
│       └── stat_card.dart
├── services/                # Services Layer
├── utils/                   # Utility Functions
├── main.dart                # App Entry Point
└── pubspec.yaml             # Dependencies
```

## Architecture: MVVM + GetX

### Model
- Data models representing domain entities (User, DeliveryOrder, Driver, Coupon, etc.)
- Located in `lib/models/`

### View
- UI screens and widgets
- Stateful/Stateless widgets that display data
- Located in `lib/views/`

### ViewModel (Controller)
- GetX Controllers handling business logic
- Observable state management using GetX Rx types
- Located in `lib/controllers/`

### GetX Benefits
- Automatic state management
- Reactive programming with Rx
- Route management
- Dependency injection
- Memory management

## Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone or navigate to the project**
```bash
cd uberdeliveryapp
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

### For iOS
```bash
cd ios
pod install
cd ..
flutter run
```

## Dependencies

```yaml
get: ^4.6.5                           # State Management & Navigation
google_fonts: ^6.1.0                  # Custom Fonts
intl: ^0.19.0                         # Internationalization
cached_network_image: ^3.3.0          # Image Caching
smooth_page_indicator: ^1.1.0         # Page Indicators
flutter_svg: ^2.0.7                   # SVG Support
uuid: ^4.0.0                          # UUID Generation
permission_handler: ^11.4.4           # Permissions
geolocator: ^9.0.2                    # Location Services
```

## Theme System

The app uses a comprehensive theming system with predefined colors, spacing, typography, and components.

### Colors
- **Primary**: Black (#000000)
- **Secondary**: White (#FFFFFF)
- **Accent**: Green (#00D084)
- **Success**: Green gradient
- **Error**: Red (#FF4444)
- **Warning**: Orange (#FFA500)

### Spacing
- xs: 4px
- sm: 8px
- md: 16px
- lg: 24px
- xl: 32px
- 2xl: 48px

### Typography
- Heading XL, Lg, Md, Sm
- Body Lg, Md, Sm
- Label Lg, Md, Sm

## Navigation

All navigation is handled through GetX named routes defined in `app_routes.dart`:

```dart
Get.toNamed(AppRoutes.newDelivery);
Get.offAllNamed(AppRoutes.home);
Get.back();
```

## State Management Example

```dart
// Controller
class HomeController extends GetxController {
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxList<DeliveryOrder> recentOrders = RxList<DeliveryOrder>();
  
  void loadUserData() {
    // Load data
    currentUser.value = userData;
  }
}

// View
Obx(() {
  return Text(controller.currentUser.value?.name ?? 'Loading');
});
```

## Screens Overview

### Splash Screen
- 3-second animated splash with logo and slogan
- Smooth fade and scale transitions
- Auto-navigates to onboarding

### Onboarding
- 4-page carousel
- Floating icon animations
- Smooth page transitions
- Next/Back/Get Started buttons

### Home Screen
- Welcome message
- Quick action buttons (New Delivery, Track)
- Stats cards (Wallet, Deliveries, Rating)
- Recent deliveries list
- Bottom navigation bar

### New Delivery
- Pickup location input
- Dropoff location input
- Package description
- Vehicle type selection (Bike, Car, Van)
- Special instructions
- Estimated price calculation

### Active Deliveries
- Tabbed interface (Active, Completed, Cancelled)
- Delivery cards with status
- Driver information
- Quick filtering

### Delivery Tracking
- Map placeholder
- Status badge
- Pickup & dropoff details
- Driver information with contact options
- Details & Timeline tabs
- Real-time status updates

### Wallet
- Balance display
- Add Money / Withdraw buttons
- Monthly earnings stats
- Transaction history

### Profile
- User profile card
- Stats summary
- Account settings
- Support options
- Logout functionality

## Customization

### Adding New Screens
1. Create a new screen in `lib/views/screens/`
2. Add route in `app_routes.dart`
3. Create corresponding controller if needed

### Modifying Theme
Edit `lib/themes/app_theme.dart` to change colors, spacing, and typography.

### Adding State
Create GetX controllers in `lib/controllers/` and use Rx observables.

## Best Practices

- Use Obx() for reactive UI updates
- Keep controllers focused on business logic
- Separate UI and business logic
- Use named routes for navigation
- Follow Material 3 design principles
- Use const constructors where possible
- Implement proper error handling

## Deployment

### Android
```bash
flutter build apk
# or
flutter build appbundle
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## Performance Optimization

- Use `const` constructors
- Implement lazy loading for lists
- Cache network images
- Use GetX dependency injection
- Optimize rebuild with Obx()

## Future Enhancements

- Real location tracking with Google Maps API
- Payment gateway integration (Stripe, PayPal)
- Push notifications
- In-app chat with drivers
- Advanced analytics
- Offline support
- Multiple language support

## Testing

```bash
flutter test
```

## Contributing

Feel free to fork, modify, and enhance this project!

## License

This project is open source and available under the MIT License.

## Support

For issues and feature requests, please reach out or create an issue.

---

**Built with ❤️ using Flutter & GetX**
