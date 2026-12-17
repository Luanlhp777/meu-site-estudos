-- ============================================================
-- PROJETO: Meu Site de Estudos
-- ARQUIVO: 002_validar_seguranca.sql
-- BANCO DE DADOS: PostgreSQL / Supabase
--
-- OBJETIVO:
-- Auditar as configurações de segurança do banco.
--
-- PRÉ-REQUISITOS:
-- Estrutura e configurações de segurança concluídas.
-- Credencial da aplicação configurada.
-- Executar utilizando uma conexão administrativa.
--
-- OBSERVAÇÃO:
-- Este script realiza somente consultas.
-- Não altera registros, privilégios ou configurações.
-- ============================================================

BEGIN TRANSACTION READ ONLY;


-- ============================================================
-- 01. ATRIBUTOS DA ROLE DA APLICAÇÃO
-- ============================================================

SELECT
    rolname AS role,
    rolcanlogin AS pode_autenticar,
    rolsuper AS superusuario,
    rolcreatedb AS pode_criar_banco,
    rolcreaterole AS pode_criar_role,
    rolinherit AS heranca,
    rolreplication AS replicacao,
    rolbypassrls AS ignora_rls
FROM pg_roles
WHERE rolname = 'meu_site_app';


-- ============================================================
-- 02. PRIVILÉGIOS EFETIVOS SOBRE AS TABELAS
-- ============================================================

SELECT
    t.tablename AS tabela,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'SELECT'
    ) AS pode_consultar,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'INSERT'
    ) AS pode_inserir,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'UPDATE'
    ) AS pode_atualizar,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'DELETE'
    ) AS pode_excluir,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'TRUNCATE'
    ) AS pode_truncar,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'REFERENCES'
    ) AS pode_referenciar,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'TRIGGER'
    ) AS pode_criar_trigger,
    has_table_privilege(
        'meu_site_app',
        format('%I.%I', t.schemaname, t.tablename),
        'MAINTAIN'
    ) AS pode_manter
FROM pg_tables AS t
WHERE t.schemaname = 'public'
ORDER BY t.tablename;


-- ============================================================
-- 03. PRIVILÉGIOS DAS ROLES PADRÃO SOBRE TABELAS
-- ============================================================

SELECT
    r.rolname AS role,
    COUNT(*) FILTER (
        WHERE has_table_privilege(
            r.oid,
            format('%I.%I', t.schemaname, t.tablename),
            'SELECT, INSERT, UPDATE, DELETE, TRUNCATE,
             REFERENCES, TRIGGER, MAINTAIN'
        )
    ) AS tabelas_com_privilegios
FROM pg_roles AS r
CROSS JOIN pg_tables AS t
WHERE t.schemaname = 'public'
  AND r.rolname IN (
      'anon',
      'authenticated',
      'authenticator',
      'service_role',
      'postgres'
  )
GROUP BY r.rolname
ORDER BY r.rolname;


-- ============================================================
-- 04. PRIVILÉGIOS SOBRE SEQUÊNCIAS
-- ============================================================

SELECT
    r.rolname AS role,
    COUNT(*) FILTER (
        WHERE has_sequence_privilege(
            r.oid,
            format('%I.%I', s.schemaname, s.sequencename),
            'SELECT, UPDATE, USAGE'
        )
    ) AS sequencias_com_privilegios
FROM pg_roles AS r
CROSS JOIN pg_sequences AS s
WHERE s.schemaname = 'public'
  AND r.rolname IN (
      'anon',
      'authenticated',
      'authenticator',
      'service_role',
      'postgres',
      'meu_site_app'
  )
GROUP BY r.rolname
ORDER BY r.rolname;


-- ============================================================
-- 05. PRIVILÉGIOS SOBRE O SCHEMA PUBLIC
-- ============================================================

SELECT
    r.rolname AS role,
    has_schema_privilege(
        r.oid, 'public', 'USAGE'
    ) AS pode_utilizar,
    has_schema_privilege(
        r.oid, 'public', 'CREATE'
    ) AS pode_criar
FROM pg_roles AS r
WHERE r.rolname IN (
    'anon',
    'authenticated',
    'authenticator',
    'service_role',
    'postgres',
    'meu_site_app'
)
ORDER BY r.rolname;


-- ============================================================
-- 06. VALIDAÇÃO DO ROW LEVEL SECURITY
-- ============================================================

SELECT
    c.relname AS tabela,
    c.relrowsecurity AS rls_habilitado
FROM pg_class AS c
INNER JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE n.nspname = 'public'
  AND c.relkind IN ('r', 'p')
ORDER BY c.relname;


-- ============================================================
-- 07. POLÍTICAS DE SEGURANÇA
-- ============================================================

SELECT
    tablename AS tabela,
    policyname AS politica,
    permissive AS tipo,
    roles,
    cmd AS operacao,
    qual AS condicao_using,
    with_check AS condicao_with_check
FROM pg_policies
WHERE schemaname = 'public'
ORDER BY tablename, policyname;


-- ============================================================
-- 08. ASSOCIAÇÕES ENTRE ROLES
-- ============================================================

SELECT
    r.rolname AS role_concedida,
    m.rolname AS membro,
    g.rolname AS concedente,
    am.admin_option,
    am.inherit_option,
    am.set_option
FROM pg_auth_members AS am
INNER JOIN pg_roles AS r
    ON r.oid = am.roleid
INNER JOIN pg_roles AS m
    ON m.oid = am.member
INNER JOIN pg_roles AS g
    ON g.oid = am.grantor
WHERE r.rolname = 'meu_site_app'
ORDER BY m.rolname, g.rolname;


-- ============================================================
-- 09. VALIDAÇÃO DA REVOGAÇÃO TEMPORÁRIA
-- ============================================================

SELECT
    pg_has_role(
        'postgres', 'meu_site_app', 'MEMBER'
    ) AS membro,
    pg_has_role(
        'postgres', 'meu_site_app', 'USAGE'
    ) AS heranca,
    pg_has_role(
        'postgres', 'meu_site_app', 'SET'
    ) AS pode_assumir_role;


-- ============================================================
-- 10. PRIVILÉGIOS PADRÃO
-- ============================================================

SELECT
    pg_get_userbyid(d.defaclrole) AS proprietario,
    COALESCE(n.nspname, 'GLOBAL') AS schema,
    CASE d.defaclobjtype
        WHEN 'r' THEN 'TABLE'
        WHEN 'S' THEN 'SEQUENCE'
        WHEN 'f' THEN 'FUNCTION'
        WHEN 'T' THEN 'TYPE'
        WHEN 'n' THEN 'SCHEMA'
        ELSE d.defaclobjtype::text
    END AS tipo_objeto,
    CASE
        WHEN a.grantee = 0 THEN 'PUBLIC'
        ELSE pg_get_userbyid(a.grantee)
    END AS beneficiario,
    a.privilege_type AS privilegio,
    a.is_grantable AS pode_conceder
FROM pg_default_acl AS d
LEFT JOIN pg_namespace AS n
    ON n.oid = d.defaclnamespace
CROSS JOIN LATERAL aclexplode(d.defaclacl) AS a
WHERE n.nspname = 'public'
   OR d.defaclnamespace = 0
ORDER BY
    proprietario,
    schema,
    tipo_objeto,
    beneficiario,
    privilegio;


-- ============================================================
-- 11. PRIVILÉGIOS SOBRE A FUNÇÃO DE TRIGGER
-- ============================================================

SELECT
    r.rolname AS role,
    has_function_privilege(
        r.oid,
        'public.atualizar_atualizado_em()',
        'EXECUTE'
    ) AS pode_executar
FROM pg_roles AS r
WHERE r.rolname IN (
    'postgres',
    'anon',
    'authenticated',
    'service_role',
    'meu_site_app'
)
ORDER BY r.rolname;


-- ============================================================
-- 12. TRIGGERS EXISTENTES
-- ============================================================

SELECT
    c.relname AS tabela,
    t.tgname AS trigger,
    p.proname AS funcao,
    t.tgenabled AS estado
FROM pg_trigger AS t
INNER JOIN pg_class AS c
    ON c.oid = t.tgrelid
INNER JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
INNER JOIN pg_proc AS p
    ON p.oid = t.tgfoid
WHERE n.nspname = 'public'
  AND NOT t.tgisinternal
ORDER BY c.relname, t.tgname;


-- ============================================================
-- FINALIZAÇÃO DA AUDITORIA
-- ============================================================

COMMIT;