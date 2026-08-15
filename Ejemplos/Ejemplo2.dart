import 'dart:io';

void main() {
  stdout.write('Ingrese el primer número: ');
  double numero1 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

  stdout.write('Ingrese el segundo número: ');
  double numero2 = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

  print('\n--- Resultados ---');
  print('Suma: ${numero1 + numero2}');
  print('Resta: ${numero1 - numero2}');
  print('Multiplicación: ${numero1 * numero2}');

  if (numero2 != 0) {
    print('División: ${numero1 / numero2}');
    print('Residuo: ${numero1 % numero2}');
  } else {
    print('División: no es posible dividir entre cero.');
    print('Residuo: no se puede calcular con divisor cero.');
  }
}