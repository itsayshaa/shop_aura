class ReviewModel {
  final String id;

  final String customerId;
  final String customerName;
  final String customerImage;

  final String productId;
  final String productName;
  final String productImage;

  final double rating;
  final String review;

  final DateTime createdAt;
  final String status;

  const ReviewModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    this.customerImage = '',
    required this.productId,
    required this.productName,
    this.productImage = '',
    required this.rating,
    required this.review,
    required this.createdAt,
    this.status = 'published',
  });

  factory ReviewModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return ReviewModel(
      id: map['id']?.toString() ??
          map['_id']?.toString() ??
          '',

      customerId:
          map['customerId']?.toString() ?? '',

      customerName:
          map['customerName']?.toString() ?? '',

      customerImage:
          map['customerImage']?.toString() ?? '',

      productId:
          map['productId']?.toString() ?? '',

      productName:
          map['productName']?.toString() ?? '',

      productImage:
          map['productImage']?.toString() ?? '',

      rating:
          _parseRating(map['rating']),

      review:
          map['review']?.toString() ?? '',

      createdAt:
          _parseDate(map['createdAt']),

      status:
          map['status']?.toString() ?? 'published',
    );
  }

  static double _parseRating(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
          value?.toString() ?? '',
        ) ??
        0.0;
  }

  static DateTime _parseDate(dynamic value) {
    if (value is DateTime) {
      return value;
    }

    final parsed = DateTime.tryParse(
      value?.toString() ?? '',
    );

    return parsed ?? DateTime.now();
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerId': customerId,
      'customerName': customerName,
      'customerImage': customerImage,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'rating': rating,
      'review': review,
      'createdAt': createdAt,
      'status': status,
    };
  }

  ReviewModel copyWith({
    String? id,
    String? customerId,
    String? customerName,
    String? customerImage,
    String? productId,
    String? productName,
    String? productImage,
    double? rating,
    String? review,
    DateTime? createdAt,
    String? status,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      customerId:
          customerId ?? this.customerId,
      customerName:
          customerName ?? this.customerName,
      customerImage:
          customerImage ?? this.customerImage,
      productId:
          productId ?? this.productId,
      productName:
          productName ?? this.productName,
      productImage:
          productImage ?? this.productImage,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      createdAt:
          createdAt ?? this.createdAt,
      status:
          status ?? this.status,
    );
  }
}