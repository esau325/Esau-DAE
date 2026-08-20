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
      title: 'Información del Módulo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const InformacionModulo(),
    );
  }
}

class InformacionModulo extends StatelessWidget {
  const InformacionModulo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi módulo'),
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
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Desarrollo de Aplicaciones Móviles',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Duración: 80 horas',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Modalidad: Semipresencial',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Tecnología principal: Flutter',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 25),

              const Row(
                children: [
                  Icon(
                    Icons.school,
                    size: 30,
                  ),

                  SizedBox(width: 10),

                  Text(
                    'Técnico en Desarrollo de Software',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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