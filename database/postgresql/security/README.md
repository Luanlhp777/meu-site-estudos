# Segurança do Banco de Dados

## 1. Objetivo

Documentar as configurações de segurança do banco de dados PostgreSQL hospedado no Supabase para o projeto **Meu Site de Estudos**.

A arquitetura utiliza um back-end próprio em Node.js, com acesso restrito ao banco de dados, seguindo o princípio do menor privilégio (PoLP — Principle of Least Privilege).

## 2. Estrutura dos arquivos

| Arquivo | Responsabilidade |
|---|---|
| `001_configurar_acesso.sql` | Configuração inicial de roles, privilégios e políticas de segurança. |
| `002_validar_seguranca.sql` | Consultas de auditoria das configurações de segurança. |
| `003_liberar_leitura_materiais.sql` | Liberação da leitura dos materiais acadêmicos pela aplicação. |
| `README.md` | Documentação técnica e resultados dos testes. |

## 3. Role da aplicação

Foi criada a role `meu_site_app`, destinada exclusivamente à conexão do back-end com o banco de dados.

| Atributo | Configuração |
|---|---|
| LOGIN | Habilitado |
| SUPERUSER | Não |
| CREATEDB | Não |
| CREATEROLE | Não |
| INHERIT | Não |
| REPLICATION | Não |
| BYPASSRLS | Não |

A credencial foi configurada separadamente pelo cliente `psql`, utilizando o comando `\password`.

Nenhuma senha é armazenada nos scripts SQL ou no repositório.

## 4. Matriz de permissões

| Tabela | SELECT | INSERT | UPDATE | DELETE |
|---|:---:|:---:|:---:|:---:|
| modulos | Sim | Não | Não | Não |
| disciplinas | Sim | Não | Não | Não |
| aulas | Sim | Não | Não | Não |
| materiais | Sim | Não | Não | Não |
| projetos | Sim | Sim | Sim | Sim |
| tecnologias | Não | Não | Não | Não |
| projeto_tecnologia | Não | Não | Não | Não |
| usuarios | Não | Não | Não | Não |

A role da aplicação não possui privilégios de TRUNCATE, REFERENCES, TRIGGER ou CREATE no schema public, nem privilégios diretos sobre as sequências, conforme a configuração inicial e a alteração de leitura aplicada posteriormente.

As permissões deverão ser ampliadas explicitamente conforme a evolução dos requisitos do sistema.

## 5. Configurações de segurança

- RLS habilitado nas oito tabelas.
- Oito políticas de acesso configuradas.
- Data API do Supabase desativada.
- Privilégios sobre as tabelas e sequências existentes revogados das roles anon, authenticated e service_role.
- Privilégios padrão dessas roles restringidos para novos objetos criados por postgres no schema public.
- Configurações internas do supabase_admin preservadas.
- Autorização temporária de SET ROLE utilizada nos testes revogada.
- Privilégio EXECUTE sobre a função atualizar_atualizado_em() restringido.
- Funcionamento do trigger de projetos validado após a revogação.
- Leitura dos materiais acadêmicos autorizada exclusivamente para a role da aplicação por meio da nova concessão e política RLS.

### 5.1. Políticas RLS

| Tabela | Operações autorizadas para meu_site_app |
|---|---|
| modulos | SELECT |
| disciplinas | SELECT |
| aulas | SELECT |
| materiais | SELECT |
| projetos | SELECT, INSERT, UPDATE e DELETE |
| tecnologias | Nenhuma |
| projeto_tecnologia | Nenhuma |
| usuarios | Nenhuma |

### 5.2. Liberação de leitura dos materiais

O script `003_liberar_leitura_materiais.sql` concede exclusivamente o privilégio SELECT sobre a tabela materiais à role `meu_site_app`.

| Configuração | Valor |
|---|---|
| Política | pol_materiais_select_app |
| Role | meu_site_app |
| Tipo | PERMISSIVE |
| Operação | SELECT |
| USING | true |
| WITH CHECK | NULL |
| RLS | Habilitado |

A política permite consultar todos os materiais acadêmicos, sem conceder privilégios de escrita.

O script deve ser aplicado uma única vez, pois a criação da política não é idempotente.

## 6. Conexão segura

A conexão com o banco foi validada utilizando o cliente PostgreSQL 17.12.

| Parâmetro | Configuração |
|---|---|
| Provedor | Supabase |
| Região | South America — São Paulo |
| Método | Session pooler |
| Porta | 5432 |
| Banco | postgres |
| Role | meu_site_app |
| SSL Mode | verify-full |
| Protocolo negociado | TLSv1.3 |
| Criptografia negociada | TLS_AES_256_GCM_SHA384 |
| Validação do certificado | Confirmada |
| Validação do hostname | Confirmada |

O certificado CA foi armazenado localmente, fora do repositório.

A identidade da sessão foi confirmada por meio das funções current_user e session_user, ambas retornando meu_site_app.

A conexão do back-end Node.js também foi validada com TLS e verificação do certificado habilitada.

As validações de TLS referem-se à conexão entre o cliente e o pooler do Supabase.

## 7. Testes de segurança

### 7.1. Testes da configuração inicial

| ID | Caso de teste | Resultado |
|---|---|---|
| CT01 | Consultar tabelas autorizadas | Aprovado |
| CT02 | Inserir projeto | Aprovado |
| CT03 | Atualizar projeto | Aprovado |
| CT04 | Excluir projeto | Aprovado |
| CT05 | Bloquear consulta à tabela usuarios | Aprovado |
| CT06 | Bloquear atualização da tabela modulos | Aprovado |
| CT07 | Bloquear TRUNCATE da tabela projetos | Aprovado |
| CT08 | Bloquear criação de tabela no schema public | Aprovado |
| CT09 | Validar conexão autenticada via TLS | Aprovado |

**Resultado da configuração inicial: 9 de 9 testes aprovados.**

Os testes de bloqueio retornaram o código PostgreSQL 42501 — insufficient_privilege.

As operações de escrita realizadas durante os testes utilizaram transações com ROLLBACK, preservando os registros originais.

### 7.2. Validações complementares

- Revogação da autorização temporária de SET ROLE.
- Restrição dos privilégios padrão.
- Restrição do privilégio EXECUTE da função de trigger.
- Funcionamento do trigger após a revogação de EXECUTE.

Todas as validações complementares foram aprovadas.

### 7.3. Validação da segurança dos materiais

| Verificação | Resultado |
|---|---|
| SELECT para meu_site_app | Permitido |
| INSERT para meu_site_app | Bloqueado |
| UPDATE para meu_site_app | Bloqueado |
| DELETE para meu_site_app | Bloqueado |
| TRUNCATE para meu_site_app | Bloqueado |
| Acesso direto de anon | Bloqueado |
| Acesso direto de authenticated | Bloqueado |
| Acesso direto de service_role | Bloqueado |
| Acesso direto de authenticator | Bloqueado |
| RLS da tabela materiais | Habilitado |
| Política pol_materiais_select_app | Validada |
| Leitura dos materiais pelo back-end | 135/135 |

**Resultado: APROVADO.**

As permissões foram verificadas por meio da função has_table_privilege e a política RLS foi conferida no catálogo pg_policies.

A leitura efetiva foi comprovada pelo script `backend/scripts/validar-importacao.js`, utilizando a conexão da aplicação com o PostgreSQL.

A configuração preserva o princípio do menor privilégio e permite a futura disponibilização dos materiais pela API.

### 7.4. Observações dos testes

- A exclusão do CT04 foi confirmada pela expressão NOT EXISTS. A consulta de contagem utilizada naquele teste não possuía a cláusula FROM, portanto não constitui evidência independente da quantidade de registros.
- O teste de inserção avançou a sequência de projetos, comportamento esperado do PostgreSQL mesmo após ROLLBACK.
- As restrições de escrita sobre materiais foram verificadas por auditoria dos privilégios efetivos.
- As validações dos materiais foram realizadas separadamente dos nove testes da configuração inicial.
- Não foi realizada uma nova execução completa dos testes de segurança após a liberação da leitura dos materiais.

## 8. Limitações e próximas etapas

- [x] Configurar a role exclusiva da aplicação.
- [x] Configurar privilégios mínimos e RLS.
- [x] Executar os testes de segurança iniciais.
- [x] Validar a conexão autenticada via TLS.
- [x] Restringir privilégios padrão.
- [x] Documentar as configurações.
- [x] Validar a execução do script consolidado de auditoria inicial.
- [x] Adaptar o back-end de MySQL para PostgreSQL.
- [x] Configurar a permissão de leitura dos materiais.
- [x] Validar os privilégios efetivos sobre materiais.
- [x] Validar a política RLS dos materiais.
- [x] Validar a leitura dos materiais pelo back-end.
- [ ] Disponibilizar os materiais pela API.
- [ ] Validar a reprodução da configuração em ambiente isolado.
- [ ] Avaliar a obrigatoriedade de SSL no servidor.
- [ ] Implementar autenticação e autorização dos usuários finais.

A obrigatoriedade de SSL no servidor permanece desativada, embora a conexão entre o cliente e o pooler tenha sido validada com verificação do certificado.

A utilização de TLS entre o pooler e o servidor PostgreSQL não foi comprovada pelas validações realizadas.

Futuras funções deverão receber configuração explícita de privilégios, considerando a concessão padrão de EXECUTE à role PUBLIC.

A auditoria atual não contempla individualmente privilégios por coluna nem todos os privilégios implícitos do PostgreSQL.

As políticas de RLS atuais controlam o acesso da role da aplicação, não a identidade dos usuários finais. As rotas de escrita não deverão ser disponibilizadas publicamente antes da implementação dos controles de autenticação e autorização.

---

**Projeto:** Meu Site de Estudos

**Banco de dados:** PostgreSQL / Supabase

**Última atualização:** 18/12/2026