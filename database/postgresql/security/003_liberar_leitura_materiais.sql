-- =====================================================
-- Projeto: Meu Site de Estudos
-- Script: 003_liberar_leitura_materiais.sql
-- Objetivo: Autorizar a leitura dos materiais pela API.
-- =====================================================

BEGIN;

-- Preserva a segurança em nível de linha.
ALTER TABLE public.materiais
    ENABLE ROW LEVEL SECURITY;

-- Concede exclusivamente a permissão de leitura.
GRANT SELECT
ON TABLE public.materiais
TO meu_site_app;

-- Autoriza a leitura dos materiais pelo usuário da API.
CREATE POLICY pol_materiais_select_app
ON public.materiais
FOR SELECT
TO meu_site_app
USING (true);

COMMIT;