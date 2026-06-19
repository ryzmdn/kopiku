import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kopiku/providers/auth_provider.dart';
import 'package:kopiku/services/firestore_service.dart';
import 'package:kopiku/models/order_model.dart';
import 'package:kopiku/shared/theme.dart';

import 'package:kopiku/widgets/empty_state.dart';

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:kopiku/services/storage_service.dart';
import 'package:kopiku/widgets/empty_state.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final ImagePicker _picker = ImagePicker();
  final StorageService _storageService = StorageService();
  final FirestoreService _firestoreService = FirestoreService();

  Future<void> _uploadProof(String orderId) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sedang mengunggah bukti...')),
      );

      String? url = await _storageService.uploadImage(
        'payment_proofs/$orderId.jpg',
        File(image.path),
      );

      if (url != null) {
        await _firestoreService.updatePaymentProof(orderId, url);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Bukti pembayaran berhasil diunggah.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userId = authProvider.user?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pesanan')),
      body: userId.isEmpty
          ? const EmptyState(
              title: 'Akses Dibatasi',
              message: 'Login untuk melihat riwayat pesanan Anda.',
              icon: Icons.history_toggle_off,
            )
          : StreamBuilder<List<OrderModel>>(
              stream: _firestoreService.getOrders(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const EmptyState(
                    title: 'Belum Ada Pesanan',
                    message: 'Ayo buat pesanan pertama Anda sekarang!',
                    icon: Icons.receipt_long,
                  );
                }

                final orders = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.secondary),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Order #${order.id.substring(0, 5).toUpperCase()}',
                                style: AppTextStyles.subtitle,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(order.status).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  order.status,
                                  style: TextStyle(
                                    color: _getStatusColor(order.status),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          ...order.items.map((item) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text('${item.quantity}x ${item.name} (${item.size})'),
                              )),
                          const Divider(height: 24),
                          if (order.status == 'Menunggu' && order.paymentProofUrl == null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: () => _uploadProof(order.id),
                                  icon: const Icon(Icons.upload_file),
                                  label: const Text('Unggah Bukti Bayar'),
                                ),
                              ),
                            )
                          else if (order.paymentProofUrl != null)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 16),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.green, size: 16),
                                  SizedBox(width: 8),
                                  Text('Bukti Bayar Sudah Terunggah', style: TextStyle(color: Colors.green, fontSize: 12)),
                                ],
                              ),
                            ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                order.createdAt.toString().substring(0, 16),
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                              Text(
                                'Total: Rp ${order.totalAmount.toInt()}',
                                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Diproses':
        return Colors.blue;
      case 'Selesai':
        return Colors.green;
      case 'Batal':
        return Colors.red;
      default:
        return AppColors.primary;
    }
  }
}
