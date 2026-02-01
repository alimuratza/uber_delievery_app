import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class SupportCenterScreen extends StatelessWidget {
  const SupportCenterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Support Center', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.lg),
        children: [
          _HelpCard(title: 'Live Chat', subtitle: 'Talk to a support agent', icon: Icons.chat_bubble_outline),
          _HelpCard(title: 'Call Support', subtitle: 'We are available 24/7', icon: Icons.call_outlined),
          _HelpCard(title: 'Email Us', subtitle: 'support@uberdeliver.com', icon: Icons.email_outlined),
          const SizedBox(height: AppTheme.xl),
          Text('Popular topics', style: AppTheme.label),
          const SizedBox(height: AppTheme.md),
          const _TopicTile(title: 'Refund requests'),
          const _TopicTile(title: 'Cancel a delivery'),
          const _TopicTile(title: 'Driver delays'),
          const _TopicTile(title: 'Payment issues'),
        ],
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _HelpCard({required this.title, required this.subtitle, required this.icon});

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
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(icon, color: AppTheme.accent),
          ),
          const SizedBox(width: AppTheme.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTheme.label),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  final String title;

  const _TopicTile({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.md),
      child: Row(
        children: [
          const Icon(Icons.help_outline, size: 18, color: AppTheme.textLighter),
          const SizedBox(width: AppTheme.md),
          Expanded(child: Text(title, style: AppTheme.bodySmall)),
          const Icon(Icons.chevron_right, size: 18, color: AppTheme.textLighter),
        ],
      ),
    );
  }
}
