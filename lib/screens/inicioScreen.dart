
import 'package:material_ui/material_ui.dart';

import '../models/estudiante.dart';
import 'resultadosScreen.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final TextEditingController datos = TextEditingController();

  // MOSTRAR MENSAJES DE ERROR
  void mostrarError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
      ),
    );
  }

  // PROCESAR ESTUDIANTES
  void procesarNotas() {
    List<Estudiante> estudiantes = [];

    List<String> lineas = datos.text.split('\n');

    for (int i = 0; i < lineas.length; i++) {
      String linea = lineas[i].trim();

      // IGNORAR LÍNEAS VACÍAS
      if (linea.isEmpty) {
        continue;
      }

      List<String> campos = linea.split(';');

      // VALIDAR FORMATO
      if (campos.length != 4) {
        mostrarError(
          'Línea ${i + 1}: formato incorrecto.',
        );
        return;
      }

      String nombre = campos[0].trim();

      // VALIDAR NOMBRE
      if (nombre.isEmpty) {
        mostrarError(
          'Línea ${i + 1}: ingrese un nombre.',
        );
        return;
      }

      List<double> notas = [];

      // VALIDAR LAS TRES NOTAS
      for (int j = 1; j <= 3; j++) {
        double? nota = double.tryParse(campos[j].trim());

        if (nota == null ||
            !nota.isFinite ||
            nota < 0 ||
            nota > 10) {
          mostrarError(
            'Línea ${i + 1}: la nota $j debe estar entre 0 y 10.',
          );
          return;
        }

        notas.add(nota);
      }

      // CREAR OBJETO ESTUDIANTE
      Estudiante estudiante = Estudiante(nombre, notas);

      estudiantes.add(estudiante);
    }

    // VALIDAR CANTIDAD DE ESTUDIANTES
    if (estudiantes.length < 5) {
      mostrarError('Debe ingresar al menos 5 estudiantes.');
      return;
    }

    // NAVEGACIÓN
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultadosScreen(
          estudiantes: estudiantes,
        ),
      ),
    );
  }

  @override
  void dispose() {
    datos.dispose();
    super.dispose();
  }

  // INTERFAZ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas de un curso'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Registro de estudiantes',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Ingrese un estudiante por línea con el formato:',
            ),

            const SizedBox(height: 10),

            const Text(
              'Nombre;Nota1;Nota2;Nota3',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: datos,
              maxLines: 10,
              decoration: const InputDecoration(
                labelText: 'Estudiantes y notas',
                alignLabelWithHint: true,
                hintText: 'Ana;9;8;10\nCarlos;7;8;9',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: procesarNotas,
              icon: const Icon(Icons.calculate),
              label: const Text('Procesar notas'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}