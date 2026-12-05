# Marido de Aluguel — MVP

Plataforma local para conectar moradores a prestadores de serviços de manutenção residencial disponíveis e avaliados na comunidade, estruturando solicitações de atendimento e reduzindo a baixa conversão de orçamentos informais.

## Arquitetura e Tecnologias
- **Arquitetura:** Monolítica em 3 camadas (Apresentação, Aplicação/Regras de Negócio, Persistência)
- **Aplicação:** Flutter (modelagem acadêmica) / Web responsiva
- **Banco de Dados:** PostgreSQL (Supabase)
- **Qualidade e CI:** Controle de versão com Conventional Commits, Pull Requests e GitHub Actions

## Estrutura do Projeto
- `/lib` — Telas principais (Busca de Prestadores, Solicitação Estruturada, Status e Disponibilidade), modelos e regras de validação
- `/database` — Modelagem relacional (`usuarios`, `solicitacoes`, `avaliacoes`) e políticas de acesso
- `/test` — Testes unitários e de integração dos fluxos principais (`RF01` a `RF04` e `RNF01` a `RNF04`)

## Como Executar e Testar
1. Importe `database/schema.sql` no projeto PostgreSQL/Supabase.
2. Execute `dart pub get` (ou `flutter pub get`) na raiz do projeto.
3. Rode `dart test` (ou `flutter test`) para validar os casos unitários em `/test`.
