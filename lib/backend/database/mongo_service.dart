import 'package:dotenv/dotenv.dart';
import 'package:mongo_dart/mongo_dart.dart';

class MongoService {
  static late Db db;

  static late DbCollection users;
  static late DbCollection password;
  static late DbCollection categories;
  static late DbCollection products;
  static late DbCollection orders;
  static late DbCollection cart;
  static late DbCollection wishlists;
  static late DbCollection refunds;
  static late DbCollection brands;

  static Future<void> connect() async {
    final env = DotEnv()..load();
    final mongoUrl = env['MONGO_URL'];
    if (mongoUrl == null) {
      throw Exception("MONGO_URL not found");
    }

    db = await Db.create(mongoUrl);
    await db.open();

    users = db.collection('users');
    password = db.collection('password');
    categories = db.collection('categories');
    products = db.collection('products');
    cart = db.collection('cart');
    wishlists = db.collection('wishlists');
    orders = db.collection('orders');
    refunds = db.collection('refunds');
    brands = db.collection('brands');

    print("Mongo Db Connected");
  }

  static dynamic sanitize(dynamic doc) {
    if (doc is Map) {
      return doc.map((key, value) {
        return MapEntry(key.toString(), sanitize(value));
      });
    } else if (doc is List) {
      return doc.map(sanitize).toList();
    } else if (doc is ObjectId) {
      return doc.toHexString();
    } else if (doc is DateTime) {
      return doc.toIso8601String();
    }
    return doc;
  }
}
