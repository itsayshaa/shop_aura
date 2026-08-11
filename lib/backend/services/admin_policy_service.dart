import 'package:mongo_dart/mongo_dart.dart';

import '../database/mongo_service.dart';

class AdminPolicyService {
  DbCollection get _collection => MongoService.policies;

  Future<List<Map<String, dynamic>>> getPolicies() async {
    final documents = await _collection.find().toList();

    return documents.map((document) {
      final policy = Map<String, dynamic>.from(document);

      // MongoDB adds _id automatically.
      // Remove it because ObjectId cannot be JSON encoded directly.
      policy.remove('_id');

      return policy;
    }).toList();
  }

  Future<Map<String, dynamic>?> getPolicyById(String id) async {
    final document = await _collection.findOne(where.eq('id', id));

    if (document == null) {
      return null;
    }
    final policy = Map<String, dynamic>.from(document);

    policy.remove('_id');

    return policy;
  }
  Future<void> createPolicy({
    required String id,
    required String title,
    required String description,
    required String icon,
    required String content,
  }) async {
    final existing = await _collection.findOne(where.eq('id', id));

    if (existing != null) {
      throw Exception('Policy already exists');
    }

    await _collection.insertOne({
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'content': content,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<bool> updatePolicy({
    required String id,
    required String content,
  }) async {
    final existing = await _collection.findOne(where.eq('id', id));

    if (existing == null) {
      return false;
    }

    await _collection.updateOne(
      where.eq('id', id),
      modify
          .set('content', content)
          .set('updatedAt', DateTime.now().toIso8601String()),
    );

    return true;
  }

  Future<void> updatePolicies(List<Map<String, dynamic>> policies) async {
    for (final policy in policies) {
      final id = policy['id']?.toString();

      if (id == null || id.isEmpty) {
        continue;
      }

      final existing = await _collection.findOne(where.eq('id', id));

      if (existing == null) {
        continue;
      }

      await _collection.updateOne(
        where.eq('id', id),
        modify
            .set('content', policy['content']?.toString() ?? '')
            .set('updatedAt', DateTime.now().toIso8601String()),
      );
    }
  }

  Future<bool> deletePolicy(String id) async {
    final existing = await _collection.findOne(where.eq('id', id));

    if (existing == null) {
      return false;
    }

    await _collection.deleteOne(where.eq('id', id));

    return true;
  }

  Future<void> createDefaultPolicies() async {
    final defaultPolicies = [
      {
        'id': 'privacy',
        'title': 'Privacy Policy',
        'description': 'Manage customer privacy policy.',
        'icon': '🔒',
        'content': 'Enter your Privacy Policy here...',
      },
      {
        'id': 'terms',
        'title': 'Terms & Conditions',
        'description': 'Manage terms and conditions.',
        'icon': '📜',
        'content': 'Enter your Terms & Conditions here...',
      },
      {
        'id': 'refund',
        'title': 'Refund Policy',
        'description': 'Manage refund policy.',
        'icon': '💰',
        'content': 'Enter your Refund Policy here...',
      },
      {
        'id': 'shipping',
        'title': 'Shipping Policy',
        'description': 'Manage shipping information.',
        'icon': '🚚',
        'content': 'Enter your Shipping Policy here...',
      },
    ];

    for (final policy in defaultPolicies) {
      final id = policy['id']!.toString();

      final existing = await _collection.findOne(where.eq('id', id));

      if (existing == null) {
        await _collection.insertOne({
          ...policy,
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }
    }
  }
}
