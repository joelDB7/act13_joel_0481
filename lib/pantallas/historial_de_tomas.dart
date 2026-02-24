import 'package:flutter/material.dart';

// --- WIDGET PARA EL TÍTULO SUPERIOR ---
Widget tituloSuperior() {
  return Container(
    width: double.infinity,
    color: const Color(0xFF0D47A1), // Azul fuerte
    padding: const EdgeInsets.symmetric(vertical: 10),
    alignment: Alignment.center,
    child: const Text(
      "Joel Delgado 6j",
      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );
}

// --- PÁGINA 3: HISTORIAL ---
class PaginaHistorial extends StatelessWidget {
  const PaginaHistorial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF90CAF9),
      body: SafeArea(
        child: Column(
          children: [
            tituloSuperior(),
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(10),
              child: const Text("Historial de tomas", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: const LinearGradient(colors: [Colors.black, Colors.blue]),
                ),
                child: const Row(
                  children: [
                    Expanded(child: Center(child: Text("Hoy", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                    VerticalDivider(color: Colors.white24),
                    Expanded(child: Center(child: Text("Semana", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                    VerticalDivider(color: Colors.white24),
                    Expanded(child: Center(child: Text("Todo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    color: Colors.yellow,
                    child: const Text("Regresar", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: [
                  _itemH("Ibuprofeno", "10:10 am", true),
                  _itemH("Quetorolaco", "8:30 pm", true),
                  _itemH("Mexapin", "5:20 am", false),
                  _itemH("Ibuprofeno", "11:00 pm", true),
                  _itemH("Quetorolaco", "7:30 pm", false),
                  _itemH("Mexapin", "6:40 am", false),
                  _itemH("Ibuprofeno", "9:50 pm", true),
                  _itemH("Mexapin", "12:00 pm", false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemH(String n, String h, bool t) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.black), borderRadius: BorderRadius.circular(5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(n, style: const TextStyle(fontWeight: FontWeight.bold)), Text(h)]),
          Text(t ? "✓ Tomada" : "✗ No Tomada", style: TextStyle(color: t ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
