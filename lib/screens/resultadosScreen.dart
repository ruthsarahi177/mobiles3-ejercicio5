import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../models/estudiante.dart';

class ResultadosScreen extends StatefulWidget {
  final List<Estudiante> estudiantes;

  const ResultadosScreen({
    super.key,
    required this.estudiantes,
  });

  @override
  State<ResultadosScreen> createState() =>
      _ResultadosScreenState();
}

class _ResultadosScreenState extends State<ResultadosScreen> {
  int indice = 0;

  // COLOR SEGÚN EL ESTADO
  Color colorEstado(String estado) {
    if (estado == 'Aprobado') {
      return Colors.green;
    } else if (estado == 'Supletorio') {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // PROMEDIO DEL CURSO
  double promedioCurso() {
    double suma = 0;

    for (Estudiante estudiante in widget.estudiantes) {
      suma += estudiante.promedio;
    }

    return suma / widget.estudiantes.length;
  }

  // NOTA MÁXIMA
  double notaMaxima() {
    double maxima = widget.estudiantes[0].promedio;

    for (Estudiante estudiante in widget.estudiantes) {
      if (estudiante.promedio > maxima) {
        maxima = estudiante.promedio;
      }
    }

    return maxima;
  }

  // NOTA MÍNIMA
  double notaMinima() {
    double minima = widget.estudiantes[0].promedio;

    for (Estudiante estudiante in widget.estudiantes) {
      if (estudiante.promedio < minima) {
        minima = estudiante.promedio;
      }
    }

    return minima;
  }

  // PORCENTAJE DE APROBADOS
  double porcentajeAprobados() {
    int aprobados = 0;

    for (Estudiante estudiante in widget.estudiantes) {
      if (estudiante.estado == 'Aprobado') {
        aprobados++;
      }
    }

    return (aprobados / widget.estudiantes.length) * 100;
  }

  // DESVIACIÓN ESTÁNDAR
  double desviacionEstandar() {
    double media = promedioCurso();
    double suma = 0;

    for (Estudiante estudiante in widget.estudiantes) {
      double diferencia = estudiante.promedio - media;

      suma += diferencia * diferencia;
    }

    return sqrt(suma / widget.estudiantes.length);
  }

  // PESTAÑA 1: LISTADO
  Widget listado() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: widget.estudiantes.length,
      itemBuilder: (context, index) {
        Estudiante estudiante = widget.estudiantes[index];

        Color color = colorEstado(estudiante.estado);

        return Card(
          child: ListTile(
            leading: Icon(
              Icons.person,
              color: color,
            ),
            title: Text(estudiante.nombre),
            subtitle: Text(
              estudiante.estado,
              style: TextStyle(color: color),
            ),
            trailing: Text(
              estudiante.promedio.toStringAsFixed(2),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        );
      },
    );
  }

  // TARJETA REUTILIZABLE DE ESTADÍSTICAS
  Widget tarjetaEstadistica(
    String titulo,
    String valor,
    IconData icono,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(
          icono,
          color: Colors.indigo,
        ),
        title: Text(titulo),
        trailing: Text(
          valor,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
    );
  }

  // PESTAÑA 2: ESTADÍSTICAS
  Widget estadisticas() {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        tarjetaEstadistica(
          'Total de estudiantes',
          widget.estudiantes.length.toString(),
          Icons.groups,
        ),

        tarjetaEstadistica(
          'Promedio del curso',
          promedioCurso().toStringAsFixed(2),
          Icons.calculate,
        ),

        tarjetaEstadistica(
          'Nota máxima',
          notaMaxima().toStringAsFixed(2),
          Icons.arrow_upward,
        ),

        tarjetaEstadistica(
          'Nota mínima',
          notaMinima().toStringAsFixed(2),
          Icons.arrow_downward,
        ),

        tarjetaEstadistica(
          'Porcentaje de aprobados',
          '${porcentajeAprobados().toStringAsFixed(2)}%',
          Icons.percent,
        ),

        tarjetaEstadistica(
          'Desviación estándar',
          desviacionEstandar().toStringAsFixed(2),
          Icons.bar_chart,
        ),
      ],
    );
  }

  // PESTAÑA 3: RANKING
  Widget ranking() {
    List<Estudiante> ordenados =
        List<Estudiante>.from(widget.estudiantes);

    // ORDENAR POR PROMEDIO Y NOMBRE
    ordenados.sort((a, b) {
      if (a.promedio == b.promedio) {
        return a.nombre.toLowerCase().compareTo(
          b.nombre.toLowerCase(),
        );
      }

      return b.promedio.compareTo(a.promedio);
    });

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: ordenados.length,
      itemBuilder: (context, index) {
        Estudiante estudiante = ordenados[index];

        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              child: Text('${index + 1}'),
            ),
            title: Text(estudiante.nombre),
            subtitle: Text(
              estudiante.estado,
              style: TextStyle(
                color: colorEstado(estudiante.estado),
              ),
            ),
            trailing: Text(
              estudiante.promedio.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  // INTERFAZ PRINCIPAL
  @override
  Widget build(BuildContext context) {
    List<Widget> pantallas = [
      listado(),
      estadisticas(),
      ranking(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados'),
      ),
      body: pantallas[indice],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indice,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        onTap: (valor) {
          setState(() {
            indice = valor;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Listado',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Estadísticas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Ranking',
          ),
        ],
      ),
    );
  }
}