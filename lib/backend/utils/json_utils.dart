import 'dart:convert';
import 'package:mongo_dart/mongo_dart.dart' show ObjectId;

/// Safely encodes objects to JSON string, converting database types like [ObjectId]
/// and [DateTime] to their respective JSON-friendly string representations.
String safeJsonEncode(dynamic object) {
  return jsonEncode(object, toEncodable: (val) {
    if (val is ObjectId) {
      return val.toHexString();
    }
    if (val is DateTime) {
      return val.toUtc().toIso8601String();
    }
    try {
      if (val != null) {
        return (val as dynamic).toJson();
      }
      return null;
    } catch (_) {
      return val.toString();
    }
  });
}
