import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class DeliveryDetailScreen extends StatelessWidget {
  const DeliveryDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: Text('Delivery Detail', style: AppTheme.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoCard(
              title: 'Route',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RouteRow(title: 'Pickup', value: '25 Market Street'),
                  const SizedBox(height: AppTheme.md),
                  _RouteRow(title: 'Dropoff', value: '890 Pine Avenue'),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.lg),
            _InfoCard(
              title: 'Courier',
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppTheme.border,
                    child: const Icon(Icons.person),
                  ),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alex Rivera', style: AppTheme.label),
                        const SizedBox(height: 4),
                        Text('Van • 4.9 ⭐', style: AppTheme.bodySmall),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                    ),
                    child: Text('Contact', style: AppTheme.labelSmall.copyWith(color: AppTheme.primary)),
                  )
                ],
              ),
            ),
            const SizedBox(height: AppTheme.lg),
            _InfoCard(
              title: 'Payment',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Fare', style: AppTheme.bodySmall),
                  Text('\$18.50', style: AppTheme.h3),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.lg),
            _InfoCard(
              title: 'Timeline',
              child: Column(
                children: const [
                  _TimelineRow(text: 'Order placed', time: '09:20 AM'),
                  _TimelineRow(text: 'Driver assigned', time: '09:24 AM'),
                  _TimelineRow(text: 'Out for delivery', time: '09:40 AM'),
                  _TimelineRow(text: 'Delivered', time: '10:10 AM'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _InfoCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.label),
          const SizedBox(height: AppTheme.md),
          child,
        ],
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  final String title;
  final String value;

  const _RouteRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: AppTheme.accent,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: AppTheme.md),
        Expanded(
          child: Text('$title: $value', style: AppTheme.bodySmall),
        ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final String text;
  final String time;

  const _TimelineRow({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: AppTheme.bodySmall),
          Text(time, style: AppTheme.labelSmall),
        ],
      ),
    );
  }
}
