-- ============================================================
-- PROJETO: Meu Site de Estudos
-- ARQUIVO: 003_validar_migracao.sql
-- DATA: 17/12/2026
--
-- OBJETIVO:
-- Validar os registros, relacionamentos e sequências
-- após a migração inicial do MySQL para PostgreSQL.
--
-- PRÉ-REQUISITOS:
-- 1. Executar schema.sql.
-- 2. Executar 001_importar_dados.sql.
-- 3. Executar 002_ajustar_sequencias.sql.
--
-- OBSERVAÇÕES:
-- Este script realiza somente consultas.
-- Não altera registros nem consome identificadores.
-- Os valores esperados correspondem à migração inicial.
-- ============================================================

BEGIN TRANSACTION READ ONLY;

-- ============================================================
-- 01. VALIDAÇÃO QUANTITATIVA
-- Resultado esperado: 8 tabelas aprovadas
-- ============================================================

WITH contagem AS (
    SELECT 'modulos' AS tabela,
           COUNT(*) AS total,
           2 AS esperado
    FROM public.modulos

    UNION ALL

    SELECT 'disciplinas', COUNT(*), 11
    FROM public.disciplinas

    UNION ALL

    SELECT 'aulas', COUNT(*), 0
    FROM public.aulas

    UNION ALL

    SELECT 'materiais', COUNT(*), 0
    FROM public.materiais

    UNION ALL

    SELECT 'projetos', COUNT(*), 2
    FROM public.projetos

    UNION ALL

    SELECT 'tecnologias', COUNT(*), 9
    FROM public.tecnologias

    UNION ALL

    SELECT 'projeto_tecnologia', COUNT(*), 5
    FROM public.projeto_tecnologia

    UNION ALL

    SELECT 'usuarios', COUNT(*), 0
    FROM public.usuarios
)

SELECT
    tabela,
    total,
    esperado,
    CASE
        WHEN total = esperado THEN 'APROVADO'
        ELSE 'REPROVADO'
    END AS resultado
FROM contagem
ORDER BY tabela;


-- ============================================================
-- 02. VALIDAÇÃO DOS MÓDULOS
-- Resultado esperado: 2 registros
-- ============================================================

SELECT
    id_modulo,
    nome,
    descricao,
    ordem
FROM public.modulos
ORDER BY id_modulo;


-- ============================================================
-- 03. VALIDAÇÃO DAS DISCIPLINAS
-- Resultado esperado: 11 registros
-- ============================================================

SELECT
    d.id_disciplina,
    d.id_modulo,
    m.nome AS modulo,
    d.nome AS disciplina,
    d.descricao,
    d.slug
FROM public.disciplinas AS d
INNER JOIN public.modulos AS m
    ON m.id_modulo = d.id_modulo
ORDER BY d.id_disciplina;


-- ============================================================
-- 04. VALIDAÇÃO INTEGRAL DOS PROJETOS
-- Resultado esperado: dados_preservados = true
-- ============================================================

SELECT
    id_projeto,
    nome,
    CASE
        WHEN id_projeto = 1 THEN (
            nome = 'Coguis Informática'
            AND slug = 'coguis-informatica'
            AND descricao_curta = 'Projeto web desenvolvido para apresentar os serviços e a presença digital da Coguis Informática.'
            AND descricao_completa = 'Projeto desenvolvido para a Coguis Informática com foco na apresentação profissional dos serviços, presença digital e evolução contínua da plataforma.'
            AND url_repositorio IS NULL
            AND url_site IS NULL
            AND destaque IS TRUE
            AND status = 'Em desenvolvimento'
            AND criado_em = TIMESTAMPTZ '2026-09-26 02:25:18+00'
            AND atualizado_em = TIMESTAMPTZ '2026-09-26 02:25:18+00'
        )

        WHEN id_projeto = 2 THEN (
            nome = 'LR Engenharia'
            AND slug = 'lr-engenharia'
            AND descricao_curta = 'Site institucional desenvolvido para a LR Engenharia.'
            AND descricao_completa = 'Projeto web desenvolvido para apresentar os serviços, obras, clientes e informações institucionais da LR Engenharia.'
            AND url_repositorio IS NULL
            AND url_site IS NULL
            AND destaque IS TRUE
            AND status = 'Em desenvolvimento'
            AND criado_em = TIMESTAMPTZ '2026-09-28 13:27:39+00'
            AND atualizado_em = TIMESTAMPTZ '2026-09-28 13:50:05+00'
        )

        ELSE FALSE

    END IS TRUE AS dados_preservados

FROM public.projetos
ORDER BY id_projeto;


-- ============================================================
-- 05. VALIDAÇÃO DAS TECNOLOGIAS
-- Resultado esperado: 9 registros
-- ============================================================

SELECT
    id_tecnologia,
    nome
FROM public.tecnologias
ORDER BY id_tecnologia;


-- ============================================================
-- 06. VALIDAÇÃO DOS RELACIONAMENTOS
-- Resultado esperado: 5 registros
-- ============================================================

SELECT
    pt.id_projeto,
    p.nome AS projeto,
    pt.id_tecnologia,
    t.nome AS tecnologia
FROM public.projeto_tecnologia AS pt
INNER JOIN public.projetos AS p
    ON p.id_projeto = pt.id_projeto
INNER JOIN public.tecnologias AS t
    ON t.id_tecnologia = pt.id_tecnologia
ORDER BY pt.id_projeto, pt.id_tecnologia;


-- ============================================================
-- 07. VALIDAÇÃO DAS SEQUÊNCIAS
-- Resultado esperado: 7 sequências aprovadas
-- ============================================================

WITH sequencias AS (

    SELECT
        'aulas' AS tabela,
        last_value,
        is_called,
        2 AS esperado
    FROM public.aulas_id_aula_seq

    UNION ALL

    SELECT 'disciplinas', last_value, is_called, 13
    FROM public.disciplinas_id_disciplina_seq

    UNION ALL

    SELECT 'materiais', last_value, is_called, 2
    FROM public.materiais_id_material_seq

    UNION ALL

    SELECT 'modulos', last_value, is_called, 3
    FROM public.modulos_id_modulo_seq

    UNION ALL

    SELECT 'projetos', last_value, is_called, 5
    FROM public.projetos_id_projeto_seq

    UNION ALL

    SELECT 'tecnologias', last_value, is_called, 10
    FROM public.tecnologias_id_tecnologia_seq

    UNION ALL

    SELECT 'usuarios', last_value, is_called, 1
    FROM public.usuarios_id_usuario_seq
)

SELECT
    tabela,
    last_value,
    is_called,
    esperado,
    CASE
        WHEN last_value = esperado
            AND is_called IS FALSE
        THEN 'APROVADO'
        ELSE 'REPROVADO'
    END AS resultado
FROM sequencias
ORDER BY tabela;


-- ============================================================
-- 08. VALIDAÇÃO DO ROW LEVEL SECURITY
-- Resultado esperado: 8 tabelas com RLS habilitado
-- ============================================================

SELECT
    tablename AS tabela,
    rowsecurity AS rls_habilitado,
    CASE
        WHEN rowsecurity IS TRUE THEN 'APROVADO'
        ELSE 'REPROVADO'
    END AS resultado
FROM pg_tables
WHERE schemaname = 'public'
    AND tablename IN (
        'modulos',
        'disciplinas',
        'aulas',
        'materiais',
        'projetos',
        'tecnologias',
        'projeto_tecnologia',
        'usuarios'
    )
ORDER BY tablename;


-- ============================================================
-- 09. TOTAL GERAL DE REGISTROS
-- Resultado esperado: 29 registros
-- ============================================================

WITH totais AS (

    SELECT COUNT(*) AS total FROM public.modulos
    UNION ALL
    SELECT COUNT(*) FROM public.disciplinas
    UNION ALL
    SELECT COUNT(*) FROM public.aulas
    UNION ALL
    SELECT COUNT(*) FROM public.materiais
    UNION ALL
    SELECT COUNT(*) FROM public.projetos
    UNION ALL
    SELECT COUNT(*) FROM public.tecnologias
    UNION ALL
    SELECT COUNT(*) FROM public.projeto_tecnologia
    UNION ALL
    SELECT COUNT(*) FROM public.usuarios
)

SELECT
    SUM(total) AS total_registros,
    29 AS total_esperado,
    CASE
        WHEN SUM(total) = 29 THEN 'APROVADO'
        ELSE 'REPROVADO'
    END AS resultado
FROM totais;


-- Encerra a transação de somente leitura
COMMIT;

-- ============================================================
-- FIM DO SCRIPT
--
-- RESULTADOS ESPERADOS:
-- 8 tabelas conferidas.
-- 29 registros importados.
-- 2 projetos integralmente preservados.
-- 5 relacionamentos preservados.
-- 7 sequências validadas.
-- 8 tabelas com RLS habilitado.
-- ============================================================