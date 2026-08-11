import 'package:mongo_dart/mongo_dart.dart';

import 'package:shop_aura/backend/database/mongo_service.dart';
import 'package:shop_aura/backend/models/client/review_model.dart';

class AdminReviewService {
  DbCollection get _reviewCollection {
    return MongoService.reviews;
  }


  Future<List<Map<String, dynamic>>> getAllReviews() async {
    final documents = await _reviewCollection
        .find(
          where.sortBy(
            'createdAt',
            descending: true,
          ),
        )
        .toList();

    return documents
        .map(_normalizeDocument)
        .toList();
  }

  Future<Map<String, dynamic>?> getReviewById(
    String id,
  ) async {
    if (id.trim().isEmpty) {
      return null;
    }

    Map<String, dynamic>? document;

    // First try your custom "id" field.
    document = await _reviewCollection.findOne(
      where.eq('id', id),
    );

    // If not found, try MongoDB _id.
    if (document == null &&
        ObjectId.isValidHexId(id)) {
      document = await _reviewCollection.findOne(
        where.eq(
          '_id',
          ObjectId.parse(id),
        ),
      );
    }

    if (document == null) {
      return null;
    }

    return _normalizeDocument(document);
  }

  Future<Map<String, dynamic>> createReview(
    Map<String, dynamic> data,
  ) async {
    final id =
        data['id']?.toString().trim().isNotEmpty == true
            ? data['id'].toString()
            : ObjectId().oid;

    final document = <String, dynamic>{
      'id': id,

      'customerId':
          data['customerId']?.toString() ?? '',

      'customerName':
          data['customerName']?.toString() ?? '',

      'customerImage':
          data['customerImage']?.toString() ?? '',

      'productId':
          data['productId']?.toString() ?? '',

      'productName':
          data['productName']?.toString() ?? '',

      'productImage':
          data['productImage']?.toString() ?? '',

      'rating':
          _parseRating(data['rating']),

      'review':
          data['review']?.toString() ?? '',

      'createdAt':
          _parseDate(data['createdAt']),

      'status':
          _normalizeStatus(
            data['status']?.toString(),
          ),
    };

    await _reviewCollection.insertOne(
      document,
    );

    return _normalizeDocument(document);
  }

  Future<bool> updateReview(
    String id,
    Map<String, dynamic> data,
  ) async {
    final existing =
        await _findById(id);

    if (existing == null) {
      return false;
    }

    final updateData =
        <String, dynamic>{};

    const allowedFields = [
      'customerId',
      'customerName',
      'customerImage',
      'productId',
      'productName',
      'productImage',
      'rating',
      'review',
      'createdAt',
      'status',
    ];

    for (final field in allowedFields) {
      if (!data.containsKey(field)) {
        continue;
      }

      final value = data[field];

      if (field == 'rating') {
        updateData[field] =
            _parseRating(value);
      } else if (field == 'createdAt') {
        updateData[field] =
            _parseDate(value);
      } else if (field == 'status') {
        updateData[field] =
            _normalizeStatus(
          value?.toString(),
        );
      } else {
        updateData[field] =
            value?.toString() ?? '';
      }
    }

    if (updateData.isEmpty) {
      return true;
    }

    final selector =
        _selectorForId(
      id,
      existing,
    );

    await _reviewCollection.updateOne(
      selector,
      modify.set(
        updateData.keys.first,
        updateData.values.first,
      ),
    );

    // Update remaining fields individually.
    for (final entry
        in updateData.entries.skip(1)) {
      await _reviewCollection.updateOne(
        selector,
        modify.set(
          entry.key,
          entry.value,
        ),
      );
    }

    return true;
  }

  Future<bool> updateReviewStatus(
    String id,
    String status,
  ) async {
    final existing =
        await _findById(id);

    if (existing == null) {
      return false;
    }

    final normalizedStatus =
        _normalizeStatus(status);

    await _reviewCollection.updateOne(
      _selectorForId(
        id,
        existing,
      ),
      modify.set(
        'status',
        normalizedStatus,
      ),
    );

    return true;
  }

  Future<bool> publishReview(
    String id,
  ) async {
    return updateReviewStatus(
      id,
      'published',
    );
  }

  Future<bool> hideReview(
    String id,
  ) async {
    return updateReviewStatus(
      id,
      'hidden',
    );
  }

  Future<bool> setPending(
    String id,
  ) async {
    return updateReviewStatus(
      id,
      'pending',
    );
  }

  Future<bool> deleteReview(
    String id,
  ) async {
    final existing =
        await _findById(id);

    if (existing == null) {
      return false;
    }

    await _reviewCollection.deleteOne(
      _selectorForId(
        id,
        existing,
      ),
    );

    return true;
  }

  Future<List<Map<String, dynamic>>> searchReviews(
    String search,
  ) async {
    final value = search.trim();

    if (value.isEmpty) {
      return getAllReviews();
    }

    final query =
        where
            .match(
              'customerName',
              value,
              caseInsensitive: true,
              escapePattern: true,
            )
            .or(
              where.match(
                'productName',
                value,
                caseInsensitive: true,
                escapePattern: true,
              ),
            )
            .or(
              where.match(
                'review',
                value,
                caseInsensitive: true,
                escapePattern: true,
              ),
            );

    final documents =
        await _reviewCollection
            .find(query)
            .toList();

    return documents
        .map(_normalizeDocument)
        .toList();
  }


  Future<List<Map<String, dynamic>>>
      getReviewsByStatus(
    String status,
  ) async {
    final normalizedStatus =
        _normalizeStatus(status);

    final documents =
        await _reviewCollection
            .find(
              where.eq(
                'status',
                normalizedStatus,
              ),
            )
            .toList();

    return documents
        .map(_normalizeDocument)
        .toList();
  }

  Future<List<Map<String, dynamic>>>
      getReviewsByRating(
    double rating,
  ) async {
    final documents =
        await _reviewCollection
            .find(
              where.eq(
                'rating',
                rating,
              ),
            )
            .toList();

    return documents
        .map(_normalizeDocument)
        .toList();
  }

  Future<Map<String, dynamic>>
      getReviewStatistics() async {
    final documents =
        await _reviewCollection
            .find()
            .toList();

    int published = 0;
    int pending = 0;
    int hidden = 0;

    for (final document
        in documents) {
      final status =
          document['status']
                  ?.toString()
                  .toLowerCase() ??
              'published';

      switch (status) {
        case 'published':
          published++;
          break;

        case 'pending':
          pending++;
          break;

        case 'hidden':
          hidden++;
          break;
      }
    }

    return {
      'total': documents.length,
      'published': published,
      'pending': pending,
      'hidden': hidden,
    };
  }

  Future<Map<String, dynamic>?> _findById(
    String id,
  ) async {
    Map<String, dynamic>? document;

    document = await _reviewCollection.findOne(
      where.eq(
        'id',
        id,
      ),
    );

    if (document == null &&
        ObjectId.isValidHexId(id)) {
      document =
          await _reviewCollection.findOne(
        where.eq(
          '_id',
          ObjectId.parse(id),
        ),
      );
    }

    return document;
  }

  SelectorBuilder _selectorForId(
    String id,
    Map<String, dynamic> document,
  ) {
    if (document.containsKey('id')) {
      return where.eq(
        'id',
        id,
      );
    }

    if (document.containsKey('_id') &&
        ObjectId.isValidHexId(id)) {
      return where.eq(
        '_id',
        ObjectId.parse(id),
      );
    }

    return where.eq(
      'id',
      id,
    );
  }

  double _parseRating(
    dynamic value,
  ) {
    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
          value?.toString() ?? '',
        ) ??
        0.0;
  }

  DateTime _parseDate(
    dynamic value,
  ) {
    if (value is DateTime) {
      return value;
    }

    return DateTime.tryParse(
          value?.toString() ?? '',
        ) ??
        DateTime.now();
  }

  String _normalizeStatus(
    String? value,
  ) {
    switch (value?.toLowerCase()) {
      case 'published':
        return 'published';

      case 'pending':
        return 'pending';

      case 'hidden':
        return 'hidden';

      default:
        return 'published';
    }
  }

  Map<String, dynamic> _normalizeDocument(
    Map<String, dynamic> document,
  ) {
    final result =
        <String, dynamic>{};

    document.forEach(
      (key, value) {
        if (key == '_id') {
          result['id'] =
              document['id'] ??
              value.toString();

          return;
        }

        if (value is DateTime) {
          result[key] =
              value.toIso8601String();

          return;
        }

        result[key] = value;
      },
    );

    return result;
  }
}