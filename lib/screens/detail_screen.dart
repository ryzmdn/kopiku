import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/models/cart_model.dart';
import 'package:kopiku/providers/cart_provider.dart';
import 'package:kopiku/providers/auth_provider.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/widgets/custom_button.dart';

class DetailScreen extends StatefulWidget {
  final MenuModel menu;
  const DetailScreen({super.key, required this.menu});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String selectedSize = 'Medium';
  int selectedSugar = 100;

  final List<String> sizes = ['Small', 'Medium', 'Large'];
  final List<int> sugars = [0, 25, 50, 75, 100];

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(widget.menu.imageUrl, fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.menu.name, style: AppTextStyles.title.copyWith(fontSize: 24)),
                      Text('Rp ${widget.menu.price.toInt()}', style: AppTextStyles.title.copyWith(color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(' ${widget.menu.rating} ', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                      Text('(Statis)', style: AppTextStyles.body.copyWith(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('Deskripsi', style: AppTextStyles.subtitle),
                  const SizedBox(height: 8),
                  Text(widget.menu.description, style: AppTextStyles.body),
                  const SizedBox(height: 24),
                  Text('Pilih Ukuran', style: AppTextStyles.subtitle),
                  const SizedBox(height: 12),
                  Row(
                    children: sizes.map((size) {
                      bool isSelected = selectedSize == size;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ChoiceChip(
                          label: Text(size),
                          selected: isSelected,
                          onSelected: (val) => setState(() => selectedSize = size),
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.primary),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text('Level Gula (%)', style: AppTextStyles.subtitle),
                  const SizedBox(height: 12),
                  Row(
                    children: sugars.map((sugar) {
                      bool isSelected = selectedSugar == sugar;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ChoiceChip(
                          label: Text('$sugar%'),
                          selected: isSelected,
                          onSelected: (val) => setState(() => selectedSugar = sugar),
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.primary),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: widget.menu.isAvailable ? 'Tambah ke Keranjang' : 'Stok Tidak Tersedia',
                    onPressed: !widget.menu.isAvailable ? () {} : () async {
                      if (authProvider.user != null) {
                        await cartProvider.addToCart(
                          authProvider.user!.uid,
                          CartModel(
                            menuId: widget.menu.id,
                            name: widget.menu.name,
                            price: widget.menu.price,
                            quantity: 1,
                            size: selectedSize,
                            sugar: selectedSugar,
                            imageUrl: widget.menu.imageUrl,
                          ),
                        );
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Berhasil ditambahkan ke keranjang')),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}