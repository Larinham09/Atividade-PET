-- banco.sql — complete cada ___ e rode no Beekeeper UMA PARTE POR VEZ
-- (selecione o trecho com o mouse e aperte Ctrl + Enter)

-- PARTE 1 · Criar o banco (conectado no banco postgres, só esta linha)
-- DICA: o nome que está no $banco do config.exemplo.php
CREATE DATABASE educacao;

-- PARTE 2 · Criar a tabela (troque antes para o banco educacao)
-- DICA: cada coluna tem o MESMO nome do name do campo no formulário
CREATE TABLE contatos (
    id         SERIAL PRIMARY KEY,             -- SERIAL numera sozinho: 1, 2, 3...
    nome       VARCHAR(100) NOT NULL,
    email        VARCHAR(150) NOT NULL,
    servico        VARCHAR(20) NOT NULL
               CHECK (servico IN ('basico', 'comportamento', 'filhotes')),   -- DICA: os 3 value do <select>   -- DICA: os 3 value do <select>,   -- DICA: os 3 value do <select>
    mensagem        TEXT NOT NULL,                  -- TEXT = texto longo, sem limite
    criado_em  TIMESTAMP NOT NULL DEFAULT NOW()   -- NOW() = data e hora de agora
);

-- PARTE 3 · Testar à mão
INSERT INTO contatos (nome, email, servico, mensagem)
VALUES ('Teste da Turma', 'teste@exemplo.com', 'basico', 'Primeiro registro feito no Beekeeper.');

SELECT * FROM contatos;
