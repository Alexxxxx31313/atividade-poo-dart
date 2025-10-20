class Empregado {
  String nome;
  String endereco;
  String telefone;
  int codigoSetor;
  double salarioBase;
  double imposto;

  Empregado(this.nome, this.endereco, this.telefone, this.codigoSetor,
      this.salarioBase, this.imposto);

  double calcularSalario() {
    return salarioBase - (salarioBase * imposto / 100);
  }
}

class Operario extends Empregado {
  double valorProducao;
  double comissao;

  Operario(String nome, String endereco, String telefone, int codigoSetor,
      double salarioBase, double imposto, this.valorProducao, this.comissao)
      : super(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  @override
  double calcularSalario() {
    double salarioComum = super.calcularSalario();
    double valorComissao = valorProducao * comissao / 100;
    return salarioComum + valorComissao;
  }
}

void main() {
  var op = Operario('Rafael', 'Rua Azul', '95555-6666', 4, 2000, 8, 10000, 5);
  print('Operário: ${op.nome}');
  print('Salário com comissão: ${op.calcularSalario()}');
}
