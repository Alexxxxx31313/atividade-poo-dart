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

class Vendedor extends Empregado {
  double valorVendas;
  double comissao;

  Vendedor(String nome, String endereco, String telefone, int codigoSetor,
      double salarioBase, double imposto, this.valorVendas, this.comissao)
      : super(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  @override
  double calcularSalario() {
    double salarioComum = super.calcularSalario();
    double valorComissao = valorVendas * comissao / 100;
    return salarioComum + valorComissao;
  }
}

void main() {
  var vend = Vendedor('Carla', 'Rua Nova', '93333-4444', 10, 2500, 10, 20000, 4);
  print('Vendedor: ${vend.nome}');
  print('Salário total: ${vend.calcularSalario()}');
}
