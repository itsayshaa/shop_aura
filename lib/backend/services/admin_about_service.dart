import '../database/mongo_service.dart';

class AdminAboutService {
  static const String _aboutKey = 'about_content';

  // Get about page content. If none exists, return default about details.
  static Future<Map<String, dynamic>> getAboutContent() async {
    final data = await MongoService.aboutContent.findOne({'key': _aboutKey});
    if (data == null) {
      return {
        'key': _aboutKey,
        'companyName': 'Shop Aura Inc.',
        'bannerImageUrl': 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&q=80&w=1200',
        'story': 'Founded in 2024, Shop Aura started as a small passion project with a simple goal: to make premium shopping accessible to everyone. Today, we are proud to serve thousands of customers worldwide, delivering curated collections of the highest quality.',
        'mission': 'Our mission is to empower individuals to express their unique style through exceptional products, outstanding service, and a seamless shopping experience.',
        'vision': 'We envision a future where sustainable, premium fashion and lifestyle products are readily available at the click of a button, inspiring confidence and joy in every home.',
        'team': [
          {
            'name': 'Sarah Jenkins',
            'role': 'Founder & CEO',
            'imageUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=150',
          },
          {
            'name': 'Michael Chen',
            'role': 'Head of Design',
            'imageUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150',
          }
        ],
      };
    }
    return data;
  }

  // Update or insert about content
  static Future<void> updateAboutContent(Map<String, dynamic> aboutData) async {
    final existing = await MongoService.aboutContent.findOne({'key': _aboutKey});
    final updatedData = Map<String, dynamic>.from(aboutData);
    updatedData['key'] = _aboutKey;

    if (existing == null) {
      await MongoService.aboutContent.insertOne(updatedData);
    } else {
      await MongoService.aboutContent.replaceOne({'key': _aboutKey}, updatedData);
    }
  }
}
