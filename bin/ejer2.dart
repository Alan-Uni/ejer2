import 'dart:io';

void main() {
  gestionarProductos();
}

void gestionarProductos() {
  List<Map<String, dynamic>> productos = [];

  print("--- Ingresa los datos de 3 productos ---");

  for (int i = 0; i < 3; i++) {
    print("\n--- Producto ${i + 1} ---");

    stdout.write("Nombre del producto: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Existencia: ");
    int existencia = int.tryParse(stdin.readLineSync()!) ?? 0;

    stdout.write("Precio: ");
    double precio = double.tryParse(stdin.readLineSync()!) ?? 0.0;

    Map<String, dynamic> producto = {
      'nombre': nombre,
      'existencia': existencia,
      'precio': precio,
    };

    productos.add(producto);
  }

  print("\n=========================================");
  print("--- Inventario de Productos ---");
  for (int i = 0; i < productos.length; i++) {
    print(
        "Producto: ${productos[i]['nombre']} | Existencia: ${productos[i]['existencia']} | Precio: \$${productos[i]['precio']}");
  }
  print("=========================================\n");



  double sumaTotal = 0;
  int contador = 0;
  while (contador < productos.length) {
    sumaTotal += productos[contador]['precio'];
    contador++;
  }
  
  double promedio = productos.isNotEmpty ? sumaTotal / productos.length : 0;
  print(" El precio promedio de los productos es: \$${promedio.toStringAsFixed(2)}");


  if (productos.isNotEmpty) {
    Map<String, dynamic> productoMasCaro = productos[0];
    for (var producto in productos) {
      if (producto['precio'] > productoMasCaro['precio']) {
        productoMasCaro = producto;
      }
    }
    print(
        " El producto más caro es: ${productoMasCaro['nombre']} con un precio de \$${productoMasCaro['precio']}");
  }
}