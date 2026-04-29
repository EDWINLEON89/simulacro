class Persona {
    constructor(nombre, edad){
        this.nombre = nombre;
        this.edad = edad;
    }

    saludar(){
        console.log("Hola soy " + this.nombre);
        console.log("Tengo " + this.edad + " años");
    }
}

const p1 = new Persona("Carlos",27);
p1.saludar();