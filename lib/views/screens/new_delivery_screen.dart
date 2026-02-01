import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class NewDeliveryScreen extends StatefulWidget {
  const NewDeliveryScreen({Key? key}) : super(key: key);

  @override
  State<NewDeliveryScreen> createState() => _NewDeliveryScreenState();
}

class _NewDeliveryScreenState extends State<NewDeliveryScreen> {
  final TextEditingController pickupController = TextEditingController();
  final TextEditingController dropoffController = TextEditingController();
  final TextEditingController itemsController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String selectedVehicle = 'bike';
  double estimatedPrice = 0.0;

  @override
  void dispose() {
    pickupController.dispose();
    dropoffController.dispose();
    itemsController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void _calculatePrice() {
    setState(() {
      estimatedPrice = 5.00 + (selectedVehicle == 'bike' ? 0 : 2.00);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'Schedule Delivery',
          style: AppTheme.h3,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pickup Location
              Text(
                'Pickup Location',
                style: AppTheme.label,
              ),
              const SizedBox(height: AppTheme.md),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: TextField(
                  controller: pickupController,
                  decoration: InputDecoration(
                    hintText: 'Enter pickup address',
                    hintStyle: AppTheme.body.copyWith(
                      color: AppTheme.textLighter,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(
                      AppTheme.lg,
                    ),
                    prefixIcon: const Icon(
                      Icons.location_on_outlined,
                      color: AppTheme.textLight,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Dropoff Location
              Text(
                'Dropoff Location',
                style: AppTheme.label,
              ),
              const SizedBox(height: AppTheme.md),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: TextField(
                  controller: dropoffController,
                  decoration: InputDecoration(
                    hintText: 'Enter dropoff address',
                    hintStyle: AppTheme.body.copyWith(
                      color: AppTheme.textLighter,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(
                      AppTheme.lg,
                    ),
                    prefixIcon: const Icon(
                      Icons.location_on,
                      color: AppTheme.accent,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Package Items
              Text(
                'Package Items',
                style: AppTheme.label,
              ),
              const SizedBox(height: AppTheme.md),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: TextField(
                  controller: itemsController,
                  decoration: InputDecoration(
                    hintText: 'Describe what you are delivering',
                    hintStyle: AppTheme.body.copyWith(
                      color: AppTheme.textLighter,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(
                      AppTheme.lg,
                    ),
                  ),
                  maxLines: 3,
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Vehicle Type
              Text(
                'Vehicle Type',
                style: AppTheme.label,
              ),
              const SizedBox(height: AppTheme.md),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedVehicle = 'bike';
                        });
                        _calculatePrice();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedVehicle == 'bike'
                              ? AppTheme.accent
                              : AppTheme.surface,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                          border: Border.all(
                            color: selectedVehicle == 'bike'
                                ? AppTheme.accent
                                : AppTheme.border,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppTheme.lg,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.two_wheeler,
                              color: selectedVehicle == 'bike'
                                  ? AppTheme.primary
                                  : AppTheme.textLight,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Bike',
                              style: AppTheme.labelSmall.copyWith(
                                color: selectedVehicle == 'bike'
                                    ? AppTheme.primary
                                    : AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedVehicle = 'car';
                        });
                        _calculatePrice();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedVehicle == 'car'
                              ? AppTheme.accent
                              : AppTheme.surface,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                          border: Border.all(
                            color: selectedVehicle == 'car'
                                ? AppTheme.accent
                                : AppTheme.border,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppTheme.lg,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.directions_car,
                              color: selectedVehicle == 'car'
                                  ? AppTheme.primary
                                  : AppTheme.textLight,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Car',
                              style: AppTheme.labelSmall.copyWith(
                                color: selectedVehicle == 'car'
                                    ? AppTheme.primary
                                    : AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedVehicle = 'van';
                        });
                        _calculatePrice();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selectedVehicle == 'van'
                              ? AppTheme.accent
                              : AppTheme.surface,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                          border: Border.all(
                            color: selectedVehicle == 'van'
                                ? AppTheme.accent
                                : AppTheme.border,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppTheme.lg,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.local_shipping,
                              color: selectedVehicle == 'van'
                                  ? AppTheme.primary
                                  : AppTheme.textLight,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Van',
                              style: AppTheme.labelSmall.copyWith(
                                color: selectedVehicle == 'van'
                                    ? AppTheme.primary
                                    : AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppTheme.xl),

              // Special Instructions
              Text(
                'Special Instructions (Optional)',
                style: AppTheme.label,
              ),
              const SizedBox(height: AppTheme.md),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: TextField(
                  controller: notesController,
                  decoration: InputDecoration(
                    hintText: 'Add any special notes...',
                    hintStyle: AppTheme.body.copyWith(
                      color: AppTheme.textLighter,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(
                      AppTheme.lg,
                    ),
                  ),
                  maxLines: 3,
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Estimated Price
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.success,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                padding: const EdgeInsets.all(AppTheme.lg),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Estimated Cost',
                          style: AppTheme.bodySmall.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${estimatedPrice > 0 ? estimatedPrice.toStringAsFixed(2) : "5.00"}',
                          style: AppTheme.h2.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.local_offer,
                      color: Colors.white30,
                      size: 48,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Confirm Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.snackbar(
                      'Success',
                      'Delivery scheduled! Drivers are looking...',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: AppTheme.accent,
                      colorText: AppTheme.primary,
                    );
                    Future.delayed(const Duration(seconds: 2), () {
                      Get.back();
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    padding: const EdgeInsets.symmetric(
                      vertical: AppTheme.lg,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusMd),
                    ),
                  ),
                  child: Text(
                    'Confirm Delivery',
                    style: AppTheme.label.copyWith(
                      color: AppTheme.primary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.xl),
            ],
          ),
        ),
      ),
    );
  }
}
