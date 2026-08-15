import 'dart:io';

void main() {
  stdout.write('Ingrese una calificación entre 0 y 10: ');
  double? calificacion = double.tryParse(stdin.readLineSync() ?? '');

  if (calificacion == null || calificacion < 0 || calificacion > 10) {
    print('La calificación ingresada no es válida.');
    return;
  }

  if (calificacion >= 9) {
    print('Categoría: Excelente');
  } else if (calificacion >= 8) {
    print('Categoría: Muy bueno');
  } else if (calificacion >= 7) {
    print('Categoría: Bueno');
  } else if (calificacion >= 6) {
    print('Categoría: Aprobado');
  } else {
    print('Categoría: Reprobado');
  }
}