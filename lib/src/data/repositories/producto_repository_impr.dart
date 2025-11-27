import '../../domain/entities/producto_entity.dart';
import '../datasource/base_datasource.dart';
import '../models/producto_model.dart';
import 'base_repository.dart';

//aqui se debe acceder a los atributos del json

class ProductoRepositoryImpl implements BaseRepository{

  final BaseDataSource ds; //ds es data source

  ProductoRepositoryImpl(this.ds);

  @override
  Future<List<ProductoEntity>> getProductos() {
    return ds.fetchProducts();
  }

  @override
  Future<ProductoEntity> createProductos(ProductoEntity p) {
    return ds.createProductos({
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });
  }

  @override
  Future<bool> deleteProducto(String id) {
    return ds.deleteProductos(id);
  }

  @override
  Future<ProductoEntity> updateProductos(String id, ProductoEntity p) {
    return ds.updateProductos(id, {
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });
  }
}