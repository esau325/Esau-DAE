String clasificarEdad(int edad) {
  if (edad < 0 || edad > 120) {
    return 'Edad no válida';
  }

  if (edad <= 11) {
    return 'Niñez';
  } else if (edad <= 17) {
    return 'Adolescencia';
  } else if (edad <= 59) {
    return 'Adultez';
  } else {
    return 'Adulto mayor';
  }
}

void main() {
  int edad = 20;

  String categoria = clasificarEdad(edad);

  print('Edad: $edad');
  print('Categoría: $categoria');
}