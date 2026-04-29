class Cuenta2 {
    #saldo = 0; //privado

    depositar(monto){
        if(monto>0){
            this.#saldo += monto;
        }
        else {
            console.log("El monto debe ser mayor a 0");
        }
    }

    retirar(monto){
        if(monto>0){
            this.#saldo -= monto;
        }
        else {
            console.log("El monto debe ser mayor a 0");
        }
    }

    getSaldo(){
        return this.#saldo;
    }
}

const c = new Cuenta2();
c.depositar(200);
c.retirar(35);
console.log(c.getSaldo());