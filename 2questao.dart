class Pessoa {
  String nome;
  String endereco;
  String telefone;

  Pessoa(this.nome, this.endereco, this.telefone);
}

class Fornecedor extends Pessoa {
  double valorCredito;
  double valorDivida;

  Fornecedor(
      String nome, String endereco, String telefone, this.valorCredito, this.valorDivida)
      : super(nome, endereco, telefone);

  double obterSaldo() {
    return valorCredito - valorDivida;
  }
}

void main() {
  var fornecedor = Fornecedor('Carlos', 'Rua 5', '99999-1111', 5000, 1200);
  print('Fornecedor: ${fornecedor.nome}');
  print('Saldo disponível: ${fornecedor.obterSaldo()}');
}
