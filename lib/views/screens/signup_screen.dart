import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../routes/app_routes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({Key? key}) : super(key: key);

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
        title: Text('Create Account', style: AppTheme.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Build your delivery profile',
              style: AppTheme.body.copyWith(
                color: AppTheme.textLight,
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            _InputField(label: 'Full Name', hint: 'Jane Doe', icon: Icons.person),
            const SizedBox(height: AppTheme.lg),
            _InputField(label: 'Email', hint: 'you@example.com', icon: Icons.email_outlined),
            const SizedBox(height: AppTheme.lg),
            _InputField(label: 'Phone', hint: '+1 234 567 8900', icon: Icons.phone_outlined),
            const SizedBox(height: AppTheme.lg),
            _InputField(label: 'Password', hint: 'Create a strong password', icon: Icons.lock_outline, isPassword: true),
            const SizedBox(height: AppTheme.lg),
            _InputField(label: 'Confirm Password', hint: 'Repeat password', icon: Icons.lock_outline, isPassword: true),
            const SizedBox(height: AppTheme.xl),
            Row(
              children: [
                Checkbox(value: true, onChanged: (_) {}),
                Expanded(
                  child: Text(
                    'I agree to the Terms & Privacy Policy',
                    style: AppTheme.bodySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.xl),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.offAllNamed(AppRoutes.home),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  padding: const EdgeInsets.symmetric(vertical: AppTheme.lg),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                ),
                child: Text(
                  'Create Account',
                  style: AppTheme.label.copyWith(color: AppTheme.primary),
                ),
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? ', style: AppTheme.bodySmall),
                GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.login),
                  child: Text(
                    'Sign in',
                    style: AppTheme.labelSmall.copyWith(color: AppTheme.accent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;

  const _InputField({
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTheme.label),
        const SizedBox(height: AppTheme.md),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            filled: true,
            fillColor: AppTheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              borderSide: BorderSide(color: AppTheme.border),
            ),
          ),
        ),
      ],
    );
  }
}
