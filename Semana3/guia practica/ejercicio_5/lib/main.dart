import 'package:flutter/material.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tarjeta Profesional',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const TarjetaProfesional(),
    );
  }
}

class TarjetaProfesional extends StatelessWidget {
  const TarjetaProfesional({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi perfil profesional'),
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 370,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(24),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // LOGO PERSONAL
                Container(
                  width: 110,
                  height: 110,

                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(55),
                  ),

                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'EM',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        '</>',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // NOMBRE
                const Text(
                  'Esau Adalberto Martinez Vasquez',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // ROL PROFESIONAL
                const Text(
                  'Tec. Desarrollador de Software',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 15),

                // DESCRIPCIÓN
                const Text(
                  'Estudiante de Desarrollo de Software con conocimientos '
                  'en desarrollo web y bases de datos. Interesado en crear '
                  'soluciones funcionales y continuar fortaleciendo mis habilidades.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                // SECCIÓN DE TECNOLOGÍAS
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Tecnologías dominadas',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // HTML
                          const Column(
                            children: [
                              Icon(
                                Icons.code,
                                size: 36,
                              ),

                              SizedBox(height: 7),

                              Text(
                                'HTML',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          // CSS
                          const Column(
                            children: [
                              Icon(
                                Icons.palette,
                                size: 36,
                              ),

                              SizedBox(height: 7),

                              Text(
                                'CSS',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          // BASES DE DATOS
                          const Column(
                            children: [
                              Icon(
                                Icons.storage,
                                size: 36,
                              ),

                              SizedBox(height: 7),

                              Text(
                                'BD',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // SECCIÓN DE CONTACTO
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contacto',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Icon(
                            Icons.email,
                            size: 25,
                          ),

                          SizedBox(width: 10),

                          Text(
                            'adalbertojr325@gmail.com',
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 25,
                          ),

                          SizedBox(width: 10),

                          Text(
                            '7488-2571',
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}