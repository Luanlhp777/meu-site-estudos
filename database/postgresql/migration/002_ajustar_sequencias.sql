-- ============================================================
-- PROJETO: Meu Site de Estudos
-- ARQUIVO: 002_ajustar_sequencias.sql
-- DATA: 17/12/2026
--
-- OBJETIVO:
-- Ajustar as sequências das colunas IDENTITY do PostgreSQL,
-- preservando os próximos valores AUTO_INCREMENT do MySQL.
--
-- PRÉ-REQUISITOS:
-- 1. Executar schema.sql.
-- 2. Executar 001_importar_dados.sql.
--
-- OBSERVAÇÕES:
-- Este script não altera os identificadores existentes.
-- Deve ser executado somente durante a migração inicial,
-- antes de novos registros serem cadastrados.
-- ============================================================

BEGIN;

-- ============================================================
-- 01. AULAS
-- Próximo ID original: 2
-- ============================================================

ALTER TABLE public.aulas
    ALTER COLUMN id_aula RESTART WITH 2;


-- ============================================================
-- 02. DISCIPLINAS
-- Maior ID importado: 11
-- Próximo ID original: 13
-- ============================================================

ALTER TABLE public.disciplinas
    ALTER COLUMN id_disciplina RESTART WITH 13;


-- ============================================================
-- 03. MATERIAIS
-- Próximo ID original: 2
-- ============================================================

ALTER TABLE public.materiais
    ALTER COLUMN id_material RESTART WITH 2;


-- ============================================================
-- 04. MÓDULOS
-- Maior ID importado: 2
-- Próximo ID original: 3
-- ============================================================

ALTER TABLE public.modulos
    ALTER COLUMN id_modulo RESTART WITH 3;


-- ============================================================
-- 05. PROJETOS
-- Maior ID importado: 2
-- Próximo ID original: 5
-- ============================================================

ALTER TABLE public.projetos
    ALTER COLUMN id_projeto RESTART WITH 5;


-- ============================================================
-- 06. TECNOLOGIAS
-- Maior ID importado: 9
-- Próximo ID original: 10
-- ============================================================

ALTER TABLE public.tecnologias
    ALTER COLUMN id_tecnologia RESTART WITH 10;


-- ============================================================
-- 07. USUÁRIOS
-- Tabela sem registros na origem.
-- Próximo ID original: 1
-- ============================================================

ALTER TABLE public.usuarios
    ALTER COLUMN id_usuario RESTART WITH 1;


-- Confirma a transação
COMMIT;

-- ============================================================
-- FIM DO SCRIPT
--
-- TOTAL DE SEQUÊNCIAS AJUSTADAS: 7
--
-- A tabela projeto_tecnologia não possui sequência,
-- pois utiliza uma chave primária composta.
--
-- PRÓXIMO SCRIPT:
-- 003_validar_migracao.sql
-- ============================================================