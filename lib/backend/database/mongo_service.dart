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
  static late DbCollection banners;
  static late DbCollection coupons;
  static late DbCollection reviews;
  static late DbCollection policies;
  static late DbCollection settings;
  static late DbCollection aboutContent;
  static late DbCollection contactInquiries;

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
    banners = db.collection('banners');
    coupons = db.collection('coupons');
    reviews = db.collection('reviews');
    policies = db.collection('policies');
    settings = db.collection('settings');
    aboutContent = db.collection('aboutContent');
    contactInquiries = db.collection('contactInquiries');
    print("MongoDB Connected");
  }
}