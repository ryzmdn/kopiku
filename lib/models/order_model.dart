import 'package:kopiku/models/cart_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<CartModel> items;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final String? paymentProofUrl;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.paymentProofUrl,
  });

  factory OrderModel.fromMap(Map<String, dynamic> data, String documentId) {
    return OrderModel(
      id: documentId,
      userId: data['userId'] ?? '',
      items: (data['items'] as List? ?? [])
          .map((item) => CartModel.fromMap(Map<String, dynamic>.from(item)))
          .toList(),
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      status: data['status'] ?? 'Menunggu',
      createdAt: data['createdAt'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(data['createdAt']) 
          : DateTime.now(),
      paymentProofUrl: data['paymentProofUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'paymentProofUrl': paymentProofUrl,
    };
  }
}