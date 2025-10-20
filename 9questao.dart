// Questão 9 – Classe Veterinário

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

class Veterinario {
  void examinar(Animal animal) {
    print('Examinando ${animal.nome}...');
    animal.emitirSom();
  }
}

void main() {
  var vet = Veterinario();
  var cachorro = Cachorro('Bolt');
  var cavalo = Cavalo('Relâmpago');
  var gato = Gato('Mimi');

  vet.examinar(cachorro);
  vet.examinar(cavalo);
  vet.examinar(gato);
}
