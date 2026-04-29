class Volador{
    volar(){
        throw new Error ("Debes implementar el metodo volar()");
    }
}

class Pajaro extends Volador{
    volar(){
        console.log("Volando...");
    }
}

const p = new Pajaro();
p.volar();