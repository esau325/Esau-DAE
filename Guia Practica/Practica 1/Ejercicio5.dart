void main() {
  // Antes era int, pero el valor 8.5 contiene decimales.
  // Se cambió a double para aceptar números decimales.
  double promedio = 8.5;

  bool activo = true;

  // Antes se utilizaba !activo, lo que invertía la condición.
  // Se cambió a activo para mostrar correctamente el estado del usuario.
  if (activo) {
    print('Usuario activo');
  } else {
    print('Usuario inactivo');
  }

  // nombre puede contener null porque es String?.
  // Antes se utilizaba directamente sin comprobar si tenía un valor.
  // Se agregó ?? para mostrar "No registrado" cuando nombre sea null.
  String? nombre;
  String nombreVisible = nombre ?? 'No registrado';

  int total = 5;
  int cantidad = 2;

  // Antes se utilizaba ~/ que realiza una división entera.
  // Se cambió por / para obtener un resultado decimal.
  double resultado = total / cantidad;

  // Antes la variable se llamaba x, un nombre poco descriptivo.
  // Se cambió por cantidadProductos para indicar claramente lo que representa.
  int cantidadProductos = 10;

  print('Nombre: $nombreVisible');
  print('Promedio: $promedio');
  print('Resultado de la división: $resultado');
  print('Cantidad de productos: $cantidadProductos');
}