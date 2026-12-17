-- ============================================================
-- PROJETO: Meu Site de Estudos
-- ARQUIVO: 001_importar_dados.sql
-- DATA: 17/12/2026
--
-- OBJETIVO:
-- Reproduzir a importação dos registros originais do MySQL
-- para o PostgreSQL.
--
-- PRÉ-REQUISITOS:
-- Executar previamente o arquivo schema.sql.
-- As tabelas de destino devem estar vazias.
--
-- TOTAL ESPERADO: 29 registros.
--
-- OBSERVAÇÕES:
-- Os identificadores originais são preservados.
-- Os registros de teste de aulas e materiais não são importados.
-- Os conteúdos acadêmicos serão migrados posteriormente via ETL.
-- Este script não deve ser executado novamente no banco atual.
-- ============================================================

BEGIN;

-- ============================================================
-- 01. MÓDULOS
-- Total: 2 registros
-- ============================================================

INSERT INTO public.modulos (
    id_modulo,
    nome,
    descricao,
    ordem
)
VALUES
    (1, 'Módulo 1', 'Fundamentos de programação e desenvolvimento', 1),
    (2, 'Módulo 2', 'Desenvolvimento de sistemas e aplicações', 2);


-- ============================================================
-- 02. DISCIPLINAS
-- Total: 11 registros
-- Dependência: modulos
-- ============================================================

INSERT INTO public.disciplinas (
    id_disciplina,
    id_modulo,
    nome,
    descricao,
    slug
)
VALUES
    (
        1,
        1,
        'Programação Web I',
        'Fundamentos de desenvolvimento web',
        'programacao-web-1'
    ),
    (
        2,
        1,
        'Programação e Algoritmos',
        'Fundamentos de lógica e programação',
        'programacao-algoritmos'
    ),
    (
        3,
        1,
        'Banco de Dados I',
        'Fundamentos de bancos de dados relacionais',
        'banco-de-dados-1'
    ),
    (
        4,
        1,
        'Projetos de TIC',
        'Desenvolvimento de projetos em tecnologia',
        'projetos-tic'
    ),
    (
        5,
        2,
        'Programação Web II',
        'Desenvolvimento front-end com frameworks',
        'programacao-web-2'
    ),
    (
        6,
        2,
        'Banco de Dados II',
        'Modelos de bancos de dados não relacionais',
        'banco-de-dados-2'
    ),
    (
        7,
        2,
        'Desenvolvimento de Sistemas I',
        'Desenvolvimento de aplicações back-end',
        'desenvolvimento-sistemas-1'
    ),
    (
        8,
        2,
        'Programação de Aplicativos Mobile I',
        'Desenvolvimento de aplicações mobile',
        'mobile-1'
    ),
    (
        9,
        2,
        'Planejamento do TCC',
        'Planejamento do Trabalho de Conclusão de Curso',
        'planejamento-tcc'
    ),
    (
        10,
        2,
        'Projetos de Desenvolvimento de Sistemas',
        'Planejamento e design de soluções de software',
        'projetos-desenvolvimento-sistemas'
    ),
    (
        11,
        2,
        'Análise e Projeto de Sistemas',
        'Análise e modelagem de sistemas de software',
        'analise-projeto-sistemas'
    );


-- ============================================================
-- 03. PROJETOS
-- Total: 2 registros
-- Datas e horários preservados em UTC
-- ============================================================

INSERT INTO public.projetos (
    id_projeto,
    nome,
    slug,
    descricao_curta,
    descricao_completa,
    url_repositorio,
    url_site,
    destaque,
    status,
    criado_em,
    atualizado_em
)
VALUES
    (
        1,
        'Coguis Informática',
        'coguis-informatica',
        'Projeto web desenvolvido para apresentar os serviços e a presença digital da Coguis Informática.',
        'Projeto desenvolvido para a Coguis Informática com foco na apresentação profissional dos serviços, presença digital e evolução contínua da plataforma.',
        NULL,
        NULL,
        TRUE,
        'Em desenvolvimento',
        TIMESTAMPTZ '2026-09-26 02:25:18+00',
        TIMESTAMPTZ '2026-09-26 02:25:18+00'
    ),
    (
        2,
        'LR Engenharia',
        'lr-engenharia',
        'Site institucional desenvolvido para a LR Engenharia.',
        'Projeto web desenvolvido para apresentar os serviços, obras, clientes e informações institucionais da LR Engenharia.',
        NULL,
        NULL,
        TRUE,
        'Em desenvolvimento',
        TIMESTAMPTZ '2026-09-28 13:27:39+00',
        TIMESTAMPTZ '2026-09-28 13:50:05+00'
    );


-- ============================================================
-- 04. TECNOLOGIAS
-- Total: 9 registros
-- ============================================================

INSERT INTO public.tecnologias (
    id_tecnologia,
    nome
)
VALUES
    (1, 'HTML5'),
    (2, 'CSS3'),
    (3, 'JavaScript'),
    (4, 'Node.js'),
    (5, 'React'),
    (6, 'MySQL'),
    (7, 'MongoDB'),
    (8, 'Git'),
    (9, 'GitHub');


-- ============================================================
-- 05. RELACIONAMENTOS ENTRE PROJETOS E TECNOLOGIAS
-- Total: 5 registros
-- Dependências: projetos e tecnologias
-- ============================================================

INSERT INTO public.projeto_tecnologia (
    id_projeto,
    id_tecnologia
)
VALUES
    (1, 1),
    (1, 2),
    (1, 3),
    (1, 8),
    (1, 9);


-- ============================================================
-- 06. TABELAS SEM IMPORTAÇÃO
--
-- aulas:
-- Reservada para a migração dos conteúdos acadêmicos via ETL.
--
-- materiais:
-- Reservada para a migração dos materiais via ETL.
--
-- usuarios:
-- Não possuía registros no banco de origem.
-- ============================================================


-- Confirma a transação
COMMIT;

-- ============================================================
-- FIM DO SCRIPT
--
-- TOTAL DE REGISTROS PREVISTOS:
--
-- modulos:              2
-- disciplinas:         11
-- projetos:             2
-- tecnologias:          9
-- projeto_tecnologia:   5
-- -----------------------
-- TOTAL:               29
--
-- PRÓXIMO SCRIPT:
-- 002_ajustar_sequencias.sql
-- ============================================================