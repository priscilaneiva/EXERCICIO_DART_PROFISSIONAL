/// Representa as classificações oficiais de IMC segundo a OMS.
enum ClassificacaoImc {
  magrezaGrave('Magreza grave'),
  magrezaModerada('Magreza moderada'),
  magrezaLeve('Magreza leve'),
  saudavel('Saudável'),
  sobrepeso('Sobrepeso'),
  obesidadeGrau1('Obesidade Grau I'),
  obesidadeGrau2('Obesidade Grau II (severa)'),
  obesidadeGrau3('Obesidade Grau III (mórbida)');

  /// Descrição legível da classificação.
  final String descricao;

  const ClassificacaoImc(this.descricao);
}