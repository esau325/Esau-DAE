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
      title: 'Perfil Institucional',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const PerfilInstitucional(),
    );
  }
}

class PerfilInstitucional extends StatelessWidget {
  const PerfilInstitucional({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil Institucional'),
      ),

      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),

          decoration: BoxDecoration(
            color: Colors.indigo.shade50,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const Icon(
                Icons.account_circle,
                size: 90,
              ),

              const SizedBox(height: 15),

              const Text(
                'Juan Pérez',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Desarrollo de Software',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.email,
                    size: 24,
                  ),

                  SizedBox(width: 8),

                  Text(
                    'juan.perez@itca.edu.sv',
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                'Áreas de conocimiento',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(
                        Icons.phone_android,
                        size: 35,
                      ),

                      SizedBox(height: 5),

                      Text('Móvil'),
                    ],
                  ),

                  Column(
                    children: [
                      Icon(
                        Icons.language,
                        size: 35,
                      ),

                      SizedBox(height: 5),

                      Text('Web'),
                    ],
                  ),

                  Column(
                    children: [
                      Icon(
                        Icons.code,
                        size: 35,
                      ),

                      SizedBox(height: 5),

                      Text('Código'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}