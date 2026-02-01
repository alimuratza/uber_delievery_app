import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Payment Methods', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.add_card))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          children: [
            _PaymentCard(title: 'Visa', number: '**** 2341', isPrimary: true),
            _PaymentCard(title: 'Mastercard', number: '**** 8850', isPrimary: false),
            _PaymentCard(title: 'Corporate Account', number: 'Monthly billing', isPrimary: false),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final String title;
  final String number;
  final bool isPrimary;

  const _PaymentCard({required this.title, required this.number, required this.isPrimary});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.lg),
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.credit_card, size: 28),
          const SizedBox(width: AppTheme.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTheme.label),
                const SizedBox(height: 4),
                Text(number, style: AppTheme.bodySmall),
              ],
            ),
          ),
          if (isPrimary)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Text('Primary', style: AppTheme.labelSmall.copyWith(color: AppTheme.accent)),
            ),
        ],
      ),
    );
  }
}
