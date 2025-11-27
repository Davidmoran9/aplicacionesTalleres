import '../../domain/entities/producto_entity.dart';
import '../../domain/usecases/get_productos_usecase.dart';
import 'base_viewmodel.dart';

class ProductoViewModel extends BaseViewModel {
  final GetProductosUseCase usecase;

  List<ProductoEntity> productos = [];

  ProductoViewModel(this.usecase);

  Future<void> cargarProductos() async {
    setLoading(true);
    productos = await usecase();
    setLoading(false);
  }

  // Agregar producto (simulado)
  void agregarProducto(ProductoEntity producto) {
    productos.add(producto);
    notifyListeners();
  }

  // Eliminar producto por ID
  void eliminarProducto(String id) {
    productos.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  // Actualizar producto
  void actualizarProducto(String id, ProductoEntity productoActualizado) {
    final index = productos.indexWhere((p) => p.id == id);
    if (index != -1) {
      productos[index] = productoActualizado;
      notifyListeners();
    }
  }

  // Buscar producto por ID
  ProductoEntity? buscarProducto(String id) {
    try {
      return productos.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}