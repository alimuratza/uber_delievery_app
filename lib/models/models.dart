// User Model
class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImage;
  final List<String> savedAddresses;
  final String? homeAddress;
  final String? workAddress;
  final double rating;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.profileImage = '',
    this.savedAddresses = const [],
    this.homeAddress,
    this.workAddress,
    this.rating = 5.0,
  });
}

// Delivery Order Model
class DeliveryOrder {
  final String id;
  final String pickupAddress;
  final String dropoffAddress;
  final String pickupCoordinates;
  final String dropoffCoordinates;
  final String status; // pending, accepted, in_transit, delivered, cancelled
  final double distance;
  final double estimatedFare;
  final double actualFare;
  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? deliveredAt;
  final String? driverName;
  final String? driverImage;
  final double? driverRating;
  final String? vehicleType; // bike, car, van
  final String? trackingUrl;
  final List<String> items;
  final String specialInstructions;

  DeliveryOrder({
    required this.id,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.pickupCoordinates,
    required this.dropoffCoordinates,
    this.status = 'pending',
    required this.distance,
    required this.estimatedFare,
    this.actualFare = 0.0,
    required this.createdAt,
    this.acceptedAt,
    this.deliveredAt,
    this.driverName,
    this.driverImage,
    this.driverRating,
    this.vehicleType,
    this.trackingUrl,
    this.items = const [],
    this.specialInstructions = '',
  });
}

// Driver Model
class Driver {
  final String id;
  final String name;
  final String image;
  final double rating;
  final int totalDeliveries;
  final String vehicleType;
  final String vehicleNumber;
  final bool isOnline;
  final double latitude;
  final double longitude;

  Driver({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.totalDeliveries,
    required this.vehicleType,
    required this.vehicleNumber,
    this.isOnline = true,
    required this.latitude,
    required this.longitude,
  });
}

// Promo/Coupon Model
class Coupon {
  final String id;
  final String code;
  final String description;
  final double discountPercent;
  final double? maxDiscount;
  final double minOrderAmount;
  final DateTime expiryDate;
  final bool isUsed;

  Coupon({
    required this.id,
    required this.code,
    required this.description,
    required this.discountPercent,
    this.maxDiscount,
    this.minOrderAmount = 0.0,
    required this.expiryDate,
    this.isUsed = false,
  });
}

// Payment Method Model
class PaymentMethod {
  final String id;
  final String type; // credit_card, debit_card, upi, wallet
  final String lastFour;
  final String cardholderName;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.lastFour,
    required this.cardholderName,
    this.isDefault = false,
  });
}
