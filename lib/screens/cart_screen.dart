import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/providers/cart_provider.dart';
import 'package:kopiku/providers/auth_provider.dart';
import 'package:kopiku/models/order_model.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/widgets/cart_item.dart';
import 'package:kopiku/widgets/custom_button.dart';

import 'package:kopiku/widgets/empty_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final userId = authProvider.user?.uid ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),
      body: userId.isEmpty
          ? const EmptyState(
              title: 'Belum Login',
              message: 'Silakan login untuk mulai memesan kopi favoritmu.',
              icon: Icons.login,
            )
          : Column(
              children: [
                Expanded(
                  child: cartProvider.items.isEmpty
                      ? const EmptyState(
                          title: 'Keranjang Kosong',
                          message: 'Sepertinya Anda belum memilih kopi apa pun.',
                          icon: Icons.shopping_cart_outlined,
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(24),
                          itemCount: cartProvider.items.length,
                          itemBuilder: (context, index) {
                            final item = cartProvider.items[index];
                            return CartItemWidget(
                              item: item,
                              onIncrement: () => cartProvider.updateQuantity(
                                  userId, index, item.quantity + 1),
                              onDecrement: () => cartProvider.updateQuantity(
                                  userId, index, item.quantity - 1),
                              onDelete: () => cartProvider.updateQuantity(userId, index, 0),
                            );
                          },
                        ),
                ),
                if (cartProvider.items.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total Bayar', style: AppTextStyles.subtitle),
                            Text(
                              'Rp ${cartProvider.totalPrice.toInt()}',
                              style: AppTextStyles.title.copyWith(color: AppColors.primary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        CustomButton(
                          text: 'CHECKOUT SEKARANG',
                          isLoading: cartProvider.isLoading,
                          onPressed: () async {
                            final order = OrderModel(
                              id: '',
                              userId: userId,
                              items: cartProvider.items,
                              totalAmount: cartProvider.totalPrice,
                              status: 'Menunggu',
                              createdAt: DateTime.now(),
                            );
                            await cartProvider.checkout(order);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Pesanan berhasil dibuat!')),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}
