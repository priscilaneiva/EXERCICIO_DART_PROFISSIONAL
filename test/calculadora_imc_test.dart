import 'package:calculadora_imc/src/enums/classificacao_imc.dart';
import 'package:calculadora_imc/src/models/pessoa.dart';
import 'package:calculadora_imc/src/services/calculadora_imc_service.dart';
import 'package:test/test.dart';

void main() {
  late CalculadoraImcService service;

  setUp(() {
    service = CalculadoraImcService();
  });

  group('CalculadoraImcService', () {
    test('Deve calcular IMC saudável corretamente', () {
      final pessoa = Pessoa(nome: 'Ana', pesoKg: 60.0, alturaMetros: 1.65);
      final resultado = service.processar(pessoa);

      expect(resultado.valorImc, closeTo(22.04, 0.01));
      expect(resultado.classificacao, ClassificacaoImc.saudavel);
    });

    test('Deve identificar magreza grave quando IMC < 16', () {
      expect(service.classificar(15.5), ClassificacaoImc.magrezaGrave);
    });

    test('Deve identificar obesidade grau III quando IMC >= 40', () {
      expect(service.classificar(41.2), ClassificacaoImc.obesidadeGrau3);
    });

    test('Deve lançar ArgumentError para peso inválido', () {
      expect(
        () => Pessoa(nome: 'João', pesoKg: -5, alturaMetros: 1.75),
        throwsArgumentError,
      );
    });
  });
}