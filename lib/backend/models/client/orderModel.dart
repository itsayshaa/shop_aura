import 'package:mongo_dart/mongo_dart.dart';

ObjectId? parseObjectId(dynamic value) {
  if (value == null) return null;
  if (value is ObjectId) return value;
  if (value is String) {
    String hex = value.trim();
    if (hex.startsWith('ObjectId("') && hex.endsWith('")')) {
      hex = hex.substring(10, hex.length - 2);
    }
    return ObjectId.fromHexString(hex);
  }
  return null;
}

class OrderItemModel {
  ObjectId productId;
  String name;
  String image;
  String color;
  String size;
  double price;
  int quantity;
  double subtotal;

  
  OrderItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.color,
    required this.size,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: parseObjectId(json["productId"])!,
      name: json["name"] ?? "",
      image: json["image"] ?? "",
      color: json["color"] ?? "",
      size: json["size"] ?? "",
      price: (json["price"] as num).toDouble(),
      quantity: json["quantity"],
      subtotal: (json["subtotal"] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "productId": productId.toHexString(),
      "name": name,
      "image": image,
      "color": color,
      "size": size,
      "price": price,
      "quantity": quantity,
      "subtotal": subtotal,
    };
  }
}

class ShippingAddressModel {
  String fullName;
  String phone;
  String address;
  String city;
  String state;
  String pincode;
  String country;

  ShippingAddressModel({
    required this.fullName,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    this.country = "India",
  });

  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) {
    return ShippingAddressModel(
      fullName: json["fullName"] ?? "",
      phone: json["phone"] ?? "",
      address: json["address"] ?? "",
      city: json["city"] ?? "",
      state: json["state"] ?? "",
      pincode: json["pincode"] ?? "",
      country: json["country"] ?? "India",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "phone": phone,
      "address": address,
      "city": city,
      "state": state,
      "pincode": pincode,
      "country": country,
    };
  }
}

class OrderModel {
  ObjectId? id;

  ObjectId userId;
  int orderNumber;

  List<OrderItemModel> products;

  String paymentMethod;
  String paymentStatus;
  String orderStatus;

  ObjectId? couponApplied;

  double subTotal;
  double discount;
  double tax;
  double shipping;
  double totalAmount;

  ShippingAddressModel shippingAddress;

  DateTime? shipDate;

  bool refundRequested;
  String refundStatus;
  String refundReason;
  DateTime? refundDate;

  DateTime createdAt;
  DateTime updatedAt;

  OrderModel({
    this.id,
    required this.userId,
    required this.orderNumber,
    required this.products,
    required this.paymentMethod,
    this.paymentStatus = "Pending",
    this.orderStatus = "Pending",
    this.couponApplied,
    required this.subTotal,
    this.discount = 0,
    this.tax = 0,
    this.shipping = 0,
    required this.totalAmount,
    required this.shippingAddress,
    this.shipDate,
    this.refundRequested = false,
    this.refundStatus = "None",
    this.refundReason = "",
    this.refundDate,
    required this.createdAt,
    required this.updatedAt,
  });
OrderModel copyWith({
  ObjectId? id,
  ObjectId? userId,
  int? orderNumber,
  List<OrderItemModel>? products,
  String? paymentMethod,
  String? paymentStatus,
  String? orderStatus,
  ObjectId? couponApplied,
  double? subTotal,
  double? discount,
  double? tax,
  double? shipping,
  double? totalAmount,
  ShippingAddressModel? shippingAddress,
  DateTime? shipDate,
  bool? refundRequested,
  String? refundStatus,
  String? refundReason,
  DateTime? refundDate,
  DateTime? createdAt,
  DateTime? updatedAt,
}) {
  return OrderModel(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    orderNumber: orderNumber ?? this.orderNumber,
    products: products ?? this.products,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    paymentStatus: paymentStatus ?? this.paymentStatus,
    orderStatus: orderStatus ?? this.orderStatus,
    couponApplied: couponApplied ?? this.couponApplied,
    subTotal: subTotal ?? this.subTotal,
    discount: discount ?? this.discount,
    tax: tax ?? this.tax,
    shipping: shipping ?? this.shipping,
    totalAmount: totalAmount ?? this.totalAmount,
    shippingAddress: shippingAddress ?? this.shippingAddress,
    shipDate: shipDate ?? this.shipDate,
    refundRequested: refundRequested ?? this.refundRequested,
    refundStatus: refundStatus ?? this.refundStatus,
    refundReason: refundReason ?? this.refundReason,
    refundDate: refundDate ?? this.refundDate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: parseObjectId(json["_id"]),
      userId: parseObjectId(json["userId"])!,
      orderNumber: json["orderNumber"],
      products: (json["products"] as List)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      paymentMethod: json["paymentMethod"],
      paymentStatus: json["paymentStatus"] ?? "Pending",
      orderStatus: json["orderStatus"] ?? "Pending",
      couponApplied: parseObjectId(json["couponApplied"]),
      subTotal: (json["subTotal"] as num).toDouble(),
      discount: (json["discount"] as num).toDouble(),
      tax: (json["tax"] as num).toDouble(),
      shipping: (json["shipping"] as num).toDouble(),
      totalAmount: (json["totalAmount"] as num).toDouble(),
      shippingAddress:
          ShippingAddressModel.fromJson(json["shippingAddress"]),
      shipDate: json["shipDate"] != null
          ? DateTime.parse(json["shipDate"].toString())
          : null,
      refundRequested: json["refundRequested"] ?? false,
      refundStatus: json["refundStatus"] ?? "None",
      refundReason: json["refundReason"] ?? "",
      refundDate: json["refundDate"] != null
          ? DateTime.parse(json["refundDate"].toString())
          : null,
      createdAt: DateTime.parse(json["createdAt"].toString()),
      updatedAt: DateTime.parse(json["updatedAt"].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id?.toHexString(),
      "userId": userId.toHexString(),
      "orderNumber": orderNumber,
      "products": products.map((e) => e.toJson()).toList(),
      "paymentMethod": paymentMethod,
      "paymentStatus": paymentStatus,
      "orderStatus": orderStatus,
      "couponApplied": couponApplied?.toHexString(),
      "subTotal": subTotal,
      "discount": discount,
      "tax": tax,
      "shipping": shipping,
      "totalAmount": totalAmount,
      "shippingAddress": shippingAddress.toJson(),
      "shipDate": shipDate?.toIso8601String(),
      "refundRequested": refundRequested,
      "refundStatus": refundStatus,
      "refundReason": refundReason,
      "refundDate": refundDate?.toIso8601String(),
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}