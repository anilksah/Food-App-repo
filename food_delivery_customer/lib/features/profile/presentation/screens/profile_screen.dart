import 'package:flutter/material.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                SizedBox(height: 16),
                Text(
                  'Aneal Pradhan',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                Text('+977-9800000000', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _ProfileOption(icon: Icons.edit_outlined, title: 'Edit Profile', onTap: () {}),
          _ProfileOption(icon: Icons.shopping_bag_outlined, title: 'My Orders', onTap: () {}),
          _ProfileOption(icon: Icons.location_on_outlined, title: 'Manage Addresses', onTap: () {}),
          _ProfileOption(icon: Icons.payment_outlined, title: 'Payment Methods', onTap: () {}),
          const Divider(height: 32),
          _ProfileOption(icon: Icons.help_outline, title: 'Help & Support', onTap: () {}),
          _ProfileOption(icon: Icons.info_outline, title: 'About Us', onTap: () {}),
          _ProfileOption(
            icon: Icons.logout, 
            title: 'Logout', 
            onTap: () {}, 
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: color ?? AppColors.textPrimaryLight),
      title: Text(
        title,
        style: TextStyle(color: color),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }
}
