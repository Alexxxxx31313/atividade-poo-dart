// Questão 10 – Zoológico com 10 jaulas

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

  void correr() {
    print('$nome está correndo feliz.');
  }
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome, 'Herbívoro');

  @override
  void emitirSom() {
    print('$nome: Irrrí!');
  }

  void correr() {
    print('$nome está galopando.');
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
  // Criando o zoológico com 10 jaulas (lista de animais)
  List<Animal> zoologico = [
    Cachorro('Rex'),
    Cavalo('Pé de Pano'),
    Gato('Luna'),
    Cachorro('Bob'),
    Gato('Mimi'),
    Cavalo('Trovão'),
    Cachorro('Lulu'),
    Cavalo('Relâmpago'),
    Gato('Nina'),
    Cachorro('Toby')
  ];

  // Percorrendo cada jaula
  for (var animal in zoologico) {
    print('\nNa jaula está: ${animal.nome}');
    animal.emitirSom();

    if (animal is Cachorro) {
      animal.correr();
    } else if (animal is Cavalo) {
      animal.correr();
    }
  }
}
