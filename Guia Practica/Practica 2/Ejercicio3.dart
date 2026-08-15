class Estudiante {
  final String nombre;
  final String carrera;
  final List<double> notas;

  // Constructor
  Estudiante({
    required this.nombre,
    required this.carrera,
    required this.notas,
  });

  // Getter para calcular el promedio
  double get promedio {
    if (notas.isEmpty) {
      return 0;
    }

    final suma = notas.fold(
      0.0,
      (acumulado, nota) => acumulado + nota,
    );

    return suma / notas.length;
  }

  // Getter para determinar si el estudiante está aprobado
  bool get aprobado => promedio >= 7.0;

  // Método para agregar una nueva nota
  void agregarNota(double nota) {
    if (nota < 0 || nota > 10) {
      print('La nota debe estar entre 0 y 10.');
      return;
    }

    notas.add(nota);
    print('Nota agregada correctamente.');
  }
}

void main() {
  // Crear un estudiante
  final estudiante = Estudiante(
    nombre: 'Esaú Martínez',
    carrera: 'Desarrollo de Software',
    notas: [8.0, 7.5, 9.0],
  );

  print('Nombre: ${estudiante.nombre}');
  print('Carrera: ${estudiante.carrera}');
  print('Notas: ${estudiante.notas}');
  print('Promedio: ${estudiante.promedio.toStringAsFixed(2)}');
  print(estudiante.aprobado ? 'Estado: Aprobado' : 'Estado: Reprobado');

  // Agregar una nueva nota
  estudiante.agregarNota(8.5);

  print('Nuevas notas: ${estudiante.notas}');
  print('Nuevo promedio: ${estudiante.promedio.toStringAsFixed(2)}');
  print(estudiante.aprobado ? 'Estado: Aprobado' : 'Estado: Reprobado');
}