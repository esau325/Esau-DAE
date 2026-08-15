void main() {
  const double iva = 0.13;

  double precio = 30.00;
  int cantidad = 4;
  bool poseeMembresia = true;

  double subtotal = precio * cantidad;

  double porcentajeDescuento = 0;

  if (subtotal > 100) {
    porcentajeDescuento += 0.05;
  }

  if (poseeMembresia) {
    porcentajeDescuento += 0.03;
  }

  if (porcentajeDescuento > 0.15) {
    porcentajeDescuento = 0.15;
  }

  double descuento = subtotal * porcentajeDescuento;
  double subtotalConDescuento = subtotal - descuento;

  double montoIva = subtotalConDescuento * iva;
  double total = subtotalConDescuento + montoIva;

  print('Subtotal: \$${subtotal.toStringAsFixed(2)}');
  print('Descuento: \$${descuento.toStringAsFixed(2)}');
  print('IVA: \$${montoIva.toStringAsFixed(2)}');
  print('Total: \$${total.toStringAsFixed(2)}');
}