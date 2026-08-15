// Clase abstracta que servirá como base para las figuras
abstract class Figura {
  double calcularArea();
}


// Rectangulo hereda de Figura
class Rectangulo extends Figura {
  final double base;
  final double altura;

  Rectangulo({
    required this.base,
    required this.altura,
  });

  // Se implementa el método calcularArea de Figura
  @override
  double calcularArea() {
    return base * altura;
  }
}


// Circulo hereda de Figura
class Circulo extends Figura {
  final double radio;

  Circulo({
    required this.radio,
  });

  // Se implementa el método calcularArea de Figura
  @override
  double calcularArea() {
    const double pi = 3.1416;
    return pi * radio * radio;
  }
}


void main() {
  // Lista que puede almacenar diferentes tipos de Figura
  final figuras = <Figura>[
    Rectangulo(
      base: 5.0,
      altura: 3.0,
    ),
    Circulo(
      radio: 4.0,
    ),
    Rectangulo(
      base: 10.0,
      altura: 2.0,
    ),
  ];

  int numeroFigura = 1;

  // Recorrer todas las figuras y mostrar su área
  for (final figura in figuras) {
    final double area = figura.calcularArea();

    print(
      'Figura $numeroFigura - Área: ${area.toStringAsFixed(2)}',
    );

    numeroFigura++;
  }
}