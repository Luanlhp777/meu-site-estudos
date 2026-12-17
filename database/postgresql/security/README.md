# Segurança do Banco de Dados

## 1. Objetivo

Documentar as configurações de segurança do banco de dados PostgreSQL hospedado no Supabase para o projeto **Meu Site de Estudos**.

A arquitetura utiliza um back-end próprio em Node.js, com acesso restrito ao banco de dados, seguindo o princípio do menor privilégio (PoLP — Principle of Least Privilege).

## 2. Estrutura dos arquivos

| Arquivo | Responsabilidade |
|---|---|
| `001_configurar_acesso.sql` | Configuração de roles, privilégios e políticas de segurança. |
| `002_validar_seguranca.sql` | Consultas de auditoria das configurações de segurança. |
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
| materiais | Não | Não | Não | Não |
| projetos | Sim | Sim | Sim | Sim |
| tecnologias | Não | Não | Não | Não |
| projeto_tecnologia | Não | Não | Não | Não |
| usuarios | Não | Não | Não | Não |

A role da aplicação não possui privilégios de TRUNCATE, REFERENCES, TRIGGER ou CREATE no schema public, nem privilégios diretos sobre as sequências.

As permissões deverão ser ampliadas explicitamente conforme a evolução dos requisitos do sistema.

## 5. Configurações de segurança

- RLS habilitado nas oito tabelas.
- Sete políticas de acesso configuradas.
- Data API do Supabase desativada.
- Privilégios sobre as tabelas e sequências existentes revogados das roles anon, authenticated e service_role.
- Privilégios padrão dessas roles restringidos para novos objetos criados por postgres no schema public.
- Configurações internas do supabase_admin preservadas.
- Autorização temporária de SET ROLE utilizada nos testes revogada.
- Privilégio EXECUTE sobre a função atualizar_atualizado_em() restringido.
- Funcionamento do trigger de projetos validado após a revogação.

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

## 7. Testes de segurança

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

**Resultado: 9 de 9 testes aprovados.**

Os testes de bloqueio retornaram o código PostgreSQL 42501 — insufficient_privilege.

As operações de escrita realizadas durante os testes utilizaram transações com ROLLBACK, preservando os registros originais.

### Validações complementares

- Revogação da autorização temporária de SET ROLE.
- Restrição dos privilégios padrão.
- Restrição do privilégio EXECUTE da função de trigger.
- Funcionamento do trigger após a revogação de EXECUTE.

Todas as validações complementares foram aprovadas.

### Observações dos testes

- A exclusão do CT04 foi confirmada pela expressão NOT EXISTS. A consulta de contagem utilizada naquele teste não possuía a cláusula FROM, portanto não constitui evidência independente da quantidade de registros.
- O teste de inserção avançou a sequência de projetos, comportamento esperado do PostgreSQL mesmo após ROLLBACK.

## 8. Limitações e próximas etapas

- [x] Configurar a role exclusiva da aplicação.
- [x] Configurar privilégios mínimos e RLS.
- [x] Executar os testes de segurança.
- [x] Validar a conexão autenticada via TLS.
- [x] Restringir privilégios padrão.
- [x] Documentar as configurações.
- [x] Validar a execução do script consolidado de auditoria.
- [ ] Validar a reprodução da configuração em ambiente isolado.
- [ ] Avaliar a obrigatoriedade de SSL no servidor.
- [ ] Adaptar o back-end de MySQL para PostgreSQL.
- [ ] Implementar autenticação e autorização dos usuários finais.

A obrigatoriedade de SSL no servidor permanece desativada, embora a conexão da aplicação tenha sido validada com verify-full.

Futuras funções deverão receber configuração explícita de privilégios, considerando a concessão padrão de EXECUTE à role PUBLIC.

A auditoria atual não contempla individualmente privilégios por coluna nem todos os privilégios implícitos do PostgreSQL.

As políticas de RLS atuais controlam o acesso da role da aplicação, não a identidade dos usuários finais. As rotas de escrita não deverão ser disponibilizadas publicamente antes da implementação dos controles de autenticação e autorização.

---

**Projeto:** Meu Site de Estudos

**Banco de dados:** PostgreSQL / Supabase

**Última atualização:** 17/12/2026