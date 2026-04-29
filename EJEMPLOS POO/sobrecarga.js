class Operaciones{
    sumar(a,b,c){
        if(c!== undefined){
            return a+b+c;
        }
        return a+b;
    }
}

const op = new Operaciones();
console.log(op.sumar(2,3));
console.log(op.sumar(2,3,7));
