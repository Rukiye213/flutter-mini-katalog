import 'dart:convert';
import 'dart:io';

import '../models/product.dart';

class ApiService {
  // Yönergede verilen kaynak
  static const String productsUrl = 'https://fakestoreapi.com/products';


  static Future<List<Product>> fetchProducts() async {
    final uri = Uri.parse(productsUrl);

    final client = HttpClient();
    try {
      final request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.userAgentHeader, 'Flutter');
      final response = await request.close();

      final body = await response.transform(utf8.decoder).join();

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('HTTP ${response.statusCode}');
      }

      final decoded = jsonDecode(body);

      // Bazı API'ler {products:[...]} döner, bazıları direkt [...] döner
      final List<dynamic> list = decoded is List
          ? decoded
          : (decoded is Map && decoded['products'] is List)
              ? decoded['products'] as List
              : [];

      return list
          .whereType<Map<String, dynamic>>()
          .map(Product.fromJson)
          .toList();
    } finally {
      client.close(force: true);
    }
  }
}
