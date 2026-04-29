class Cuenta {
    constructor(saldo){
        this.saldo = saldo;
    }
    depositar(monto){
        this.saldo +=monto;
    }

    retirar(monto){
        this.saldo -=monto;
    }

    mostrar(){
        console.log("Saldo:", this.saldo);
    }
}

const c1 = new Cuenta (0);
c1.depositar(50);
c1.depositar(50);
c1.mostrar();
c1.retirar(20);
c1.mostrar();