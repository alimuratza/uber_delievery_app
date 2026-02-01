import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class OperationsScreen extends StatelessWidget {
  const OperationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Operations', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Operations hub', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            Wrap(
              spacing: AppTheme.lg,
              runSpacing: AppTheme.lg,
              children: const [
                _OpsTile(title: 'Fleet status', subtitle: '18 active vehicles'),
                _OpsTile(title: 'Route health', subtitle: '98% coverage'),
                _OpsTile(title: 'Incidents', subtitle: '2 open tickets'),
                _OpsTile(title: 'Quality checks', subtitle: '5 flagged'),
              ],
            ),
            const SizedBox(height: AppTheme.xl),
            Text('Today\'s timeline', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            const _TimelineRow(title: 'Peak hours', value: '12:00 PM - 2:00 PM'),
            const _TimelineRow(title: 'Fleet handoff', value: '4:00 PM'),
            const _TimelineRow(title: 'Night ops', value: '9:30 PM'),
          ],
        ),
      ),
    );
  }
}

class _OpsTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _OpsTile({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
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
          const SizedBox(height: 6),
          Text(subtitle, style: AppTheme.bodySmall),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final String title;
  final String value;

  const _TimelineRow({required this.title, required this.value});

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
          Expanded(child: Text(title, style: AppTheme.bodySmall)),
          Text(value, style: AppTheme.labelSmall),
        ],
      ),
    );
  }
}
