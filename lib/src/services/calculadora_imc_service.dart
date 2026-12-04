import 'dart:math';

import '../enums/classificacao_imc.dart';
import '../models/pessoa.dart';

/// Resultado consolidado do cálculo de IMC.
class ResultadoImc {
  final Pessoa pessoa;
  final double valorImc;
  final ClassificacaoImc classificacao;

  const ResultadoImc({
    required this.pessoa,
    required this.valorImc,
    required this.classificacao,
  });

  @override
  String toString() {
    return 'Paciente: ${pessoa.nome} | '
        'IMC: ${valorImc.toStringAsFixed(2)} | '
        'Classificação: ${classificacao.descricao}';
  }
}

/// Serviço responsável pelas regras de negócio do cálculo de IMC.
class CalculadoraImcService {
  /// Calcula o valor numérico do IMC a partir do [pesoKg] e [alturaMetros].
  double calcularValor({
    required double pesoKg,
    required double alturaMetros,
  }) {
    if (pesoKg <= 0 || alturaMetros <= 0) {
      throw ArgumentError('Peso e altura devem ser maiores que zero.');
    }
    return pesoKg / pow(alturaMetros, 2);
  }

  /// Determina a [ClassificacaoImc] correspondente ao [imc] informado.
  ClassificacaoImc classificar(double imc) {
    if (imc < 16.0) return ClassificacaoImc.magrezaGrave;
    if (imc < 17.0) return ClassificacaoImc.magrezaModerada;
    if (imc < 18.5) return ClassificacaoImc.magrezaLeve;
    if (imc < 25.0) return ClassificacaoImc.saudavel;
    if (imc < 30.0) return ClassificacaoImc.sobrepeso;
    if (imc < 35.0) return ClassificacaoImc.obesidadeGrau1;
    if (imc < 40.0) return ClassificacaoImc.obesidadeGrau2;
    return ClassificacaoImc.obesidadeGrau3;
  }

  /// Executa o cálculo completo e retorna um [ResultadoImc].
  ResultadoImc processar(Pessoa pessoa) {
    final valor = calcularValor(
      pesoKg: pessoa.pesoKg,
      alturaMetros: pessoa.alturaMetros,
    );
    final classificacao = classificar(valor);

    return ResultadoImc(
      pessoa: pessoa,
      valorImc: valor,
      classificacao: classificacao,
    );
  }
}