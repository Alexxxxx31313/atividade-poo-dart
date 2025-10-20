// pessoa.dart
class Pessoa {
  String _nome;
  String _endereco;
  String _telefone;

  // Construtor padrão
  Pessoa()
      : _nome = '',
        _endereco = '',
        _telefone = '';

  // Construtor com parâmetros
  Pessoa.completo(this._nome, this._endereco, this._telefone);

  // Construtor alternativo (apenas nome e telefone)
  Pessoa.parcial(this._nome, this._telefone) : _endereco = '';

  // Getters
  String get nome => _nome;
  String get endereco => _endereco;
  String get telefone => _telefone;

  // Setters
  set nome(String novoNome) => _nome = novoNome;
  set endereco(String novoEndereco) => _endereco = novoEndereco;
  set telefone(String novoTelefone) => _telefone = novoTelefone;

  // Exibir dados
  void mostrarInfo() {
    print('Nome: $_nome');
    print('Endereço: $_endereco');
    print('Telefone: $_telefone');
  }
}

void main() {
  // Testando os construtores
  Pessoa p1 = Pessoa();
  Pessoa p2 = Pessoa.completo('Ana', 'Rua das Flores, 123', '99999-1111');
  Pessoa p3 = Pessoa.parcial('Carlos', '98888-2222');

  print('Pessoa 1:');
  p1.mostrarInfo();

  print('\nPessoa 2:');
  p2.mostrarInfo();

  print('\nPessoa 3:');
  p3.mostrarInfo();
}
