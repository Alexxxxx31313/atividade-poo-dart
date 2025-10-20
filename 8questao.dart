// Questão 8 – Polimorfismo com Animais

class Animal {
  String nome;
  String tipoAlimentacao;

  Animal(this.nome, this.tipoAlimentacao);

  void emitirSom() {
    print('$nome fez um som.');
  }
}

class Cachorro extends Animal {
  Cachorro(String nome) : super(nome, 'Carnívoro');

  @override
  void emitirSom() {
    print('$nome: Au au!');
  }
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome, 'Herbívoro');

  @override
  void emitirSom() {
    print('$nome: Irrrí!');
  }
}

class Gato extends Animal {
  Gato(String nome) : super(nome, 'Carnívoro');

  @override
  void emitirSom() {
    print('$nome: Miau!');
  }
}

void main() {
  // Criando lista com diferentes tipos de animais
  List<Animal> animais = [
    Cachorro('Rex'),
    Cavalo('Pé de Pano'),
    Gato('Luna')
  ];

  // Polimorfismo: cada um executa seu próprio método emitirSom()
  for (var animal in animais) {
    animal.emitirSom();
  }
}
