import 'package:flutter/material.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/screens/admin/manage_menu_screen.dart';
import 'package:kopiku/screens/admin/manage_orders_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> adminMenus = [
      {
        'title': 'Kelola Menu',
        'icon': Icons.restaurant_menu,
        'screen': const ManageMenuScreen(),
        'color': Colors.orange,
      },
      {
        'title': 'Pesanan Masuk',
        'icon': Icons.shopping_cart_checkout,
        'screen': const ManageOrdersScreen(),
        'color': Colors.blue,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Panel Merchant')),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: adminMenus.length,
        itemBuilder: (context, index) {
          final item = adminMenus[index];
          return InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => item['screen'])),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item['icon'], size: 40, color: item['color']),
                  const SizedBox(height: 12),
                  Text(item['title'], style: AppTextStyles.subtitle),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
