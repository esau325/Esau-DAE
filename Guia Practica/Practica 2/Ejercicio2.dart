void main() {
  // Lista de productos representados mediante mapas
  final productos = <Map<String, dynamic>>[
    {
      'nombre': 'Teclado',
      'precio': 25.50,
      'stock': 5,
    },
    {
      'nombre': 'Mouse',
      'precio': 15.00,
      'stock': 0,
    },
    {
      'nombre': 'Monitor',
      'precio': 180.00,
      'stock': 3,
    },
  ];

  double valorTotalInventario = 0;

  print('===== PRODUCTOS DISPONIBLES =====');

  for (final producto in productos) {
    final String nombre = producto['nombre'] as String? ?? 'Sin nombre';
    final double precio = producto['precio'] as double? ?? 0.0;
    final int stock = producto['stock'] as int? ?? 0;

    // Solo se muestran los productos cuyo stock sea mayor que 0
    if (stock > 0) {
      print('$nombre - Precio: \$${precio.toStringAsFixed(2)} - Stock: $stock');
    }

    // Se calcula el valor que representa cada producto en el inventario
    valorTotalInventario += precio * stock;
  }

  print('================================');
  print(
    'Valor total del inventario: \$${valorTotalInventario.toStringAsFixed(2)}',
  );
}