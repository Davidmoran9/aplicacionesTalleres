//entidades unicamente para el dominio de productos
class ProductoEntity {       
    final String id;
  final String nombre;
  final int stock;
  final double precio;
  final String categoria;

  ProductoEntity({
    required this.id,
    required this.nombre,
    required this.stock,
    required this.precio,
    required this.categoria,
  });
}