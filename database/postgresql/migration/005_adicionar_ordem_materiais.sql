-- ============================================================
-- PROJETO: Meu Site de Estudos
-- OBJETIVO: Preservar a ordem de exibição dos materiais.
-- ============================================================

BEGIN;

-- Adiciona a posição de exibição do material.
ALTER TABLE public.materiais
ADD COLUMN ordem SMALLINT NOT NULL DEFAULT 1;

-- Impede posições iguais a zero ou negativas.
ALTER TABLE public.materiais
ADD CONSTRAINT chk_materiais_ordem
CHECK (ordem > 0);

COMMIT;