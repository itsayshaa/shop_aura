import '../database/mongo_service.dart';

class AdminSettingsService {
  static const String _settingsKey = 'global_settings';

  // Get settings. If none exist, return default settings.
  static Future<Map<String, dynamic>> getSettings() async {
    final data = await MongoService.settings.findOne({'key': _settingsKey});
    if (data == null) {
      return {
        'key': _settingsKey,
        'storeName': 'Shop Aura',
        'contactEmail': 'info@shopaura.com',
        'contactPhone': '+1234567890',
        'address': '123 Fashion Street, New York, NY',
        'currency': 'USD',
        'shippingFee': 10.0,
        'taxRate': 5.0,
        'maintenanceMode': false,
        'facebookUrl': 'https://facebook.com',
        'instagramUrl': 'https://instagram.com',
        'twitterUrl': 'https://twitter.com',
      };
    }
    return data;
  }

  // Update or insert settings
  static Future<void> updateSettings(Map<String, dynamic> settingsData) async {
    final existing = await MongoService.settings.findOne({'key': _settingsKey});
    final updatedData = Map<String, dynamic>.from(settingsData);
    updatedData['key'] = _settingsKey;

    if (existing == null) {
      await MongoService.settings.insertOne(updatedData);
    } else {
      await MongoService.settings.replaceOne({'key': _settingsKey}, updatedData);
    }
  }
}
