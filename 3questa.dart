class Pessoa {
  String nome;
  String endereco;
  String telefone;

  Pessoa(this.nome, this.endereco, this.telefone);
}

class Empregado extends Pessoa {
  int codigoSetor;
  double salarioBase;
  double imposto;

  Empregado(String nome, String endereco, String telefone,
      this.codigoSetor, this.salarioBase, this.imposto)
      : super(nome, endereco, telefone);

  double calcularSalario() {
    return salarioBase - (salarioBase * imposto / 100);
  }
}

void main() {
  var emp = Empregado('Lucas', 'Rua Verde', '98888-4444', 12, 3000, 10);
  print('Empregado: ${emp.nome}');
  print('Salário final: ${emp.calcularSalario()}');
}
