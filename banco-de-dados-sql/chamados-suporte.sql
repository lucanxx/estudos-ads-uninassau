-- ============================================================================
-- Mini-projeto de Estudo SQL: Sistema de Chamados de Suporte Técnico (Help Desk)
-- Autor: Elucenildo Lucas (ADS - UNINASSAU)
-- Conceitos praticados: DDL (CREATE TABLE, chaves primárias e estrangeiras),
-- DML (INSERT, UPDATE) e DQL (SELECT, WHERE, JOIN, GROUP BY, ORDER BY).
-- ============================================================================

-- 1. Criação das tabelas
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(60) NOT NULL,
    email VARCHAR(120) UNIQUE
);

CREATE TABLE tecnicos (
    id_tecnico INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(60) NOT NULL
);

CREATE TABLE chamados (
    id_chamado INT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_tecnico INT NOT NULL,
    categoria VARCHAR(50) NOT NULL,      -- Ex.: Hardware, Redes, CFTV, Software
    prioridade VARCHAR(20) NOT NULL,     -- Baixa, Media, Alta
    status VARCHAR(20) NOT NULL,         -- Aberto, Em Andamento, Concluido
    descricao VARCHAR(255) NOT NULL,
    data_abertura DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_tecnico) REFERENCES tecnicos(id_tecnico)
);

-- 2. Inserção de dados de exemplo
INSERT INTO clientes (id_cliente, nome, cidade, email) VALUES
(1, 'Clinica Vida', 'Goiana', 'contato@clinicavida.com.br'),
(2, 'Mercado Central', 'Recife', 'ti@mercadocentral.com.br'),
(3, 'Escritorio Norte', 'Joao Pessoa', 'suporte@escritorionorte.com.br');

INSERT INTO tecnicos (id_tecnico, nome, especialidade) VALUES
(1, 'Lucas Costa', 'Hardware e Servidores'),
(2, 'Ana Souza', 'Redes e CFTV');

INSERT INTO chamados (id_chamado, id_cliente, id_tecnico, categoria, prioridade, status, descricao, data_abertura) VALUES
(101, 1, 1, 'Hardware', 'Alta', 'Concluido', 'Troca de SSD e reinstalacao do sistema operacional', '2026-11-10'),
(102, 2, 2, 'CFTV', 'Media', 'Em Andamento', 'Configuracao de gravador DVR Intelbras na rede local', '2026-11-12'),
(103, 3, 1, 'Servidores', 'Alta', 'Aberto', 'Verificacao de backup automatico e uso de disco no servidor', '2026-11-14'),
(104, 1, 2, 'Redes', 'Baixa', 'Concluido', 'Ajuste de ponto de acesso Wi-Fi na recepcao', '2026-11-15');

-- 3. Consultas úteis no dia a dia de suporte

-- 3.1 Listar todos os chamados em aberto ou em andamento com nome do cliente e técnico
SELECT
    ch.id_chamado,
    cl.nome AS cliente,
    cl.cidade,
    t.nome AS tecnico_responsavel,
    ch.categoria,
    ch.prioridade,
    ch.status
FROM chamados ch
INNER JOIN clientes cl ON ch.id_cliente = cl.id_cliente
INNER JOIN tecnicos t ON ch.id_tecnico = t.id_tecnico
WHERE ch.status <> 'Concluido'
ORDER BY ch.data_abertura ASC;

-- 3.2 Contar quantidade de chamados por categoria
SELECT
    categoria,
    COUNT(*) AS total_chamados
FROM chamados
GROUP BY categoria
ORDER BY total_chamados DESC;

-- 3.3 Atualizar o status de um chamado após resolução
UPDATE chamados
SET status = 'Concluido'
WHERE id_chamado = 103;
