String validarAcceso(String usuario, String contrasena, bool activo) {
  const String usuarioCorrecto = 'admin';
  const String contrasenaCorrecta = '1234';

  if (usuario.isEmpty || contrasena.isEmpty) {
    return 'Debe completar todos los campos';
  }

  if (usuario != usuarioCorrecto || contrasena != contrasenaCorrecta) {
    return 'Credenciales incorrectas';
  }

  if (!activo) {
    return 'Usuario inactivo';
  }

  return 'Acceso concedido';
}

void main() {
  String usuario = 'admin';
  String contrasena = '1234';
  bool activo = true;

  String resultado = validarAcceso(usuario, contrasena, activo);

  print(resultado);
}