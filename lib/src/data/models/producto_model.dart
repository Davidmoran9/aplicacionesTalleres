import '../../domain/entities/producto_entity.dart';

class ProductoModel extends ProductoEntity {
  ProductoModel({
    required super.id,
    required super.nombre,
    required super.stock,
    required super.precio,
    required super.categoria,
  });

  // Convertir JSON a objeto
  factory ProductoModel.fromJson(Map<String, dynamic> json) {
    return ProductoModel(
      id: json['_id'] ?? json['id'] ?? '',  // Maneja tanto _id de MongoDB como id
      nombre: json['nombre'] ?? '',
      stock: json['stock'] ?? 0,
      precio: (json['precio'] ?? 0).toDouble(),
      categoria: json['categoria'] ?? '',
    );
  }

  // Convertir objeto a JSON (opcional pero recomendado)

}
