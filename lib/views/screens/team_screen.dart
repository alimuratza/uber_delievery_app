import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Team & Roles', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.person_add_alt)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppTheme.lg),
        children: const [
          _TeamTile(name: 'Kylie Woods', role: 'Dispatcher', status: 'Online'),
          _TeamTile(name: 'Ravi Patel', role: 'Fleet Manager', status: 'Away'),
          _TeamTile(name: 'Sophia Kim', role: 'Support Lead', status: 'Online'),
          _TeamTile(name: 'Leo Carter', role: 'Finance', status: 'Offline'),
        ],
      ),
    );
  }
}

class _TeamTile extends StatelessWidget {
  final String name;
  final String role;
  final String status;

  const _TeamTile({required this.name, required this.role, required this.status});

  @override
  Widget build(BuildContext context) {
    final statusColor = status == 'Online'
        ? AppTheme.success
        : status == 'Away'
            ? AppTheme.warning
            : AppTheme.textLighter;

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
          const CircleAvatar(child: Icon(Icons.person)),
          const SizedBox(width: AppTheme.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTheme.label),
                const SizedBox(height: 4),
                Text(role, style: AppTheme.bodySmall),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Text(status, style: AppTheme.labelSmall.copyWith(color: statusColor)),
          )
        ],
      ),
    );
  }
}
