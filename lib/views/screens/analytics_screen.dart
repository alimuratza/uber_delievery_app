import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Analytics', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.filter_alt_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Performance snapshot', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Delivery Volume',
                        style: AppTheme.labelSmall.copyWith(color: Colors.white70)),
                    const SizedBox(height: AppTheme.md),
                    Text('1,248',
                        style: AppTheme.h2.copyWith(color: Colors.white)),
                    const Spacer(),
                    Row(
                      children: [
                        _Chip(label: '+12% WoW'),
                        const SizedBox(width: AppTheme.md),
                        _Chip(label: 'Avg. 42 min'),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            Text('KPIs', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            Wrap(
              spacing: AppTheme.lg,
              runSpacing: AppTheme.lg,
              children: const [
                _KpiCard(title: 'On-time rate', value: '96%'),
                _KpiCard(title: 'Cancellations', value: '1.2%'),
                _KpiCard(title: 'Avg. rating', value: '4.9'),
                _KpiCard(title: 'New customers', value: '184'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;

  const _KpiCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.bodySmall),
          const SizedBox(height: 6),
          Text(value, style: AppTheme.h3),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;

  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      ),
      child: Text(
        label,
        style: AppTheme.labelSmall.copyWith(color: Colors.white),
      ),
    );
  }
}
