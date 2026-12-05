class Prestador {
  final String id;
  final String nome;
  final String especialidade;
  final String bairro;
  final double notaMedia;
  final int totalAvaliacoes;
  bool disponivel;

  Prestador({
    required this.id,
    required this.nome,
    required this.especialidade,
    required this.bairro,
    required this.notaMedia,
    required this.totalAvaliacoes,
    required this.disponivel,
  });
}
