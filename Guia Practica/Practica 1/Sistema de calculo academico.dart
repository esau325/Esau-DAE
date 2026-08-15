// Constantes utilizadas para determinar el estado académico
const double asistenciaMinima = 75.0;
const double notaAprobacion = 7.0;
const double notaRecuperacion = 6.0;


// Función para validar las calificaciones y la asistencia
bool validarDatos(
  double nota1,
  double nota2,
  double nota3,
  double asistencia,
) {
  if (nota1 < 0 || nota1 > 10 ||
      nota2 < 0 || nota2 > 10 ||
      nota3 < 0 || nota3 > 10) {
    return false;
  }

  if (asistencia < 0 || asistencia > 100) {
    return false;
  }

  return true;
}


// Función para calcular el promedio de las tres calificaciones
double calcularPromedio(double nota1, double nota2, double nota3) {
  return (nota1 + nota2 + nota3) / 3;
}


// Función para determinar el estado académico
String determinarEstado({
  required double promedio,
  required double asistencia,
}) {
  if (asistencia < asistenciaMinima) {
    return 'Sin derecho';
  }

  if (promedio >= notaAprobacion) {
    return 'Aprobado';
  }

  if (promedio >= notaRecuperacion) {
    return 'En recuperación';
  }

  return 'Reprobado';
}


// Función para generar una recomendación
String generarRecomendacion({
  required double promedio,
  required double asistencia,
}) {
  if (asistencia < asistenciaMinima) {
    return 'Debe mejorar su porcentaje de asistencia.';
  }

  if (promedio >= 9) {
    return 'Excelente rendimiento académico. Continúe así.';
  }

  if (promedio >= notaAprobacion) {
    return 'Buen rendimiento. Puede seguir mejorando sus calificaciones.';
  }

  if (promedio >= notaRecuperacion) {
    return 'Debe reforzar los temas para mejorar su promedio.';
  }

  return 'Necesita mejorar sus calificaciones y dedicar más tiempo al estudio.';
}


void main() {
  // Información del estudiante
  final String nombre = 'Carlos Martínez';
  final String codigo = 'EST001';

  final double nota1 = 8.5;
  final double nota2 = 7.5;
  final double nota3 = 9.0;

  final double asistencia = 82.0;

  // El correo es opcional, por eso utilizamos String?
  String? correo;

  // Si correo es null se mostrará "No registrado"
  final String correoVisible = correo ?? 'No registrado';


  // Validación de calificaciones y asistencia
  final bool datosValidos = validarDatos(
    nota1,
    nota2,
    nota3,
    asistencia,
  );

  if (!datosValidos) {
    print('Error: las calificaciones o la asistencia están fuera de rango.');
    return;
  }


  // Cálculo del promedio
  final double promedio = calcularPromedio(
    nota1,
    nota2,
    nota3,
  );


  // Determinar estado académico
  final String estado = determinarEstado(
    promedio: promedio,
    asistencia: asistencia,
  );


  // Generar recomendación
  final String recomendacion = generarRecomendacion(
    promedio: promedio,
    asistencia: asistencia,
  );


  // Reporte final
  print('========= REPORTE ACADÉMICO =========');
  print('Nombre: $nombre');
  print('Código: $codigo');
  print('Correo: $correoVisible');
  print('-------------------------------------');
  print('Nota 1: ${nota1.toStringAsFixed(2)}');
  print('Nota 2: ${nota2.toStringAsFixed(2)}');
  print('Nota 3: ${nota3.toStringAsFixed(2)}');
  print('Promedio: ${promedio.toStringAsFixed(2)}');
  print('Asistencia: ${asistencia.toStringAsFixed(2)}%');
  print('-------------------------------------');
  print('Estado: $estado');
  print('Recomendación: $recomendacion');
  print('=====================================');
}