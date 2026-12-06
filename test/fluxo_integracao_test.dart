import 'package:test/test.dart';
import '../lib/models/prestador.dart';
import '../lib/services/solicitacao_service.dart';
import '../lib/services/status_service.dart';
import '../lib/services/sanitizador.dart';

void main() {
  test('Integracao: busca prestador -> valida pedido -> sanitiza -> conclui atendimento', () {
    final solicitacaoService = SolicitacaoService();
    final statusService = StatusService();

    final prestadores = [
      Prestador(
        id: 'p-01',
        nome: 'Carlos Mendes',
        especialidade: 'Eletrica',
        bairro: 'Centro',
        notaMedia: 4.9,
        totalAvaliacoes: 18,
        disponivel: true,
      ),
    ];

    final disponiveis = solicitacaoService.filtrarPrestadores(
      prestadores,
      especialidade: 'Eletrica',
      apenasDisponiveis: true,
    );
    expect(disponiveis, isNotEmpty);

    final descricaoLimpa = Sanitizador.limparEntrada(
      '  <script>alert(1)</script> Troca de disjuntor do chuveiro no quadro geral  ',
    );
    expect(descricaoLimpa, 'alert(1) Troca de disjuntor do chuveiro no quadro geral');

    final validacao = solicitacaoService.validarSolicitacao(
      categoria: disponiveis.first.especialidade,
      descricao: descricaoLimpa,
      urgencia: 'Imediata',
      bairro: disponiveis.first.bairro,
      prestadorDisponivel: disponiveis.first.disponivel,
    );
    expect(validacao, 'OK');

    final statusFinal = statusService.atualizarStatus(
      statusAtual: 'Pendente',
      novoStatus: 'Aceita',
      perfilUsuario: 'prestador',
    );
    expect(statusFinal, 'Aceita');
  });
}
