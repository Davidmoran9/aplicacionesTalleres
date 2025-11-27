import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/producto_viewmodel.dart';
import 'producto_crud_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Productos"),
      ),
      body: vm.loading
          ? const Center(child: CircularProgressIndicator())
          : vm.productos.isEmpty
              ? const Center(
                  child: Text(
                    'No hay productos\nPresiona el botón + para agregar',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: vm.productos.length,
                  itemBuilder: (_, i) {
                    final p = vm.productos[i];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(p.nombre),
                        subtitle: Text(
                          'Precio: \$${p.precio}\nStock: ${p.stock}\nCategoría: ${p.categoria}',
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProductoCrudPage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
