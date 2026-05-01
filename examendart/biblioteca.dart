class Biblioteca {
  String nombre;
  String ciudad;
  int totalLibros;

  Biblioteca(this.nombre, this.ciudad, this.totalLibros);

  // prestar libros 
  void prestarLibro(int cantidad) {
    if (cantidad > 0 && cantidad <= totalLibros) {
      totalLibros -= cantidad;
      print('Se han prestado $cantidad libros. Libros restantes: $totalLibros');
    } else {
      print('Error: No hay suficientes libros o cantidad inválida. Disponibles: $totalLibros');
    }
  }

  //  devolver libros
  void devolverLibro(int cantidad) {
    if (cantidad > 0) {
      totalLibros += cantidad;
      print('Se han devuelto $cantidad libros. Nuevo total: $totalLibros');
    }
  }

  // estado actual de la biblioteca
  void mostrarEstado() {
    print('--- Estado de la Biblioteca ---');
    print('Nombre: $nombre');
    print('Ciudad: $ciudad');
    print('Libros disponibles: $totalLibros');
    print('-------------------------------');
  }
}

class BibliotecaUniversitaria extends Biblioteca {
  int cupoEstudiantes;
  int estudiantesRegistrados = 0;

  BibliotecaUniversitaria(
    String nombre, 
    String ciudad, 
    int totalLibros, 
    this.cupoEstudiantes
  ) : super(nombre, ciudad, totalLibros);

  // Registro de estudiantes con cupo
  void registrarEstudiante() {
    if (estudiantesRegistrados < cupoEstudiantes) {
      estudiantesRegistrados++;
      print('Estudiante registrado con éxito. ($estudiantesRegistrados/$cupoEstudiantes)');
    } else {
      print('Error: No hay cupo disponible para más estudiantes.');
    }
  }

  // Sobrescribimos mostrarEstado para incluir info de la universidad
  @override
  void mostrarEstado() {
    super.mostrarEstado();
    print('Cupo Estudiantes: $cupoEstudiantes');
    print('Estudiantes Registrados: $estudiantesRegistrados');
    print('-------------------------------');
  }
}

void main() {
  // Ejemplo de uso
  var miUni = BibliotecaUniversitaria('Biblioteca UMSA', 'La Paz', 150, 3);

  miUni.mostrarEstado();
  miUni.prestarLibro(20);
  miUni.registrarEstudiante();
  miUni.registrarEstudiante();
  miUni.registrarEstudiante(); // Esto debería fallar por cupo
  miUni.mostrarEstado();
}