import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/providers/auth_provider.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/screens/about_screen.dart';

import 'package:kopiku/screens/admin/admin_home_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.userModel;

    final List<Map<String, dynamic>> menuItems = [
      {'icon': Icons.info_outline, 'title': 'Tentang Kopiku', 'screen': const AboutScreen()},
      {'icon': Icons.admin_panel_settings_outlined, 'title': 'Panel Merchant', 'screen': const AdminHomeScreen()},
      {'icon': Icons.settings_outlined, 'title': 'Pengaturan', 'screen': null},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.secondary,
              child: Icon(Icons.person, size: 50, color: AppColors.white),
            ),
            const SizedBox(height: 16),
            Text(user?.name ?? 'Guest', style: AppTextStyles.title),
            Text(user?.email ?? '-', style: AppTextStyles.body),
            const SizedBox(height: 32),
            ...menuItems.map((item) => ListTile(
                  leading: Icon(item['icon'], color: AppColors.primary),
                  title: Text(item['title'], style: AppTextStyles.body),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    if (item['screen'] != null) {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => item['screen']));
                    }
                  },
                )),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => authProvider.logout(),
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text('LOGOUT', style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
