import '../models/producto_model.dart';

abstract class BaseDataSource{//declara las operacionq ue debe cumplir el datasource
  Future<List<ProductoModel>> fetchProducts();
  Future<ProductoModel> createProductos(Map<String, dynamic> producto);
  Future<ProductoModel> updateProductos(String id, Map<String, dynamic> data);
  Future<bool> deleteProductos(String id);
}