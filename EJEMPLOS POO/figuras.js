class Figura{
    area(){
        throw new Error("Debe implementar el metodo");
    }
}

class Cuadrado extends Figura{
    constructor(lado) {
        super();
        this.lado = lado;
    }

    area(){
        return this.lado * this.lado;
    }
}

class Rectangulo extends Figura{
    constructor(base,altura) {
        super();
        this.base = base;
        this.altura = altura;
    }

    area(){
        return this.base * this.altura;
    }
}

const c = new Cuadrado(5);
console.log(c.area());

const r = new Rectangulo(5,2);
console.log(r.area());
