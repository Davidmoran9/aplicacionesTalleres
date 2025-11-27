import '../emtities/producto_entity.dart';
import '../../data/repositories/base_repository.dart';
class DeleteProductoUseCase {
    final BaseRepository repository;
    DeleteProductoUseCase(this.repository);
    Future<bool> call(String id) {
        
        return repository.deleteProducto(id);
    }
}