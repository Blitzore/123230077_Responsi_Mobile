import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/store_product.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';


  static Future<List<StoreProduct>> fetchItems() async {
    final response = await http.get(Uri.parse('$_baseUrl/products'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => StoreProduct.fromJson(json)).toList();
    } else {
      throw Exception('Gagal mengambil data: ${response.statusCode}');
    }
  }

  static Future<StoreProduct> fetchShowDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/products/$id'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      return StoreProduct.fromJson(jsonData);
    } else {
      throw Exception('Gagal mengambil detail: ${response.statusCode}');
    }
  }
}