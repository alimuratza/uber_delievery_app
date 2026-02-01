# Architecture Guidelines - MVVM + GetX

## 📐 Architecture Overview

This project follows **MVVM (Model-View-ViewModel)** architecture with **GetX** for state management.

```
┌─────────────────────────────────────────────────────────┐
│                      PRESENTATION LAYER                 │
│  ┌──────────────────────────────────────────────────┐  │
│  │  Views (Screens & Widgets)                       │  │
│  │  - Home Screen                                   │  │
│  │  - New Delivery Screen                           │  │
│  │  - Delivery Tracking Screen                      │  │
│  │  - Wallet Screen                                 │  │
│  │  - Profile Screen                                │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
                        ↓ uses
┌─────────────────────────────────────────────────────────┐
│                  VIEW MODEL LAYER (GetX)                │
│  ┌──────────────────────────────────────────────────┐  │
│  │  Controllers (GetxController)                    │  │
│  │  - HomeController                                │  │
│  │  - Observable State (Rx variables)               │  │
│  │  - Business Logic Methods                        │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
                        ↓ uses
┌─────────────────────────────────────────────────────────┐
│                    MODEL LAYER                          │
│  ┌──────────────────────────────────────────────────┐  │
│  │  Data Models                                     │  │
│  │  - User                                          │  │
│  │  - DeliveryOrder                                 │  │
│  │  - Driver                                        │  │
│  │  - Coupon                                        │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
                        ↓ uses
┌─────────────────────────────────────────────────────────┐
│                  DATA LAYER (Ready)                     │
│  ┌──────────────────────────────────────────────────┐  │
│  │  Repositories (API/Database)                     │  │
│  │  - DeliveryRepository                            │  │
│  │  - UserRepository                                │  │
│  │  - PaymentRepository                             │  │
│  └──────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────┘
```

---

## 📂 File Organization

### Controllers (ViewModels)
```
lib/controllers/
└── home_controller.dart
    ├── State
    │   ├── Rx<User?> currentUser
    │   ├── RxList<DeliveryOrder> recentOrders
    │   ├── RxDouble walletBalance
    │   └── RxBool isLoading
    ├── Lifecycle
    │   └── onInit()
    └── Methods
        ├── loadUserData()
        ├── loadRecentOrders()
        ├── getStatusLabel()
        └── getStatusColor()
```

### Views/Screens
```
lib/views/screens/
├── splash_screen.dart       (Entry point)
├── onboarding_screen.dart   (Introduction)
├── home_screen.dart         (Main dashboard)
├── new_delivery_screen.dart (Create delivery)
├── active_deliveries_screen.dart (List deliveries)
├── delivery_tracking_screen.dart (Track delivery)
├── wallet_screen.dart       (Payments)
└── profile_screen.dart      (User profile)
```

### Widgets
```
lib/views/widgets/
├── delivery_card.dart       (Reusable card)
└── stat_card.dart           (Stat display)
```

### Models
```
lib/models/
└── models.dart
    ├── User
    ├── DeliveryOrder
    ├── Driver
    ├── Coupon
    └── PaymentMethod
```

---

## 🔄 Data Flow Example

### User Scenario: "Load Home Screen"

```
1. App Launches
   ↓
2. Splash Screen Shown (3 seconds)
   ↓
3. Onboarding Displayed
   ↓
4. User Taps "Get Started"
   ↓
5. Home Screen Rendered
   ↓
6. GetX put(HomeController()) initializes
   ↓
7. HomeController.onInit() called
   ↓
8. loadUserData() executes
   ↓
9. currentUser.value = userData
   ↓
10. Obx() widgets rebuild automatically
   ↓
11. UI shows user name & profile
```

---

## 🎯 Best Practices

### 1. Controllers
```dart
✅ DO:
- Keep controllers focused
- Use Rx variables for state
- Initialize in onInit()
- Dispose resources

❌ DON'T:
- Put UI logic in controllers
- Mix business logic with UI
- Store context in controller
- Forget to dispose resources
```

### 2. Views
```dart
✅ DO:
- Use Obx() for reactive updates
- Call controller methods
- Handle empty states
- Show loading indicators

❌ DON'T:
- Modify controller directly
- Create new controller instances
- Use setState
- Store complex logic
```

### 3. Models
```dart
✅ DO:
- Define clear data structures
- Use final properties
- Add fromJson/toJson if needed
- Document complex types

❌ DON'T:
- Add business logic
- Create circular dependencies
- Use mutable types
- Mix multiple concerns
```

---

## 📝 Code Examples

### Creating a Controller

```dart
import 'package:get/get.dart';

class DeliveryController extends GetxController {
  // Observable state
  final Rx<List<DeliveryOrder>> orders = Rx<List<DeliveryOrder>>([]);
  final RxBool isLoading = RxBool(false);
  final RxString errorMessage = RxString('');

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  // Business logic methods
  void fetchOrders() async {
    isLoading.value = true;
    try {
      // Fetch from repository
      final data = await repository.getOrders();
      orders.value = data;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Cleanup
    super.onClose();
  }
}
```

### Using in Screen

```dart
class DeliveryListScreen extends StatelessWidget {
  const DeliveryListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get or create controller
    final controller = Get.put(DeliveryController());

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return ErrorWidget(message: controller.errorMessage.value);
        }

        return ListView.builder(
          itemCount: controller.orders.value.length,
          itemBuilder: (context, index) {
            return DeliveryCard(
              order: controller.orders.value[index],
            );
          },
        );
      }),
    );
  }
}
```

---

## 🏗️ Repository Pattern

### Purpose
- Abstract data sources (API, Database, Cache)
- Provide single source of truth
- Easy to mock for testing

### Example Implementation

```dart
// Repository Interface
abstract class IDeliveryRepository {
  Future<List<DeliveryOrder>> fetchDeliveries();
  Future<DeliveryOrder> createDelivery(DeliveryOrder order);
  Future<bool> updateDelivery(DeliveryOrder order);
}

// Repository Implementation
class DeliveryRepository implements IDeliveryRepository {
  final ApiClient apiClient;
  final LocalDatabase database;

  DeliveryRepository({
    required this.apiClient,
    required this.database,
  });

  @override
  Future<List<DeliveryOrder>> fetchDeliveries() async {
    try {
      // Try remote API
      final data = await apiClient.get('/deliveries');
      return data.map((e) => DeliveryOrder.fromJson(e)).toList();
    } catch (e) {
      // Fallback to local database
      return database.getDeliveries();
    }
  }

  @override
  Future<DeliveryOrder> createDelivery(DeliveryOrder order) async {
    final response = await apiClient.post('/deliveries', order.toJson());
    return DeliveryOrder.fromJson(response);
  }

  @override
  Future<bool> updateDelivery(DeliveryOrder order) async {
    await apiClient.put('/deliveries/${order.id}', order.toJson());
    return true;
  }
}
```

---

## 🔌 Dependency Injection

### Setup in Main

```dart
void setupDependencies() {
  // Repositories
  Get.lazyPut<DeliveryRepository>(
    () => DeliveryRepository(),
  );

  // Controllers
  Get.lazyPut<DeliveryController>(
    () => DeliveryController(
      repository: Get.find<DeliveryRepository>(),
    ),
  );
}

void main() {
  setupDependencies();
  runApp(const UberDeliveryApp());
}
```

### Access in Screens

```dart
// Automatic initialization
final controller = Get.put(DeliveryController());

// Lazy initialization
final controller = Get.lazyPut(() => DeliveryController());

// Find existing instance
final controller = Get.find<DeliveryController>();
```

---

## 🧪 Testing with MVVM

### Testing Controllers

```dart
void main() {
  group('DeliveryController', () {
    late DeliveryController controller;
    late MockDeliveryRepository mockRepository;

    setUp(() {
      mockRepository = MockDeliveryRepository();
      controller = DeliveryController(
        repository: mockRepository,
      );
    });

    test('fetchDeliveries updates order list', () async {
      // Arrange
      final expectedOrders = [mockDeliveryOrder];
      when(mockRepository.fetchDeliveries())
          .thenAnswer((_) async => expectedOrders);

      // Act
      await controller.fetchOrders();

      // Assert
      expect(controller.orders.value, expectedOrders);
      expect(controller.isLoading.value, false);
    });
  });
}
```

---

## 🔄 State Management Patterns

### Single State
```dart
final RxBool isLoading = RxBool(false);

// Update
isLoading.value = true;

// Observe
Obx(() => isLoading.value ? Loading() : Content())
```

### List State
```dart
final RxList<Order> orders = RxList<Order>([]);

// Add
orders.add(newOrder);

// Remove
orders.removeWhere((e) => e.id == id);

// Update
orders[index] = updatedOrder;
```

### Nullable State
```dart
final Rx<User?> user = Rx<User?>(null);

// Set
user.value = userData;

// Observe
Obx(() => user.value?.name ?? 'No user')
```

---

## 🎨 UI Update Patterns

### Full Rebuild
```dart
Obx(() => Text(controller.name.value))
```

### Conditional Rendering
```dart
Obx(() {
  if (controller.isLoading.value) {
    return const Loader();
  }
  return ListView(...)
})
```

### Multiple Observables
```dart
Obx(() {
  return Column(
    children: [
      Text(controller.user.value?.name ?? 'N/A'),
      Text('\$${controller.balance.value}'),
      Text('${controller.orders.value.length} orders'),
    ],
  );
})
```

---

## 🚀 Performance Tips

### 1. Use Lazy Loading
```dart
Get.lazyPut<DeliveryController>(
  () => DeliveryController(),
  fenix: true, // Recreate when removed
);
```

### 2. Scope Observables
```dart
// Bad - rebuilds entire screen
Obx(() => buildCompleteScreen(controller))

// Good - rebuilds only changed widget
Column(
  children: [
    Obx(() => Text(controller.name.value)),
    Obx(() => Text('${controller.balance.value}')),
  ],
)
```

### 3. Dispose Properly
```dart
@override
void onClose() {
  // Cancel subscriptions
  subscription?.cancel();
  timer?.cancel();
  super.onClose();
}
```

---

## 🔐 State Isolation

### Multi-instance Controllers
```dart
// Different instances for different screens
Get.put(DeliveryController(), tag: 'screen1');
Get.put(DeliveryController(), tag: 'screen2');

// Access specific instance
Get.find<DeliveryController>(tag: 'screen1');
```

---

## 📚 File Templates

### New Controller Template
```dart
import 'package:get/get.dart';

class <FeatureName>Controller extends GetxController {
  // Observable state
  final RxBool isLoading = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    // Initialize
  }

  @override
  void onClose() {
    // Cleanup
    super.onClose();
  }
}
```

### New Screen Template
```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class <FeatureName>Screen extends StatelessWidget {
  const <FeatureName>Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(<FeatureName>Controller());

    return Scaffold(
      body: Obx(() {
        return Container();
      }),
    );
  }
}
```

---

## 🎯 Common Patterns

### Loading Data
```dart
@override
void onInit() {
  super.onInit();
  loadData();
}

void loadData() async {
  isLoading.value = true;
  try {
    data.value = await repository.getData();
  } catch (e) {
    error.value = e.toString();
  } finally {
    isLoading.value = false;
  }
}
```

### Form Validation
```dart
final email = RxString('');
final emailError = RxString('');

void validateEmail() {
  if (email.value.isEmpty) {
    emailError.value = 'Email required';
  } else if (!email.value.contains('@')) {
    emailError.value = 'Invalid email';
  } else {
    emailError.value = '';
  }
}
```

### Search Implementation
```dart
final searchQuery = RxString('');

List<Item> get filteredItems {
  if (searchQuery.value.isEmpty) {
    return items;
  }
  return items.where((item) =>
    item.name.toLowerCase().contains(searchQuery.value.toLowerCase())
  ).toList();
}
```

---

## 📖 Summary

This MVVM + GetX architecture provides:

✅ **Clean Separation** - Clear layers and responsibilities  
✅ **Scalability** - Easy to add features  
✅ **Testability** - Simple to mock and test  
✅ **Maintainability** - Organized and understandable  
✅ **Reusability** - Components can be reused  
✅ **Performance** - Efficient state management  

Happy coding! 🚀
