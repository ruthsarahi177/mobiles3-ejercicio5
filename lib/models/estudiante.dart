class Estudiante {
  String nombre;
  List<double> notas;
  double promedio = 0;
  String estado = '';

  Estudiante(this.nombre, this.notas) {
    calcularPromedio();
    determinarEstado();
  }

  void calcularPromedio() {
    double suma = 0;

    for (double nota in notas) {
      suma += nota;
    }

    promedio = suma / notas.length;
  }

  void determinarEstado() {
    if (promedio >= 7) {
      estado = 'Aprobado';
    } else if (promedio >= 5) {
      estado = 'Supletorio';
    } else {
      estado = 'Reprobado';
    }
  }
}