import 'package:test/test.dart';
import '../lib/models/prestador.dart';
import '../lib/services/solicitacao_service.dart';

void main() {
  final service = SolicitacaoService();

  test('filtra apenas prestadores disponiveis na especialidade escolhida', () {
    final prestadores = [
      Prestador(
        id: '1',
        nome: 'Carlos Mendes',
        especialidade: 'Eletrica',
        bairro: 'Centro',
        notaMedia: 4.9,
        totalAvaliacoes: 18,
        disponivel: true,
      ),
      Prestador(
        id: '2',
        nome: 'Ana Paula Silva',
        especialidade: 'Hidraulica',
        bairro: 'Jardim America',
        notaMedia: 4.8,
        totalAvaliacoes: 12,
        disponivel: false,
      ),
    ];

    final resultado = service.filtrarPrestadores(
      prestadores,
      especialidade: 'Eletrica',
      apenasDisponiveis: true,
    );

    expect(resultado.length, 1);
    expect(resultado.first.nome, 'Carlos Mendes');
  });

  test('valida campos obrigatorios e bloqueia prestador indisponivel', () {
    final erroIndisp = service.validarSolicitacao(
      categoria: 'Eletrica',
      descricao: 'Troca de disjuntor do chuveiro que esta desarmando',
      urgencia: 'Imediata',
      bairro: 'Centro',
      prestadorDisponivel: false,
    );
    expect(erroIndisp, 'Prestador indisponivel no momento.');

    final ok = service.validarSolicitacao(
      categoria: 'Eletrica',
      descricao: 'Troca de disjuntor do chuveiro que esta desarmando',
      urgencia: 'Imediata',
      bairro: 'Centro',
      prestadorDisponivel: true,
    );
    expect(ok, 'OK');
  });
}
