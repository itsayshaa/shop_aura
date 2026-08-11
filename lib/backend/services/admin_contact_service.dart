import 'package:mongo_dart/mongo_dart.dart';
import '../database/mongo_service.dart';

class AdminContactService {
  // Get all contact inquiries sorted by createdAt descending
  static Future<List<Map<String, dynamic>>> getContactInquiries() async {
    final data = await MongoService.contactInquiries
        .find(where.sortBy('createdAt', descending: true))
        .toList();
    return data;
  }

  // Add a new contact inquiry (submitted by customer)
  static Future<ObjectId?> addContactInquiry(Map<String, dynamic> inquiryData) async {
    final cleanData = Map<String, dynamic>.from(inquiryData);
    cleanData['status'] = inquiryData['status'] ?? 'pending';
    cleanData['replyNotes'] = inquiryData['replyNotes'] ?? '';
    cleanData['createdAt'] = inquiryData['createdAt'] is DateTime 
        ? inquiryData['createdAt'] 
        : DateTime.now();

    final result = await MongoService.contactInquiries.insertOne(cleanData);
    return result.id;
  }

  // Update status and reply notes of an inquiry
  static Future<void> updateInquiryStatus(
    ObjectId id,
    String status,
    String replyNotes,
  ) async {
    await MongoService.contactInquiries.updateOne(
      where.id(id),
      modify.set('status', status).set('replyNotes', replyNotes),
    );
  }

  // Delete an inquiry
  static Future<void> deleteInquiry(ObjectId id) async {
    await MongoService.contactInquiries.deleteOne(where.id(id));
  }
}
