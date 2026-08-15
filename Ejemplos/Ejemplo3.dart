import 'dart:io';

void main() {
  stdout.write('Ingrese un número entero: ');
  int numero = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (numero > 0) {
    print('El número es positivo.');
  } else if (numero < 0) {
    print('El número es negativo.');
  } else {
    print('El número es igual a cero.');
  }

  if (numero % 2 == 0) {
    print('El número es par.');
  } else {
    print('El número es impar.');
  }
}