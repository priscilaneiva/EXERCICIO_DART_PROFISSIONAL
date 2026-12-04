import 'dart:convert';
import 'dart:io';

import 'package:calculadora_imc/src/models/pessoa.dart';
import 'package:calculadora_imc/src/services/calculadora_imc_service.dart';

void main() {
  final service = CalculadoraImcService();

  stdout.writeln('=========================================');
  stdout.writeln('       CALCULADORA PROFISSIONAL IMC      ');
  stdout.writeln('=========================================');

  try {
    final nome = _lerTexto('Informe o nome: ');
    final peso = _lerNumero('Informe o peso em kg (ex: 68.5): ');
    final altura = _lerNumero('Informe a altura em metros (ex: 1.65): ');

    final pessoa = Pessoa(
      nome: nome,
      pesoKg: peso,
      alturaMetros: altura,
    );

    final resultado = service.processar(pessoa);

    stdout.writeln('\n--- Resultado ---');
    stdout.writeln(resultado);
    stdout.writeln('-----------------\n');
  } on ArgumentError catch (e) {
    stderr.writeln('\n[Erro de Validação]: ${e.message}');
    exitCode = 64;
  } on FormatException catch (e) {
    stderr.writeln('\n[Erro de Formato]: ${e.message}');
    exitCode = 65;
  } catch (e) {
    stderr.writeln('\n[Erro Inesperado]: $e');
    exitCode = 1;
  }
}

String _lerTexto(String prompt) {
  stdout.write(prompt);
  final entrada = stdin.readLineSync(encoding: utf8)?.trim() ?? '';
  if (entrada.isEmpty) {
    throw const FormatException('O campo de texto não pode ficar em branco.');
  }
  return entrada;
}

double _lerNumero(String prompt) {
  stdout.write(prompt);
  final entrada = stdin.readLineSync(encoding: utf8)?.trim().replaceAll(',', '.');
  if (entrada == null || entrada.isEmpty) {
    throw const FormatException('Nenhum valor numérico foi informado.');
  }

  final valor = double.tryParse(entrada);
  if (valor == null) {
    throw FormatException('Valor inválido informado: "$entrada".');
  }
  return valor;
}