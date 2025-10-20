// Questão 7 – Hierarquia de classes de Animais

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
    print('$nome está correndo alegremente.');
  }
}

class Cavalo extends Animal {
  Cavalo(String nome) : super(nome, 'Herbívoro');

  @override
  void emitirSom() {
    print('$nome: Irrrí!');
  }

  void correr() {
    print('$nome está galopando pelo campo.');
  }
}

class Gato extends Animal {
  Gato(String nome) : super(nome, 'Carnívoro');

  @override
  void emitirSom() {
    print('$nome: Miau!');
  }

  void arranhar() {
    print('$nome está arranhando o sofá.');
  }
}

void main() {
  var cachorro = Cachorro('Rex');
  var cavalo = Cavalo('Pé de Pano');
  var gato = Gato('Luna');

  cachorro.emitirSom();
  cachorro.correr();

  cavalo.emitirSom();
  cavalo.correr();

  gato.emitirSom();
  gato.arranhar();
}
