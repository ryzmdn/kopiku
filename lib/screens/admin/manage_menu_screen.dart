import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/providers/menu_provider.dart';
import 'package:kopiku/services/firestore_service.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/screens/admin/edit_menu_screen.dart';

class ManageMenuScreen extends StatelessWidget {
  const ManageMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuProvider = Provider.of<MenuProvider>(context);
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Menu'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditMenuScreen())),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: menuProvider.menus.length,
        itemBuilder: (context, index) {
          final menu = menuProvider.menus[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Image.network(menu.imageUrl, width: 50, height: 50, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.coffee)),
              title: Text(menu.name),
              subtitle: Text('Rp ${menu.price.toInt()}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EditMenuScreen(menu: menu))),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      bool confirm = await showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Hapus Menu?'),
                          content: const Text('Tindakan ini tidak dapat dibatalkan.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
                            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus', style: TextStyle(color: Colors.red))),
                          ],
                        ),
                      ) ?? false;
                      if (confirm) await firestoreService.deleteMenu(menu.id);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
