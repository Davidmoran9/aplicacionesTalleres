import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/producto_entity.dart';
import '../viewmodels/producto_viewmodel.dart';

class ProductoCrudPage extends StatefulWidget {
  const ProductoCrudPage({super.key});

  @override
  State<ProductoCrudPage> createState() => _ProductoCrudPageState();
}

class _ProductoCrudPageState extends State<ProductoCrudPage> {
  final _nombreController = TextEditingController();
  final _precioController = TextEditingController();
  final _stockController = TextEditingController();
  final _categoriaController = TextEditingController();
  
  String? _editandoId; // Para saber si estamos editando

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    _categoriaController.dispose();
    super.dispose();
  }

  void _agregarProducto() {
    if (_nombreController.text.isEmpty || _precioController.text.isEmpty ||
        _stockController.text.isEmpty || _categoriaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor llena todos los campos')),
      );
      return;
    }

    final vm = context.read<ProductoViewModel>();
    
    final producto = ProductoEntity(
      id: _editandoId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: _nombreController.text,
      precio: double.tryParse(_precioController.text) ?? 0.0,
      stock: int.tryParse(_stockController.text) ?? 0,
      categoria: _categoriaController.text,
    );

    if (_editandoId != null) {
      // Estamos editando
      vm.actualizarProducto(_editandoId!, producto);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Producto actualizado')),
      );
    } else {
      // Estamos agregando
      vm.agregarProducto(producto);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Producto agregado')),
      );
    }

    _limpiarCampos();
  }

  void _limpiarCampos() {
    _nombreController.clear();
    _precioController.clear();
    _stockController.clear();
    _categoriaController.clear();
    _editandoId = null;
    setState(() {});
  }

  void _editarProducto(ProductoEntity producto) {
    _nombreController.text = producto.nombre;
    _precioController.text = producto.precio.toString();
    _stockController.text = producto.stock.toString();
    _categoriaController.text = producto.categoria;
    _editandoId = producto.id;
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Producto cargado para editar')),
    );
  }

  void _eliminarProducto(String id, String nombre) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar'),
        content: Text('¿Seguro que quieres eliminar "$nombre"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context.read<ProductoViewModel>().eliminarProducto(id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$nombre eliminado')),
              );
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(_editandoId != null ? 'Editar Producto' : 'Gestionar Productos'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Sección para agregar/editar
            Text(
              _editandoId != null ? 'Editar Producto' : 'Agregar Nuevo Producto',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _precioController,
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _stockController,
              decoration: const InputDecoration(
                labelText: 'Stock',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _categoriaController,
              decoration: const InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _agregarProducto,
                    child: Text(_editandoId != null ? 'Actualizar' : 'Agregar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _limpiarCampos,
                    child: const Text('Limpiar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            // Sección para gestionar
            const Text(
              'Productos Existentes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: vm.productos.isEmpty
                  ? const Center(child: Text('No hay productos'))
                  : ListView.builder(
                      itemCount: vm.productos.length,
                      itemBuilder: (_, i) {
                        final p = vm.productos[i];
                        return Card(
                          child: ListTile(
                            title: Text(p.nombre),
                            subtitle: Text('${p.precio} - Stock: ${p.stock}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => _editarProducto(p),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () => _eliminarProducto(p.id, p.nombre),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}