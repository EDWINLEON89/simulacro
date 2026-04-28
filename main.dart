class Animal {
  // Atributos
  String nombre;
  String especie;
  int edad;

  // Constructor
  Animal(this.nombre, this.especie, this.edad);

  // Método genérico
  void hacerSonido() {
    print('$nombre hace un sonido genérico.');
  }

  // Muestra los datos del animal
  void mostrarInfo() {
    print('--- Info del Animal ---');
    print('Nombre:  $nombre');
    print('Especie: $especie');
    print('Edad:    $edad años');
  }

  // Retorna true si tiene 3 o más años
  bool esAdulto() {
    return edad >= 3;
  }
}
class Perro extends Animal {

  // Constructor que llama al constructor del padre con "super"
  Perro(String nombre, String especie, int edad)
      : super(nombre, especie, edad);

  // Sobreescribe hacerSonido()
  @override
  void hacerSonido() {
    print('¡Guau! Soy $nombre');
  }

  // Método exclusivo de Perro
  void buscarPelota() {
    print('$nombre está buscando la pelota!');
  }
}
void main() {
  // Objeto Animal
  Animal miAnimal = Animal('León', 'Felino', 5);
  miAnimal.mostrarInfo();
  miAnimal.hacerSonido();
  print('¿Es adulto? ${miAnimal.esAdulto()}'); // true

  print(''); // línea en blanco

  // Objeto Perro
  Perro miPerro = Perro('Rex', 'Canino', 2);
  miPerro.mostrarInfo();
  miPerro.hacerSonido();         // sobreescrito
  print('¿Es adulto? ${miPerro.esAdulto()}'); // false (2 < 3)
  miPerro.buscarPelota();
}