import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/providers/auth_provider.dart';
import 'package:kopiku/services/firestore_service.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/widgets/menu_card.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text('Menu Favorit')),
      body: authProvider.user == null
          ? const Center(child: Text('Silakan login terlebih dahulu'))
          : StreamBuilder<List<MenuModel>>(
              stream: firestoreService.getFavorites(authProvider.user!.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Belum ada menu favorit'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) => MenuCard(menu: snapshot.data![index]),
                );
              },
            ),
    );
  }
}
