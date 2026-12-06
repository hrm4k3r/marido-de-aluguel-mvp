import 'package:test/test.dart';
import '../lib/services/status_service.dart';

void main() {
  final statusService = StatusService();

  group('Testes Unitarios - StatusService (RF03 / RNF01)', () {
    test('permite ao prestador aceitar e concluir solicitacao valida', () {
      final aceita = statusService.atualizarStatus(
        statusAtual: 'Pendente',
        novoStatus: 'Aceita',
        perfilUsuario: 'prestador',
      );
      expect(aceita, 'Aceita');

      final concluida = statusService.atualizarStatus(
        statusAtual: aceita,
        novoStatus: 'Concluida',
        perfilUsuario: 'prestador',
      );
      expect(concluida, 'Concluida');
    });

    test('bloqueia morador de aceitar ou concluir solicitacao', () {
      expect(
        () => statusService.atualizarStatus(
          statusAtual: 'Pendente',
          novoStatus: 'Aceita',
          perfilUsuario: 'morador',
        ),
        throwsStateError,
      );
    });

    test('impede alteracao em solicitacao ja concluida', () {
      expect(
        () => statusService.atualizarStatus(
          statusAtual: 'Concluida',
          novoStatus: 'Cancelada',
          perfilUsuario: 'prestador',
        ),
        throwsStateError,
      );
    });
  });
}
