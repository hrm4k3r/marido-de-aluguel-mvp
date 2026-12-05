-- Estrutura relacional do MVP Marido de Aluguel (PostgreSQL / Supabase)

CREATE TABLE usuarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  senha_hash TEXT NOT NULL,
  perfil VARCHAR(20) NOT NULL CHECK (perfil IN ('morador', 'prestador')),
  especialidade VARCHAR(80),
  bairro VARCHAR(80) NOT NULL,
  disponivel BOOLEAN NOT NULL DEFAULT TRUE,
  criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE solicitacoes (
  id SERIAL PRIMARY KEY,
  morador_id UUID NOT NULL REFERENCES usuarios(id),
  prestador_id UUID NOT NULL REFERENCES usuarios(id),
  categoria VARCHAR(80) NOT NULL,
  descricao VARCHAR(400) NOT NULL,
  urgencia VARCHAR(20) NOT NULL CHECK (urgencia IN ('Imediata', 'Esta semana', 'Flexivel')),
  bairro_atendimento VARCHAR(80) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'Pendente' CHECK (status IN ('Pendente', 'Aceita', 'Concluida', 'Cancelada')),
  criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE avaliacoes (
  id SERIAL PRIMARY KEY,
  solicitacao_id INT UNIQUE NOT NULL REFERENCES solicitacoes(id),
  nota INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
  comentario VARCHAR(300),
  criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
