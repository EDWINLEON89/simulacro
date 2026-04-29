class Persona{
    hablar(){
        console.log("Hola");
    }
}

class Robot{
    ejecutar(persona){
        persona.hablar();
    }
}

const p = new Persona();
const r = new Robot();

r.ejecutar(p);