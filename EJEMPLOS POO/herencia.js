class Animal{
    hacer_sonido(){
        console.log("El animal hace ruido");
    }
}

class Gato extends Animal {
    hacer_sonido(){
        console.log("Miau");
    }
}

const g = new Gato();
g.hacer_sonido();