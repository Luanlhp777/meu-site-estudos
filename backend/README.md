# Backend — Meu Site de Estudos

API REST desenvolvida para centralizar o acesso aos dados
acadêmicos e aos projetos do Meu Site de Estudos.

O backend utiliza Node.js, Express e PostgreSQL, com o banco
de dados hospedado no Supabase.

## 1. Objetivo

Disponibilizar uma API organizada, segura e preparada para
a futura integração com o frontend da plataforma.

A aplicação foi estruturada com separação de responsabilidades
entre rotas, controllers, models e configuração do banco de dados.

## 2. Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Node.js | Ambiente de execução JavaScript |
| Express | Desenvolvimento da API REST |
| PostgreSQL | Banco de dados relacional |
| Supabase | Hospedagem do banco de dados |
| pg | Driver de conexão PostgreSQL |
| dotenv | Gerenciamento de variáveis de ambiente |
| Nodemon | Reinicialização automática em desenvolvimento |
| Thunder Client | Testes de integração HTTP |
| Node Assert | Validação dos testes automatizados |

## 3. Estrutura de diretórios

```text
backend/
├── scripts/
│   ├── testar-postgres.js
│   ├── testar-modulos.js
│   ├── testar-disciplinas.js
│   ├── testar-aulas.js
│   └── testar-projetos.js
├── src/
│   ├── config/
│   │   └── postgres.js
│   ├── controllers/
│   │   ├── aula.controller.js
│   │   ├── disciplina.controller.js
│   │   ├── modulo.controller.js
│   │   └── projeto.controller.js
│   ├── models/
│   │   ├── aula.model.js
│   │   ├── disciplina.model.js
│   │   ├── modulo.model.js
│   │   └── projeto.model.js
│   ├── routes/
│   │   ├── aula.routes.js
│   │   ├── disciplina.routes.js
│   │   ├── modulo.routes.js
│   │   └── projeto.routes.js
│   └── app.js
├── .env.example
├── .gitignore
├── package.json
├── package-lock.json
└── README.md
```

## 4. Arquitetura da aplicação

O fluxo de comunicação da API segue a seguinte estrutura:

```text
Cliente HTTP
     |
     v
Routes
     |
     v
Controllers
     |
     v
Models
     |
     v
Pool de conexões PostgreSQL
     |
     v
Supabase
```

### Responsabilidades

- **Routes:** definição dos endpoints da aplicação.
- **Controllers:** validação das requisições, regras de
  processamento e respostas HTTP.
- **Models:** execução das consultas e operações no banco.
- **Config:** gerenciamento do pool de conexões PostgreSQL.
- **Scripts:** testes automatizados e validação da conexão.

## 5. Configuração do ambiente

### 5.1 Pré-requisitos

- Node.js e npm instalados.
- Banco PostgreSQL configurado no Supabase.
- Estrutura e dados iniciais do banco importados.
- Role de aplicação configurada com as permissões necessárias.
- Certificado CA utilizado na validação da conexão TLS.

A documentação de configuração do banco está disponível em:

[Documentação PostgreSQL](../database/postgresql/README.md)

### 5.2 Instalação das dependências

A partir da raiz do repositório:

```bash
cd backend
npm ci
```

### 5.3 Variáveis de ambiente

Crie o arquivo `.env` utilizando o `.env.example` como modelo:

```bash
cp .env.example .env
```

Configure as seguintes variáveis:

| Variável | Descrição |
|---|---|
| PORT | Porta HTTP da aplicação |
| PG_HOST | Endereço do pooler PostgreSQL |
| PG_PORT | Porta da conexão PostgreSQL |
| PG_DATABASE | Nome do banco de dados |
| PG_USER | Usuário de conexão da aplicação |
| PG_PASSWORD | Senha do usuário |
| PG_SSL_CA | Caminho do certificado CA |

As credenciais reais não devem ser versionadas.

O certificado CA deve ser armazenado fora do repositório,
conforme a configuração adotada neste projeto.

### 5.4 Executar a aplicação

```bash
npm run dev
```

Endereço padrão:

```text
http://127.0.0.1:3000
```

A aplicação está restrita ao ambiente local enquanto as
rotas de escrita não possuem autenticação e autorização.

## 6. Endpoints da API

### 6.1 Disponibilidade e conexão

| Método | Endpoint | Descrição |
|---|---|---|
| GET | / | Verificar disponibilidade da API |
| GET | /teste-banco | Testar conexão PostgreSQL |

### 6.2 Módulos

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /api/modulos | Listar módulos |
| GET | /api/modulos/:id | Buscar módulo pelo ID |
| GET | /api/modulos/:id/disciplinas | Listar disciplinas do módulo |

### 6.3 Disciplinas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /api/disciplinas | Listar disciplinas |
| GET | /api/disciplinas/:id | Buscar disciplina pelo ID |
| GET | /api/disciplinas/:id/aulas | Listar aulas da disciplina |

### 6.4 Aulas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /api/aulas | Listar aulas |
| GET | /api/aulas/:id | Buscar aula pelo ID |

### 6.5 Projetos

| Método | Endpoint | Descrição |
|---|---|---|
| GET | /api/projetos | Listar projetos |
| GET | /api/projetos/:id | Buscar projeto pelo ID |
| POST | /api/projetos | Cadastrar projeto |
| PUT | /api/projetos/:id | Atualizar projeto |
| DELETE | /api/projetos/:id | Excluir projeto |

## 7. Exemplo de requisição

Cadastro de projeto:

```http
POST /api/projetos
Content-Type: application/json
```

```json
{
    "nome": "Meu Projeto",
    "slug": "meu-projeto",
    "descricao_curta": "Descrição resumida do projeto.",
    "descricao_completa": "Descrição completa do projeto.",
    "url_repositorio": null,
    "url_site": null,
    "destaque": false,
    "status": "Em desenvolvimento"
}
```

Os campos nome, slug e descricao_curta são obrigatórios.

O campo destaque deve receber um valor booleano:
true ou false.

O identificador do projeto é gerado automaticamente
pelo PostgreSQL.

## 8. Códigos de resposta HTTP

| Código | Descrição |
|---|---|
| 200 OK | Operação realizada com sucesso |
| 201 Created | Registro criado com sucesso |
| 400 Bad Request | Dados ou identificador inválido |
| 404 Not Found | Registro não encontrado |
| 409 Conflict | Conflito de unicidade do slug |
| 500 Internal Server Error | Falha interna da aplicação |

Os identificadores são validados considerando o intervalo
positivo do tipo INTEGER do PostgreSQL.

Uma consulta de relacionamento pode retornar um array vazio
quando o registro principal existe, mas não possui registros
vinculados.

## 9. Migração do MySQL para PostgreSQL

O backend utilizava originalmente MySQL com o driver mysql2.

Durante a migração, foram realizadas as seguintes alterações:

- Instalação do driver pg.
- Configuração do pool de conexões PostgreSQL.
- Configuração da conexão TLS com validação do certificado.
- Adaptação dos quatro models existentes.
- Revisão dos quatro controllers.
- Substituição dos parâmetros SQL por $1, $2, $3 etc.
- Utilização de resultado.rows nas consultas.
- Utilização de RETURNING para recuperar identificadores.
- Utilização de rowCount nas operações de escrita.
- Tratamento do código PostgreSQL 23505.
- Padronização dos valores booleanos.
- Adaptação da rota de teste de conexão.
- Remoção do driver mysql2.
- Remoção da configuração antiga do MySQL.
- Remoção das variáveis de ambiente antigas.

As rotas existentes foram preservadas.

Os scripts históricos do MySQL permanecem no repositório
para documentação da evolução do projeto.

## 10. Segurança

### 10.1 Conexão com o banco

A aplicação utiliza uma role específica:

```text
meu_site_app
```

A conexão é realizada através do pooler do Supabase,
utilizando TLS e validação do certificado CA.

Durante os testes de conexão, foram confirmados:

- Identidade da role de aplicação.
- Conexão TLS ativa entre o backend e o pooler.
- Certificado validado.
- Protocolo TLS 1.3.

A imposição de SSL no Supabase permanece como uma
pendência de revisão.

A validação realizada não comprova separadamente a
criptografia do trecho entre o pooler e o banco.

### 10.2 Controle de acesso

A role da aplicação possui permissões restritas:

| Tabela | Operações permitidas |
|---|---|
| modulos | SELECT |
| disciplinas | SELECT |
| aulas | SELECT |
| projetos | SELECT, INSERT, UPDATE, DELETE |
| materiais | Nenhuma |
| tecnologias | Nenhuma |
| projeto_tecnologia | Nenhuma |
| usuarios | Nenhuma |

O banco utiliza Row Level Security (RLS) nas tabelas.

As políticas atuais controlam o acesso da role da aplicação
e não substituem a autenticação e autorização dos usuários
da API.

### 10.3 Proteções implementadas

- Consultas SQL parametrizadas.
- Validação dos identificadores.
- Validação dos campos obrigatórios de projetos.
- Validação de valores booleanos.
- Tratamento de conflitos de unicidade.
- Respostas de erro sem exposição dos detalhes internos
  do banco ao cliente.
- Proteção de credenciais pelo .gitignore.
- Restrição do servidor ao endereço 127.0.0.1.
- Controle de permissões no banco de dados.

## 11. Testes automatizados

Execute os comandos dentro da pasta backend.

### 11.1 Conexão PostgreSQL

```bash
node scripts/testar-postgres.js
```

### 11.2 Model de módulos

```bash
node scripts/testar-modulos.js
```

### 11.3 Model de disciplinas

```bash
node scripts/testar-disciplinas.js
```

### 11.4 Model de aulas

```bash
node scripts/testar-aulas.js
```

### 11.5 Model de projetos

```bash
node scripts/testar-projetos.js
```

### Atenção aos testes

Os scripts foram desenvolvidos considerando o estado
do banco durante a migração.

Os testes de aulas consideram uma tabela vazia e deverão
ser atualizados após a importação dos conteúdos acadêmicos.

Os testes de projetos realizam operações reais de escrita,
utilizando registros temporários com slugs exclusivos.

O script possui uma rotina de limpeza, mas as operações
não estão envolvidas em uma única transação com ROLLBACK.

Uma interrupção abrupta pode deixar registros temporários
no banco.

Execute os testes de escrita exclusivamente em ambiente
de desenvolvimento, sem alterações simultâneas nos dados.

As sequências de identificadores podem avançar durante
os testes. Isso é um comportamento esperado do PostgreSQL.

## 12. Resultados dos testes

Validação realizada em 17/12/2026.

### 12.1 Testes dos models

| Model | Executados | Aprovados |
|---|---:|---:|
| Módulos | 3 | 3 |
| Disciplinas | 6 | 6 |
| Aulas | 4 | 4 |
| Projetos | 10 | 10 |
| **Total** | **23** | **23** |

### 12.2 Testes de integração HTTP

Testes realizados utilizando o Thunder Client.

| Grupo | Executados | Aprovados |
|---|---:|---:|
| Disponibilidade e conexão | 2 | 2 |
| Módulos | 8 | 8 |
| Disciplinas | 10 | 10 |
| Aulas | 7 | 7 |
| Projetos | 19 | 19 |
| **Total** | **46** | **46** |

### 12.3 Testes de regressão

Após a remoção do MySQL e a atualização das dependências,
foram realizados testes direcionados de regressão.

| ID | Cenário | Resultado |
|---|---|---|
| TR01 | Conexão PostgreSQL | Aprovado |
| TR02 | Listagem de módulos | Aprovado |
| TR03 | Listagem de disciplinas | Aprovado |
| TR04 | Listagem de aulas | Aprovado |
| TR05 | Listagem de projetos | Aprovado |
| TR06 | Processamento de JSON | Aprovado |

### 12.4 Resultado consolidado

| Categoria | Executados | Aprovados |
|---|---:|---:|
| Testes dos models | 23 | 23 |
| Testes HTTP | 46 | 46 |
| Testes de regressão | 6 | 6 |
| **Total** | **75** | **75** |

Todos os 75 casos de teste planejados nesta etapa
foram aprovados.

Esse resultado representa os cenários executados e não
uma cobertura integral de todas as funcionalidades da API.

Os testes de regressão foram direcionados e não representam
uma nova execução completa da bateria anterior.

## 13. Auditoria das dependências

Durante a remoção do driver mysql2, o npm identificou
cinco ocorrências de vulnerabilidades nas dependências.

Foi executado:

```bash
npm audit fix
```

Resultado da auditoria em 17/12/2026:

| Indicador | Antes | Depois |
|---|---:|---:|
| Vulnerabilidades altas | 1 | 0 |
| Vulnerabilidades moderadas | 4 | 2 |
| Total | 5 | 2 |

As ocorrências restantes estão relacionadas ao minimatch
e ao Nodemon, nas dependências de desenvolvimento.

A auditoria exclusiva das dependências de produção foi
realizada com:

```bash
npm audit --omit=dev
```

Resultado:

```text
found 0 vulnerabilities
```

Não foi utilizado npm audit fix --force, evitando alterações
forçadas nas dependências.

As vulnerabilidades restantes deverão ser acompanhadas
em futuras atualizações.

O resultado da auditoria representa as vulnerabilidades
conhecidas e reportadas na data da execução.

## 14. Status do desenvolvimento

### Concluído

- [x] Estrutura da API REST.
- [x] Separação entre routes, controllers e models.
- [x] Integração com PostgreSQL no Supabase.
- [x] Configuração do pool de conexões.
- [x] Validação TLS entre backend e pooler.
- [x] Controle de permissões da role de aplicação.
- [x] Migração dos quatro models.
- [x] Adaptação dos quatro controllers.
- [x] Endpoints de módulos.
- [x] Endpoints de disciplinas.
- [x] Endpoints de aulas.
- [x] CRUD de projetos.
- [x] Testes automatizados dos models.
- [x] Testes de integração HTTP.
- [x] Remoção das dependências do MySQL.
- [x] Auditoria das dependências.
- [x] Testes direcionados de regressão.
- [x] Configuração do .env.example.
- [x] Proteção de credenciais pelo .gitignore.

### Pendências e próximas etapas

- [ ] Importar os conteúdos acadêmicos através de ETL.
- [ ] Validar consultas com aulas preenchidas.
- [ ] Validar os relacionamentos das aulas com dados reais.
- [ ] Revisar a serialização das datas das aulas.
- [ ] Atualizar os testes após a importação dos conteúdos.
- [ ] Centralizar as funções de validação dos identificadores.
- [ ] Revisar os limites e tipos dos campos de entrada.
- [ ] Revisar as diferenças de sensibilidade a maiúsculas
      e minúsculas entre MySQL e PostgreSQL.
- [ ] Implementar autenticação e autorização.
- [ ] Revisar a imposição de SSL no Supabase.
- [ ] Acompanhar vulnerabilidades de desenvolvimento.
- [ ] Ampliar a cobertura dos testes automatizados.
- [ ] Integrar o frontend à API.
- [ ] Preparar o ambiente de publicação.

## 15. Documentação relacionada

- [README principal](../README.md)
- [Banco de dados PostgreSQL](../database/postgresql/README.md)
- [Segurança do PostgreSQL](../database/postgresql/security/README.md)

---

Projeto: Meu Site de Estudos

Autor: Luan Araújo

Última atualização: 17/12/2026