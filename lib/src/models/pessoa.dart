/// Modelo que representa os dados antropométricos de uma pessoa.
class Pessoa {
  final String nome;
  final double pesoKg;
  final double alturaMetros;

  /// Cria uma instância de [Pessoa] validando os valores informados.
  ///
  /// Lança [ArgumentError] caso o nome esteja vazio ou peso/altura sejam inválidos.
  Pessoa({
    required this.nome,
    required this.pesoKg,
    required this.alturaMetros,
  }) {
    if (nome.trim().isEmpty) {
      throw ArgumentError.value(nome, 'nome', 'O nome não pode ser vazio.');
    }
    if (pesoKg <= 0 || pesoKg > 600) {
      throw ArgumentError.value(
        pesoKg,
        'pesoKg',
        'O peso deve ser maior que 0 e menor ou igual a 600 kg.',
      );
    }
    if (alturaMetros <= 0.4 || alturaMetros > 3.0) {
      throw ArgumentError.value(
        alturaMetros,
        'alturaMetros',
        'A altura deve estar entre 0.40 m e 3.00 m.',
      );
    }
  }
}