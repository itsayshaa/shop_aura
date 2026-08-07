class ReviewModel {
  final String id;
  final String customerName;
  final String customerImage;
  final String productId;
  final String productName;
  final String productImage;
  final double rating;
  final String review;
  final DateTime createdAt;
  final ReviewStatus status;

  const ReviewModel({
    required this.id,
    required this.customerName,
    this.customerImage = '',
    required this.productId,
    required this.productName,
    this.productImage = '',
    required this.rating,
    required this.review,
    required this.createdAt,
    this.status = ReviewStatus.published,
  });

  ReviewModel copyWith({
    String? id,
    String? customerName,
    String? customerImage,
    String? productId,
    String? productName,
    String? productImage,
    double? rating,
    String? review,
    DateTime? createdAt,
    ReviewStatus? status,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerImage: customerImage ?? this.customerImage,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      rating: rating ?? this.rating,
      review: review ?? this.review,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id']?.toString() ?? '',

      customerName: json['customerName']?.toString() ?? '',
      customerImage: json['customerImage']?.toString() ?? '',

      productId: json['productId']?.toString() ?? '',
      productName: json['productName']?.toString() ?? '',
      productImage: json['productImage']?.toString() ?? '',

      rating: (json['rating'] ?? 0).toDouble(),
      review: json['review']?.toString() ?? '',

      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),

      status: ReviewStatusExtension.fromString(
        json['status']?.toString() ?? 'published',
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,

      'customerName': customerName,
      'customerImage': customerImage,
    

      'productId': productId,
      'productName': productName,
      'productImage': productImage,

      'rating': rating,
      'review': review,

      'createdAt': createdAt.toIso8601String(),

      'status': status.value,
    };
  }
}

enum ReviewStatus { published, pending, hidden }

extension ReviewStatusExtension on ReviewStatus {
  String get value {
    switch (this) {
      case ReviewStatus.published:
        return 'published';

      case ReviewStatus.pending:
        return 'pending';

      case ReviewStatus.hidden:
        return 'hidden';
    }
  }

  String get label {
    switch (this) {
      case ReviewStatus.published:
        return 'Published';

      case ReviewStatus.pending:
        return 'Pending';

      case ReviewStatus.hidden:
        return 'Hidden';
    }
  }

  static ReviewStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'pending':
        return ReviewStatus.pending;

      case 'hidden':
        return ReviewStatus.hidden;
        
      case 'published':
      default:
        return ReviewStatus.published;
    }
  }
}
