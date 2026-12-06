import 'sanitizador.dart';

class StatusService {
  static const List<String> estadosValidos = [
    'Pendente',
    'Aceita',
    'Concluida',
    'Cancelada',
  ];

  String atualizarStatus({
    required String statusAtual,
    required String novoStatus,
    required String perfilUsuario,
  }) {
    final statusLimpo = Sanitizador.limparEntrada(novoStatus);

    if (perfilUsuario != 'prestador' && statusLimpo != 'Cancelada') {
      throw StateError('Apenas o prestador pode aceitar ou concluir o pedido.');
    }
    if (!estadosValidos.contains(statusLimpo)) {
      throw ArgumentError('Estado de solicitacao invalido.');
    }
    if (statusAtual == 'Concluida' || statusAtual == 'Cancelada') {
      throw StateError('Solicitacao encerrada nao permite alteracao.');
    }
    return statusLimpo;
  }
}
