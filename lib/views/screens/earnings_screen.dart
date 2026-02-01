import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Earnings', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.xl),
              decoration: BoxDecoration(
                color: AppTheme.success,
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Earnings',
                      style: AppTheme.labelSmall.copyWith(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text('\$4,820.50',
                      style: AppTheme.h2.copyWith(color: Colors.white)),
                  const SizedBox(height: 8),
                  Text('This month',
                      style: AppTheme.bodySmall.copyWith(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            Text('Breakdown', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            const _BreakdownTile(label: 'Delivery fees', value: '\$3,980.00'),
            const _BreakdownTile(label: 'Tips', value: '\$620.50'),
            const _BreakdownTile(label: 'Incentives', value: '\$220.00'),
            const SizedBox(height: AppTheme.xl),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  padding: const EdgeInsets.symmetric(vertical: AppTheme.lg),
                ),
                child: Text('Withdraw',
                    style: AppTheme.label.copyWith(color: AppTheme.primary)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _BreakdownTile extends StatelessWidget {
  final String label;
  final String value;

  const _BreakdownTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.md),
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTheme.bodySmall)),
          Text(value, style: AppTheme.label),
        ],
      ),
    );
  }
}
