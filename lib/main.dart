import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

//void/ main() {
  //runApp(const MeuAppCafe());
//}

void main() => runApp(
  DevicePreview(
    enabled: true,
    builder: (context) => MeuAppCafe(), // Wrap your app
  ),
);

//class MeuAppCafe extends StatelessWidget {
  //const MeuAppCafe({super.key});

  //@override
  //Widget build(BuildContext context) {
    //return MaterialApp(
      //title: 'Meu App Cafe',
      //theme: ThemeData(primarySwatch: Colors.brown),
      //home: const PaginaHome(), 
    //);
  //}
//}
class MeuAppCafe extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const PaginaHome(),
    );
  }
}


class PaginaHome extends StatefulWidget {
  const PaginaHome({super.key});

  @override
  State<PaginaHome> createState() => _PaginaHomeState();
}

class _PaginaHomeState extends State<PaginaHome> {
  int _contadorCafes = 0;

  final List<String> _diarioNotas = [];
  final TextEditingController _controladorTexto = TextEditingController();

  void _incrementarCafe() {
    setState(() {
      _contadorCafes++;
    });
  }

  void _adicionarNota() {
    if (_controladorTexto.text.isNotEmpty) {
      setState(() {
        _diarioNotas.add('Café #${_contadorCafes + 1} : ${_controladorTexto.text}');
        _controladorTexto.clear();
      });
      _incrementarCafe();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F2E9),
      appBar: AppBar(
        title: const Text("Contador de Café ☕"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset('images/logo_cafe.png', height: 120),

            const SizedBox(height: 20),

            Text(
              "Cafés de hoje: $_contadorCafes",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const Divider(height: 40),

            TextField(
              controller: _controladorTexto,
              decoration: const InputDecoration(
                labelText: "Como estava este café?",
                border: OutlineInputBorder(),
                hintText: "Ex: Café de porra",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _adicionarNota,         // ← era 'onPressed' (indefinido)
              icon: const Icon(
                Icons.coffee,                    // ← era 'coffe' (typo)
                color: Colors.white,             // ← era Color() sem argumento
              ),
              label: const Text(
                'Registrar anotação',
                style: TextStyle(color: Colors.white), // ← era Color() sem argumento
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,   // ← estava vazio
              ),
            ),
              
            // Lista de notas registradas
            const SizedBox(height: 30),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _diarioNotas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.coffee, color: Colors.brown),
                    title: Text(_diarioNotas[index]),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}