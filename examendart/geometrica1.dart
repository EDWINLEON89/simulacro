import 'dart:math';

// Clase base
class Figura {
  String nombre;
  String color;
  int numLados;

  // Constructor
  Figura(this.nombre, this.color, this.numLados);

  // Método describir
  void describir() {
    print("Soy una figura geométrica llamada $nombre");
  }

  // Método mostrar información
  void mostrarInfo() {
    print("Nombre: $nombre");
    print("Color: $color");
    print("Número de lados: $numLados");
  }

  // Método que evalúa si tiene muchos lados
  bool tieneMuchosLados() {
    return numLados > 4;
  }
}

// Clase hija
class Circulo extends Figura {

  // Constructor (círculo tiene 0 lados)
  Circulo(String nombre, String color) : super(nombre, color, 0);

  // Sobrescribiendo describir
  @override
  void describir() {
    print("Soy un círculo, una figura sin lados.");
  }

  // Método para calcular área
  double calcularArea(double radio) {
    return pi * radio * radio;
  }
}

// Función principal
void main() {
  // Crear objeto Figura
  Figura cuadrado = Figura("Cuadrado", "Azul", 4);
  cuadrado.describir();
  cuadrado.mostrarInfo();
  print("¿Tiene muchos lados? ${cuadrado.tieneMuchosLados()}");

  print("\n-------------------\n");

  // Crear objeto Circulo
  Circulo circulo = Circulo("Círculo", "Negro");
  circulo.describir();
  circulo.mostrarInfo();

  double area = circulo.calcularArea(5);
  print("Área del círculo: $area");
}