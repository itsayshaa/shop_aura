import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_aura/main.dart';

class ProductService {
  static String baseUrl = Apiconfig.baseUrl;

  static Future<List<Map<String, dynamic>>> getProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/product/'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((product) => Map<String, dynamic>.from(product))
          .toList();
    }

    throw Exception('Failed to load products');
  }
  static Future<bool> updateProduct(
  String id,
  Map<String, dynamic> product,
) async {
  try {
    final response = await http.put(
      Uri.parse(
        '$baseUrl/admin/product/$id',
      ),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': product['name'],
        'category': product['category'],
        'brand': product['brand'],
        'price': product['price'],
        'stock': product['stock'],
        'status': product['status'],
        'icon': product['icon'],
      }),
    );
    if (response.statusCode == 200) {
      return true;
    }

    return false;
  } catch (e) {
    return false;
  }
}
static Future<bool> addProduct(
    Map<String, dynamic> product,
  ) async {
    try {
      print('========== ADD PRODUCT ==========');
      print('URL: $baseUrl/admin/product/add');
      print('BODY: ${jsonEncode(product)}');

      final response = await http.post(
        Uri.parse('$baseUrl/admin/product/add'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(product),
      );

      print('STATUS: ${response.statusCode}');
      print('RESPONSE: ${response.body}');

      if (response.statusCode == 201) {
        return true;
      }

      return false;
    } catch (e) {
      print('ADD PRODUCT ERROR: $e');
      return false;
    }
  }
}
