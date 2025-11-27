import '../entities/porducto_entity.dart';
import '../../data/repositories/base_repository.dart';

class CreateProductoUseCase {
    final BaseRepository repository;
    CreateProductoUseCase(this.repository);
    Future<ProductoEntity> call(ProductoEntity producto) {
        return repository.createProducto(producto);
    }
}