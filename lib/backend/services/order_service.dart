import 'package:mongo_dart/mongo_dart.dart';
import '../database/mongo_service.dart';
import '../models/client/orderModel.dart';

class BackendOrderService {
  static Future<List<Map<String, dynamic>>> fetchUserOrders(String userId) async {
    final orders = await MongoService.orders
        .find(where.eq("userId", ObjectId.fromHexString(userId)).sortBy("createdAt", descending: true))
        .toList();
    return orders;
  }

  static Future<List<Map<String, dynamic>>> fetchAllOrdersAdmin() async {
    final orders = await MongoService.orders
        .find(where.sortBy("createdAt", descending: true))
        .toList();
    return orders;
  }

  static Future<Map<String, dynamic>> createOrder({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    final order = OrderModel.fromJson(data);
    final orderId = order.id ?? ObjectId();

    final orderDoc = order.toJson();
    orderDoc["_id"] = orderId;
    orderDoc["userId"] = ObjectId.fromHexString(userId);

    // Convert product IDs in items to ObjectId
    final List productsDoc = orderDoc["products"] as List;
    for (var p in productsDoc) {
      if (p["productId"] != null) {
        p["productId"] = parseObjectId(p["productId"]);
      }
    }

    if (orderDoc["couponApplied"] != null) {
      orderDoc["couponApplied"] = parseObjectId(orderDoc["couponApplied"]);
    }

    // Insert order document
    await MongoService.orders.insertOne(orderDoc);

    // Update products stock
    for (var item in order.products) {
      await MongoService.products.updateOne(
        where.id(item.productId),
        modify.inc("stock", -item.quantity),
      );
    }

    // Clear cart for user
    await MongoService.cart.updateOne(
      where.eq("userId", ObjectId.fromHexString(userId)),
      modify.set("products", []),
    );

    return orderDoc;
  }

  static Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    final result = await MongoService.orders.updateOne(
      where.id(ObjectId.fromHexString(orderId)),
      modify.set("orderStatus", newStatus),
    );
    return result.isSuccess;
  }
}
