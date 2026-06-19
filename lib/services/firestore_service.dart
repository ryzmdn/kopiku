import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/models/cart_model.dart';
import 'package:kopiku/models/order_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<MenuModel>> getMenus() {
    return _db.collection('menu').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => MenuModel.fromMap(doc.data(), doc.id)).toList());
  }

  Future<void> toggleFavorite(String userId, String menuId) async {
    DocumentReference favRef = _db.collection('favorites').doc('${userId}_$menuId');
    DocumentSnapshot favDoc = await favRef.get();
    if (favDoc.exists) {
      await favRef.delete();
    } else {
      await favRef.set({
        'userId': userId,
        'menuId': menuId,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
    }
  }

  Stream<bool> isFavorite(String userId, String menuId) {
    return _db.collection('favorites').doc('${userId}_$menuId').snapshots().map((doc) => doc.exists);
  }

  Future<void> addToCart(String userId, CartModel item) async {
    DocumentReference cartRef = _db.collection('cart').doc(userId);
    DocumentSnapshot cartDoc = await cartRef.get();
    if (!cartDoc.exists) {
      await cartRef.set({
        'userId': userId,
        'items': [item.toMap()],
      });
    } else {
      List<dynamic> items = List.from((cartDoc.data() as Map<String, dynamic>)['items'] ?? []);
      int index = items.indexWhere((i) => 
        i['menuId'] == item.menuId && 
        i['size'] == item.size && 
        i['sugar'] == item.sugar
      );
      if (index != -1) {
        items[index]['quantity'] += item.quantity;
      } else {
        items.add(item.toMap());
      }
      await cartRef.update({'items': items});
    }
  }

  Stream<List<CartModel>> getCart(String userId) {
    return _db.collection('cart').doc(userId).snapshots().map((doc) {
      if (!doc.exists) return [];
      List<dynamic> items = (doc.data() as Map<String, dynamic>)['items'] ?? [];
      return items.map((i) => CartModel.fromMap(Map<String, dynamic>.from(i))).toList();
    });
  }

  Future<void> updateCartItem(String userId, int index, int quantity) async {
    DocumentReference cartRef = _db.collection('cart').doc(userId);
    DocumentSnapshot cartDoc = await cartRef.get();
    if (cartDoc.exists) {
      List<dynamic> items = List.from((cartDoc.data() as Map<String, dynamic>)['items'] ?? []);
      if (quantity <= 0) {
        items.removeAt(index);
      } else {
        items[index]['quantity'] = quantity;
      }
      await cartRef.update({'items': items});
    }
  }

  Future<void> placeOrder(OrderModel order) async {
    await _db.collection('orders').add(order.toMap());
    await _db.collection('cart').doc(order.userId).delete();
  }

  Stream<List<OrderModel>> getOrders(String userId) {
    return _db.collection('orders')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromMap(doc.data(), doc.id)).toList());
  }

  Stream<List<MenuModel>> getFavorites(String userId) {
    return _db.collection('favorites')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .asyncMap((snapshot) async {
          List<MenuModel> favoriteMenus = [];
          for (var doc in snapshot.docs) {
            String menuId = doc['menuId'];
            DocumentSnapshot menuDoc = await _db.collection('menu').doc(menuId).get();
            if (menuDoc.exists) {
              favoriteMenus.add(MenuModel.fromMap(menuDoc.data() as Map<String, dynamic>, menuDoc.id));
            }
          }
          return favoriteMenus;
        });
  }

  Future<void> updatePaymentProof(String orderId, String url) async {
    await _db.collection('orders').doc(orderId).update({'paymentProofUrl': url});
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _db.collection('orders').doc(orderId).update({'status': status});
  }

  Future<void> addMenu(MenuModel menu) async {
    await _db.collection('menu').add(menu.toMap());
  }

  Future<void> updateMenu(MenuModel menu) async {
    await _db.collection('menu').doc(menu.id).update(menu.toMap());
  }

  Future<void> deleteMenu(String menuId) async {
    await _db.collection('menu').doc(menuId).delete();
  }

  Stream<List<OrderModel>> getAllOrders() {
    return _db.collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromMap(doc.data(), doc.id)).toList());
  }
}