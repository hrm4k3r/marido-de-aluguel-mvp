import '../models/prestador.dart';

class SolicitacaoService {
  List<Prestador> filtrarPrestadores(
    List<Prestador> lista, {
    String? especialidade,
    bool apenasDisponiveis = true,
  }) {
    return lista.where((p) {
      final matchEsp = especialidade == null ||
          especialidade.isEmpty ||
          p.especialidade.toLowerCase().contains(especialidade.toLowerCase());
      final matchDisp = !apenasDisponiveis || p.disponivel;
      return matchEsp && matchDisp;
    }).toList();
  }

  String validarSolicitacao({
    required String categoria,
    required String descricao,
    required String urgencia,
    required String bairro,
    required bool prestadorDisponivel,
  }) {
    if (!prestadorDisponivel) {
      return 'Prestador indisponivel no momento.';
    }
    if (categoria.trim().isEmpty || bairro.trim().isEmpty) {
      return 'Categoria e bairro de atendimento sao obrigatorios.';
    }
    if (descricao.trim().length < 10 || descricao.trim().length > 400) {
      return 'A descricao deve ter entre 10 e 400 caracteres.';
    }
    if (!['Imediata', 'Esta semana', 'Flexivel'].contains(urgencia)) {
      return 'Nivel de urgencia invalido.';
    }
    return 'OK';
  }
}
