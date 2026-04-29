class CuentaBancaria {
  // Atributos
  String titular;
  String numeroCuenta;
  double saldo;

  // Constructor
  CuentaBancaria(this.titular, this.numeroCuenta, this.saldo);

  // Depositar dinero
  void depositar(double monto) {
    saldo += monto;
    print('Depósito exitoso. Nuevo saldo: $saldo');
  }

  // Retirar dinero con validación
  void retirar(double monto) {
    if (monto <= saldo) {
      saldo -= monto;
      print('Retiro exitoso. Nuevo saldo: $saldo');
    } else {
      print('Error: fondos insuficientes. Saldo actual: $saldo');
    }
  }

  // Mostrar datos
  void mostrarEstado() {
    print('--- Estado de Cuenta ---');
    print('Titular: $titular');
    print('Número de Cuenta: $numeroCuenta');
    print('Saldo: $saldo');
  }
}

class CuentaEmpresarial extends CuentaBancaria {
  // Atributo extra
  double limiteCredito;

  // Constructor
  CuentaEmpresarial(
    String titular,
    String numeroCuenta,
    double saldo,
    this.limiteCredito,
  ) : super(titular, numeroCuenta, saldo);

  // Solicitar crédito con validación
  void solicitarCredito(double monto) {
    if (monto <= limiteCredito) {
      saldo += monto;
      print('Crédito aprobado. Nuevo saldo: $saldo');
    } else {
      print('Crédito rechazado. Límite disponible: $limiteCredito');
    }
  }
}

void main() {
  // Cuenta normal
  CuentaBancaria c1 =
      CuentaBancaria('Edwin Leon', 'CB-001', 1000);

       c1.mostrarEstado(); 
  c1.depositar(500);
  c1.retirar(200);
  c1.retirar(5000);

  print('');

  // Cuenta empresarial
  CuentaEmpresarial c2 =
      CuentaEmpresarial('Empresa Plafonbol', 'CE-001', 5000, 3000);

  c2.mostrarEstado();
  c2.solicitarCredito(2000);
  c2.solicitarCredito(5000);
}