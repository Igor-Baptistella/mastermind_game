import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();

  // Gerar senha secreta (4 números entre 1 e 6)
  List<int> senha = List.generate(4, (_) => random.nextInt(6) + 1);

  int tentativas = 0;
  const maxTentativas = 10;

  print("=== JOGO MASTERMIND ===");
  print("Adivinhe a senha de 4 números (entre 1 e 6).");
  print("Você tem $maxTentativas tentativas.\n");

  while (tentativas < maxTentativas) {
    print("Tentativa ${tentativas + 1}:");
    stdout.write("Digite 4 números (ex: 1234): ");
    String? entrada = stdin.readLineSync();

    // Validação da entrada
    if (entrada == null || entrada.length != 4) {
      print("Entrada inválida! Digite exatamente 4 números.\n");
      continue;
    }

    List<int> palpite = [];
    bool valido = true;

    for (int i = 0; i < 4; i++) {
      int? numero = int.tryParse(entrada[i]);

      if (numero == null || numero < 1 || numero > 6) {
        valido = false;
        break;
      }

      palpite.add(numero);
    }

    if (!valido) {
      print("Apenas números entre 1 e 6 são permitidos.\n");
      continue;
    }

    tentativas++;

    // Cálculo dos pinos
    int pinosPretos = 0;
    int pinosBrancos = 0;

    List<bool> usadosSenha = List.filled(4, false);
    List<bool> usadosPalpite = List.filled(4, false);

    // Primeiro: verificar pinos pretos
    for (int i = 0; i < 4; i++) {
      if (palpite[i] == senha[i]) {
        pinosPretos++;
        usadosSenha[i] = true;
        usadosPalpite[i] = true;
      }
    }

    // Depois: verificar pinos brancos
    for (int i = 0; i < 4; i++) {
      if (usadosPalpite[i]) continue;

      for (int j = 0; j < 4; j++) {
        if (usadosSenha[j]) continue;

        if (palpite[i] == senha[j]) {
          pinosBrancos++;
          usadosSenha[j] = true;
          break;
        }
      }
    }

    // Exibir feedback
    print("Pinos Pretos: $pinosPretos");
    print("Pinos Brancos: $pinosBrancos\n");

    // Verificar vitória
    if (pinosPretos == 4) {
      print("Parabéns! Você acertou a senha!");
      return;
    }
  }

  // Derrota
  print("Você perdeu! A senha era: ${senha.join()}");
}