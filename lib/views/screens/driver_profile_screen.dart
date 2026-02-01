import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Driver Profile', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.xl),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                children: [
                  const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 42)),
                  const SizedBox(height: AppTheme.md),
                  Text('Alex Rivera', style: AppTheme.h3),
                  const SizedBox(height: 4),
                  Text('4.9 Rating • 2,130 deliveries', style: AppTheme.bodySmall),
                  const SizedBox(height: AppTheme.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _StatBlock(label: 'Acceptance', value: '98%'),
                      _StatBlock(label: 'On-time', value: '96%'),
                      _StatBlock(label: 'Cancellations', value: '1%'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            _DetailRow(label: 'Vehicle', value: 'Ford Transit Van'),
            _DetailRow(label: 'License Plate', value: 'NYC-2314'),
            _DetailRow(label: 'Member Since', value: '2019'),
            const SizedBox(height: AppTheme.xl),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  padding: const EdgeInsets.symmetric(vertical: AppTheme.lg),
                ),
                child: Text('Message Driver', style: AppTheme.label.copyWith(color: AppTheme.primary)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;

  const _StatBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTheme.label),
        const SizedBox(height: 4),
        Text(label, style: AppTheme.bodySmall),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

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
          Text(label, style: AppTheme.label),
          const Spacer(),
          Text(value, style: AppTheme.bodySmall),
        ],
      ),
    );
  }
}
