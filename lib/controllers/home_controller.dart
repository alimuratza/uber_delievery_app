import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/models.dart';

class HomeController extends GetxController {
  // Observable variables
  final Rx<User?> currentUser = Rx<User?>(null);
  final RxList<DeliveryOrder> recentOrders = RxList<DeliveryOrder>();
  final RxDouble walletBalance = RxDouble(250.50);
  final RxInt totalDeliveries = RxInt(0);
  final RxDouble averageRating = RxDouble(4.8);
  final RxBool isLoading = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    loadUserData();
    loadRecentOrders();
  }

  void loadUserData() {
    isLoading.value = true;
    try {
      // Simulate API call
      Future.delayed(const Duration(milliseconds: 500), () {
        currentUser.value = User(
          id: '1',
          name: 'John Doe',
          email: 'john@example.com',
          phone: '+1 234 567 8900',
          profileImage:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
          homeAddress: '123 Main St, City, State',
          rating: 4.8,
        );
        isLoading.value = false;
      });
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load user data');
    }
  }

  void loadRecentOrders() {
    try {
      recentOrders.value = [
        DeliveryOrder(
          id: '1',
          pickupAddress: '456 Oak Ave',
          dropoffAddress: '789 Pine Rd',
          pickupCoordinates: '40.7128,-74.0060',
          dropoffCoordinates: '40.7580,-73.9855',
          status: 'delivered',
          distance: 5.2,
          estimatedFare: 12.50,
          actualFare: 12.50,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          deliveredAt: DateTime.now().subtract(const Duration(days: 1)),
          driverName: 'Mike Johnson',
          driverRating: 4.9,
          vehicleType: 'car',
        ),
        DeliveryOrder(
          id: '2',
          pickupAddress: '321 Elm St',
          dropoffAddress: '654 Maple Ln',
          pickupCoordinates: '40.7128,-74.0060',
          dropoffCoordinates: '40.7489,-73.9680',
          status: 'in_transit',
          distance: 3.8,
          estimatedFare: 9.99,
          actualFare: 0.0,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          driverName: 'Sarah Williams',
          driverRating: 4.7,
          vehicleType: 'bike',
        ),
      ];
      totalDeliveries.value = 45;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders');
    }
  }

  String getStatusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'accepted':
        return 'Accepted';
      case 'in_transit':
        return 'In Transit';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return const Color(0xFFFFA500);
      case 'accepted':
        return const Color(0xFF0066FF);
      case 'in_transit':
        return const Color(0xFF9B59B6);
      case 'delivered':
        return const Color(0xFF00D084);
      case 'cancelled':
        return const Color(0xFFFF4444);
      default:
        return const Color(0xFF6B6B6B);
    }
  }
}
