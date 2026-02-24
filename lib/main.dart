import 'package:flutter/material.dart';
import 'package:myapp/pantallas/perfil.dart';
import 'package:myapp/pantallas/tono_de_alarma.dart';
import 'package:myapp/pantallas/historial_de_tomas.dart';

void main() {
  runApp(const MiAppSalud());
}

class MiAppSalud extends StatelessWidget {
  const MiAppSalud({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PaginaPerfil(),
        '/alarmas': (context) => const PaginaAlarmas(),
        '/historial': (context) => const PaginaHistorial(),
      },
    );
  }
}
