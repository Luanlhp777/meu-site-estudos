-- ============================================================
-- PROJETO: Meu Site de Estudos
-- ARQUIVO: 001_configurar_acesso.sql
-- BANCO DE DADOS: PostgreSQL / Supabase
--
-- OBJETIVO:
-- Configurar a segurança do banco de dados utilizando
-- o princípio do menor privilégio (PoLP).
--
-- PRÉ-REQUISITOS:
-- Executar após a criação da estrutura do banco.
-- Utilizar uma conexão administrativa como postgres.
--
-- ATENÇÃO:
-- Script destinado à configuração inicial de um ambiente.
-- Não executar novamente em ambientes já configurados.
-- A senha e a habilitação do LOGIN são realizadas
-- separadamente, por motivos de segurança.
-- ============================================================

BEGIN;


-- ============================================================
-- 01. CRIAÇÃO DA ROLE DA APLICAÇÃO
-- ============================================================

CREATE ROLE meu_site_app WITH
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;


-- ============================================================
-- 02. RESTRIÇÃO DE PRIVILÉGIOS SOBRE TABELAS
-- ============================================================

REVOKE ALL PRIVILEGES ON TABLE
    public.modulos,
    public.disciplinas,
    public.aulas,
    public.materiais,
    public.projetos,
    public.tecnologias,
    public.projeto_tecnologia,
    public.usuarios
FROM anon, authenticated, service_role;


-- ============================================================
-- 03. RESTRIÇÃO DE PRIVILÉGIOS SOBRE SEQUÊNCIAS
-- ============================================================

REVOKE ALL PRIVILEGES ON SEQUENCE
    public.modulos_id_modulo_seq,
    public.disciplinas_id_disciplina_seq,
    public.aulas_id_aula_seq,
    public.materiais_id_material_seq,
    public.projetos_id_projeto_seq,
    public.tecnologias_id_tecnologia_seq,
    public.usuarios_id_usuario_seq
FROM anon, authenticated, service_role;


-- ============================================================
-- 04. PRIVILÉGIOS DA APLICAÇÃO
-- ============================================================

-- Permite acesso aos objetos autorizados do schema.
GRANT USAGE ON SCHEMA public TO meu_site_app;

-- Permite somente leitura dos conteúdos acadêmicos.
GRANT SELECT ON TABLE
    public.modulos,
    public.disciplinas,
    public.aulas
TO meu_site_app;

-- Permite as operações do CRUD de projetos.
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLE public.projetos
TO meu_site_app;


-- ============================================================
-- 05. ROW LEVEL SECURITY (RLS)
-- ============================================================

ALTER TABLE public.modulos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.disciplinas ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.aulas ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.materiais ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projetos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tecnologias ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projeto_tecnologia ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.usuarios ENABLE ROW LEVEL SECURITY;


-- ============================================================
-- 06. POLÍTICAS DE ACESSO AOS CONTEÚDOS ACADÊMICOS
-- ============================================================

CREATE POLICY pol_modulos_select_app
ON public.modulos
FOR SELECT
TO meu_site_app
USING (true);

CREATE POLICY pol_disciplinas_select_app
ON public.disciplinas
FOR SELECT
TO meu_site_app
USING (true);

CREATE POLICY pol_aulas_select_app
ON public.aulas
FOR SELECT
TO meu_site_app
USING (true);


-- ============================================================
-- 07. POLÍTICAS DE ACESSO AOS PROJETOS
-- ============================================================

CREATE POLICY pol_projetos_select_app
ON public.projetos
FOR SELECT
TO meu_site_app
USING (true);

CREATE POLICY pol_projetos_insert_app
ON public.projetos
FOR INSERT
TO meu_site_app
WITH CHECK (true);

CREATE POLICY pol_projetos_update_app
ON public.projetos
FOR UPDATE
TO meu_site_app
USING (true)
WITH CHECK (true);

CREATE POLICY pol_projetos_delete_app
ON public.projetos
FOR DELETE
TO meu_site_app
USING (true);


-- ============================================================
-- 08. RESTRIÇÃO DOS PRIVILÉGIOS PADRÃO
-- ============================================================

-- Restringe concessões automáticas sobre futuros objetos
-- criados pelo postgres no schema public.
-- Preserva as configurações internas do supabase_admin.

ALTER DEFAULT PRIVILEGES
FOR ROLE postgres
IN SCHEMA public
REVOKE ALL PRIVILEGES ON TABLES
FROM anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES
FOR ROLE postgres
IN SCHEMA public
REVOKE ALL PRIVILEGES ON SEQUENCES
FROM anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES
FOR ROLE postgres
IN SCHEMA public
REVOKE ALL PRIVILEGES ON FUNCTIONS
FROM anon, authenticated, service_role;


-- ============================================================
-- 09. RESTRIÇÃO DA FUNÇÃO DE TRIGGER
-- ============================================================

REVOKE EXECUTE
ON FUNCTION public.atualizar_atualizado_em()
FROM PUBLIC;

REVOKE EXECUTE
ON FUNCTION public.atualizar_atualizado_em()
FROM anon, authenticated, service_role, meu_site_app;


-- ============================================================
-- 10. FINALIZAÇÃO DA CONFIGURAÇÃO
-- ============================================================

COMMIT;


-- ============================================================
-- 11. CONFIGURAÇÃO MANUAL DA CREDENCIAL
-- ============================================================
--
-- Após estabelecer uma conexão administrativa segura
-- pelo cliente psql, executar:
--
-- \password meu_site_app
--
-- Informar uma senha forte e exclusiva.
--
-- Após configurar a senha, habilitar a autenticação:
--
-- ALTER ROLE meu_site_app WITH LOGIN;
--
-- Nunca armazenar credenciais neste arquivo.
--
-- Validar a conexão utilizando sslmode=verify-full.
--
-- ============================================================
-- FIM DO SCRIPT
-- ============================================================