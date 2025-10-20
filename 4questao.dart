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

class Administrador extends Empregado {
  double ajudaDeCusto;

  Administrador(String nome, String endereco, String telefone, int codigoSetor,
      double salarioBase, double imposto, this.ajudaDeCusto)
      : super(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  @override
  double calcularSalario() {
    return super.calcularSalario() + ajudaDeCusto;
  }
}

void main() {
  var admin =
      Administrador('Patrícia', 'Av. Central', '97777-1111', 2, 5000, 10, 800);
  print('Administrador: ${admin.nome}');
  print('Salário total: ${admin.calcularSalario()}');
}
