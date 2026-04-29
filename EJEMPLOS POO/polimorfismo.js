function hacerSonido(animal){
    animal.sonido();
}

class Gato {
    sonido(){
        console.log("Miau");
    }
}

class Oveja {
    sonido(){
        console.log("beeeeee");
    }
}

hacerSonido(new Gato());
hacerSonido(new Oveja());