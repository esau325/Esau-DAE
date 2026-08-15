class Cuenta {
  final String titular;
  double _saldo;

  // Constructor de la cuenta
  Cuenta({
    required this.titular,
    required double saldoInicial,
  }) : _saldo = saldoInicial;

  // Getter para consultar el saldo privado
  double get saldo => _saldo;

  // Método para depositar dinero
  void depositar(double cantidad) {
    if (cantidad <= 0) {
      print('La cantidad a depositar debe ser mayor que cero.');
      return;
    }

    _saldo += cantidad;
    print('Depósito realizado correctamente.');
  }

  // Método para retirar dinero
  void retirar(double cantidad) {
    if (cantidad <= 0) {
      print('La cantidad a retirar debe ser mayor que cero.');
      return;
    }

    if (cantidad > _saldo) {
      print('Fondos insuficientes.');
      return;
    }

    _saldo -= cantidad;
    print('Retiro realizado correctamente.');
  }
}

void main() {
  // Crear una cuenta
  final cuenta = Cuenta(
    titular: 'Esaú Martínez',
    saldoInicial: 500.00,
  );

  print('Titular: ${cuenta.titular}');
  print('Saldo inicial: \$${cuenta.saldo.toStringAsFixed(2)}');

  // Realizar un depósito
  cuenta.depositar(150.00);

  print('Saldo después del depósito: \$${cuenta.saldo.toStringAsFixed(2)}');

  // Realizar un retiro
  cuenta.retirar(200.00);

  print('Saldo después del retiro: \$${cuenta.saldo.toStringAsFixed(2)}');
}