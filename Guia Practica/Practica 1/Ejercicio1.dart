double convertirFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}

double convertirKelvin(double celsius) {
  return celsius + 273.15;
}

void main() {
  double celsius = 25;

  double fahrenheit = convertirFahrenheit(celsius);
  double kelvin = convertirKelvin(celsius);

  print('Grados Celsius: ${celsius.toStringAsFixed(2)} °C');
  print('Grados Fahrenheit: ${fahrenheit.toStringAsFixed(2)} °F');
  print('Grados Kelvin: ${kelvin.toStringAsFixed(2)} K');
}