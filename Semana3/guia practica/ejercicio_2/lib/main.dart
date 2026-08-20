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
      title: 'Tecnologías móviles',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const TarjetaTecnologia(),
    );
  }
}

class TarjetaTecnologia extends StatelessWidget {
  const TarjetaTecnologia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tecnologías móviles'),
      ),

      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),

          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const Icon(
                Icons.phone_android,
                size: 80,
              ),

              const SizedBox(height: 15),

              const Text(
                'Flutter',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Framework para desarrollo multiplataforma',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  Column(
                    children: [
                      const Icon(
                        Icons.android,
                        size: 40,
                      ),

                      const SizedBox(height: 8),

                      const Text('Android'),
                    ],
                  ),

                  Column(
                    children: [
                      const Icon(
                        Icons.language,
                        size: 40,
                      ),

                      const SizedBox(height: 8),

                      const Text('Web'),
                    ],
                  ),

                  Column(
                    children: [
                      const Icon(
                        Icons.desktop_windows,
                        size: 40,
                      ),

                      const SizedBox(height: 8),

                      const Text('Desktop'),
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