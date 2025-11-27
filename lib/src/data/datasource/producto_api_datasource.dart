//consume la API con http + future
import 'dart:convert';//convierte los json a map
import 'package:http/http.dart' as http;
import 'base_datasource.dart';
import '../models/producto_model.dart';

class ProductoApiDataSource implements BaseDataSource {
  final String baseUrl = 'http://localhost:3000/api/productos';

  @override
  Future<List<ProductoModel>> fetchProducts() async {
    try {
      final url = Uri.parse(baseUrl);
      final resp = await http.get(url);

      if (resp.statusCode != 200) {
        throw Exception('Error al cargar los datos desde la API');
      } 
      final List<dynamic> data = json.decode(resp.body);
      return data.map((item) => ProductoModel.fromJson(item)).toList();
    } catch (e) {
      throw Exception('Error al conectar con la API: $e');
    }
  }

  @override
  Future<ProductoModel> createProductos(Map<String, dynamic> producto) async {
    final resp = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(producto),
    );
    if (resp.statusCode != 201) {
      throw Exception('Error al crear el producto en la API');
    }
    return ProductoModel.fromJson(json.decode(resp.body));
  }

  @override
  Future<ProductoModel> updateProductos(String id, Map<String, dynamic> data) async{
    final resp = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );

    if(resp.statusCode != 200){
      throw Exception("error al actualizar producto");
    }

    return ProductoModel.fromJson(json.decode(resp.body));
  }

  @override
  Future<bool> deleteProductos(String id) async {
    final resp = await http.delete(Uri.parse('$baseUrl/$id'));
    return resp.statusCode == 200;
  }
}