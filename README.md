# 📘 Meu Site de Estudos

### Portfólio Acadêmico | Desenvolvimento Web | Back-end | Banco de Dados

Portfólio acadêmico e pessoal desenvolvido para documentar minha evolução na área de **Desenvolvimento de Sistemas**, reunindo estudos, projetos acadêmicos, aplicações práticas e experiências com desenvolvimento de software.

O projeto começou como um diário de estudos, criado para registrar aulas e exercícios do curso técnico. Com o tempo, evoluiu para um portfólio web e, atualmente, está passando por uma nova etapa: **a construção de uma aplicação Full Stack, com Node.js, Express e persistência relacional**. A camada de persistência foi migrada do MySQL para PostgreSQL no Supabase, com integração do Back-end validada localmente.

O objetivo é aplicar, em um projeto real e contínuo, os conhecimentos adquiridos durante minha formação.

**🌐 Acesse o portfólio:**  
https://luanlhp777.github.io/meu-site-estudos/

> **Nota:** O site publicado no GitHub Pages utiliza a versão atual do Front-end. O Back-end é executado localmente e utiliza PostgreSQL hospedado no Supabase. O Front-end público permanece estático, sem integração com a API. A implantação na Vercel ainda está planejada.

---

## 🎯 Objetivo

- Documentar minha evolução acadêmica e profissional em Desenvolvimento de Sistemas.
- Registrar disciplinas, aulas, exercícios e projetos realizados durante a formação.
- Aplicar conceitos de Front-end, Back-end e Banco de Dados.
- Desenvolver uma API REST utilizando Node.js e Express.
- Implementar persistência relacional com PostgreSQL.
- Praticar arquitetura em camadas e organização de código.
- Trabalhar com relacionamentos, consultas SQL e validação de dados.
- Utilizar Git e GitHub para versionamento e documentação.
- Evoluir gradualmente o portfólio para uma aplicação Full Stack.

---

## 💻 Tecnologias Utilizadas

### Front-end

- HTML5
- CSS3
- JavaScript
- Design responsivo
- Componentização e organização modular de CSS

### Back-end

- Node.js
- Express.js
- JavaScript com ES Modules
- API REST
- Arquitetura organizada em Models, Controllers e Routes
- Tratamento de erros e respostas HTTP
- Variáveis de ambiente com dotenv
- Nodemon para desenvolvimento

### Banco de Dados

- PostgreSQL
- Supabase
- `pg` (node-postgres)
- Pool de conexões e TLS com validação de certificado
- Row Level Security (RLS) e privilégios mínimos
- Modelagem relacional
- Chaves primárias e estrangeiras
- Relacionamentos 1:N e N:N
- Consultas SQL com JOIN
- Consultas parametrizadas
- Scripts de criação e inserção de dados

### Ferramentas

- Git e GitHub
- Visual Studio Code
- Thunder Client
- MySQL Workbench (etapa histórica)
- PostgreSQL CLI (psql)
- Supabase SQL Editor
- GitHub Pages

### Tecnologias planejadas

- Vercel — implantação da API Express.
- React — possível evolução futura do Front-end.

**Tecnologias presentes nos estudos e em outros projetos:** React, MongoDB e outras ferramentas relacionadas ao desenvolvimento de software.

---

## 📚 Estrutura do Portfólio

### 📖 Diário de Estudos

Área dedicada ao registro das disciplinas, aulas, conteúdos, códigos e exercícios realizados durante o curso técnico em Desenvolvimento de Sistemas.

As disciplinas são organizadas por módulos, permitindo acompanhar a evolução dos estudos ao longo da formação.

### 💻 Projetos

Seção dedicada aos projetos acadêmicos e às aplicações desenvolvidas durante minha trajetória.

Entre os projetos apresentados estão:

- **Portfólio Acadêmico:** plataforma para documentação dos estudos e apresentação de projetos.
- **Exercícios de JavaScript:** atividades práticas de lógica e programação.
- **LR Engenharia:** projeto de desenvolvimento web relacionado a uma empresa real.
- **Coguis Informática:** plataforma institucional de serviços de informática, soluções digitais e conteúdo técnico.

### 👨‍💻 Sobre Mim

Página dedicada à minha trajetória acadêmica e profissional, conhecimentos técnicos, objetivos e canais de contato.

### 📄 Documentos do Curso

Área para consulta de documentos relacionados à formação, incluindo calendário acadêmico e plano de curso.

---

## ⚙️ Funcionalidades do Front-end

A versão atual do portfólio oferece:

- Organização das disciplinas por módulos.
- Páginas individuais para disciplinas.
- Registro cronológico das aulas.
- Cards expansíveis para visualização de conteúdos.
- Links para códigos e repositórios.
- Apresentação de projetos acadêmicos e práticos.
- Páginas individuais de projetos.
- Menu de navegação responsivo.
- Layout adaptado para desktop e dispositivos móveis.
- Bloco de frases motivacionais na página inicial.
- Estrutura modular de CSS.
- Componentes reutilizáveis de interface.
- Publicação estática pelo GitHub Pages.

---

## 🗄️ Banco de Dados — PostgreSQL (Supabase)

O banco de dados foi desenvolvido para permitir que as informações do portfólio sejam armazenadas de forma estruturada, reduzindo gradualmente a dependência de dados cadastrados diretamente nos arquivos JavaScript.

### Estrutura do Banco — V1

O modelo relacional possui oito tabelas:

| Tabela | Responsabilidade |
|---|---|
| `modulos` | Armazenar os módulos acadêmicos |
| `disciplinas` | Armazenar as disciplinas vinculadas aos módulos |
| `aulas` | Registrar as aulas de cada disciplina |
| `materiais` | Armazenar materiais relacionados às aulas |
| `projetos` | Armazenar informações dos projetos |
| `tecnologias` | Cadastrar tecnologias utilizadas |
| `projeto_tecnologia` | Relacionar projetos e tecnologias |
| `usuarios` | Estrutura inicial para usuários e futura autenticação |

### Relacionamentos

- Um módulo pode possuir várias disciplinas.
- Uma disciplina pode possuir várias aulas.
- Uma aula pode possuir vários materiais.
- Um projeto pode utilizar várias tecnologias.
- Uma tecnologia pode estar associada a vários projetos.

O relacionamento entre projetos e tecnologias utiliza uma tabela intermediária, representando uma relação **muitos para muitos (N:N)**.

### Migração e segurança

A estrutura relacional foi migrada para PostgreSQL, preservando as oito tabelas e seus relacionamentos. Foram importados 29 registros previstos; dois registros de teste (aula e material) foram excluídos do escopo da importação. As tabelas `aulas` e `materiais` permanecem vazias até o ETL dos conteúdos acadêmicos.

- 16 testes de integridade aprovados.
- 9 testes de segurança aprovados.
- RLS habilitado nas oito tabelas.
- Role de aplicação com privilégios mínimos: leitura de módulos, disciplinas e aulas; CRUD de projetos.
- TLS com validação do certificado entre o cliente e o pooler do Supabase.

A criptografia entre pooler e banco não foi validada separadamente. A imposição de SSL no servidor permanece em revisão. As políticas atuais não substituem a autenticação dos usuários da API.

### Scripts SQL

Os scripts PostgreSQL estão em `database/postgresql/`, com diretórios de migração e segurança. Os arquivos históricos MySQL (`schema.sql`, `seed.sql` e `queries.sql`) permanecem em `database/`. A primeira versão do banco foi registrada com a tag **`v1.0.0-db`**.

Consulte a [documentação PostgreSQL](database/postgresql/README.md) e a [documentação de segurança](database/postgresql/security/README.md).

---

## 🔧 Back-end — API REST

O Back-end está sendo desenvolvido utilizando **Node.js, Express e pg**, com uma estrutura que separa as responsabilidades de acesso aos dados, processamento das requisições e definição das rotas.

### Arquitetura

O projeto utiliza uma organização inspirada no padrão MVC, separando as responsabilidades em três camadas principais:

**Model:** executa consultas e operações no banco de dados.

**Controller:** recebe as requisições, realiza validações, chama o Model e prepara as respostas HTTP.

**Routes:** define os endpoints e associa cada rota ao Controller correspondente.

Fluxo de uma requisição:

`Cliente HTTP → Route → Controller → Model → Pool PostgreSQL → Supabase`

### Endpoints Implementados

A API possui **13 endpoints de negócio**, além de `GET /` e `GET /teste-banco` para disponibilidade e conexão.

#### Projetos — CRUD completo

| Método | Endpoint | Descrição |
|---|---|---|
| GET | `/api/projetos` | Lista todos os projetos |
| GET | `/api/projetos/:id` | Busca um projeto pelo ID |
| POST | `/api/projetos` | Cadastra um projeto |
| PUT | `/api/projetos/:id` | Atualiza um projeto |
| DELETE | `/api/projetos/:id` | Exclui um projeto |

#### Módulos

| Método | Endpoint | Descrição |
|---|---|---|
| GET | `/api/modulos` | Lista todos os módulos |
| GET | `/api/modulos/:id` | Busca um módulo pelo ID |
| GET | `/api/modulos/:id/disciplinas` | Lista as disciplinas de um módulo |

#### Disciplinas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | `/api/disciplinas` | Lista todas as disciplinas |
| GET | `/api/disciplinas/:id` | Busca uma disciplina pelo ID |

#### Aulas

| Método | Endpoint | Descrição |
|---|---|---|
| GET | `/api/aulas` | Lista todas as aulas |
| GET | `/api/aulas/:id` | Busca uma aula pelo ID |
| GET | `/api/disciplinas/:id/aulas` | Lista as aulas de uma disciplina |

As consultas utilizam `INNER JOIN` para relacionar aulas, disciplinas e módulos, retornando informações das três tabelas em uma única consulta.

### Validação da migração — 17/12/2026

| Categoria | Executados | Aprovados |
|---|---:|---:|
| Integridade do banco | 16 | 16 |
| Segurança do banco | 9 | 9 |
| Models PostgreSQL | 23 | 23 |
| Integração HTTP | 46 | 46 |
| Regressão direcionada | 6 | 6 |
| **Total** | **100** | **100** |

Os 75 testes do Back-end incluem consultas, CRUD de projetos, validações de entrada, conflitos de unicidade e regressão após a remoção do MySQL. Os testes de aulas consideram a tabela vazia; cenários positivos e serialização de datas serão revisados após o ETL. Os testes de regressão foram direcionados, não uma repetição integral da bateria anterior.

A auditoria npm de 17/12/2026 passou de cinco para duas ocorrências moderadas em desenvolvimento. `npm audit --omit=dev` reportou zero vulnerabilidades conhecidas em produção naquela data. Não foram aplicadas atualizações forçadas.

Detalhes: [README do Back-end](backend/README.md).

### Validação e Tratamento de Erros

Os endpoints implementados utilizam códigos HTTP adequados às operações e aos cenários tratados:

- **200 OK:** consulta ou operação realizada com sucesso.
- **201 Created:** recurso cadastrado com sucesso.
- **400 Bad Request:** dados ou parâmetros inválidos.
- **404 Not Found:** recurso não encontrado.
- **409 Conflict:** conflito de dados, como slug duplicado.
- **500 Internal Server Error:** falha interna durante o processamento.

Também foram implementadas consultas SQL parametrizadas, reduzindo os riscos associados à concatenação direta de entradas em comandos SQL.

Os endpoints são testados localmente utilizando o **Thunder Client**.

> **Segurança:** A autenticação e a autorização ainda não foram implementadas. A API permanece vinculada ao endereço local `127.0.0.1`. Os endpoints de escrita não devem ser publicados até que os controles de acesso estejam prontos. O tratamento HTTP 500 está implementado, mas sua validação específica permanece pendente.

---

## 📂 Estrutura do Projeto

```text
meu-site-estudos/
├── backend/
│   ├── scripts/
│   ├── src/
│   │   ├── config/postgres.js
│   │   ├── controllers/
│   │   ├── models/
│   │   ├── routes/
│   │   └── app.js
│   ├── .env.example
│   ├── .gitignore
│   ├── package.json
│   ├── package-lock.json
│   └── README.md
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── postgresql/
│       ├── schema.sql
│       ├── migration/
│       ├── security/
│       └── README.md
├── css/
├── js/
│   └── aulas/
└── README.md
```

*Estrutura resumida; outros arquivos do Front-end foram omitidos.*

---

## ▶️ Executando o Back-end Localmente

Pré-requisitos: Node.js, npm, banco PostgreSQL preparado no Supabase, role de aplicação configurada e certificado CA.

```bash
git clone https://github.com/Luanlhp777/meu-site-estudos.git
cd meu-site-estudos
git switch migration/postgresql-supabase
cd backend
npm ci
cp .env.example .env
```

A branch de migração deve estar disponível remotamente com as alterações do Back-end versionadas. Configure o `.env` com as credenciais do seu ambiente e o caminho do certificado CA, mantendo ambos fora do versionamento. Consulte a [documentação do banco](database/postgresql/README.md) antes de executar scripts de preparação; não reaplique scripts de importação em bancos já preenchidos.

```bash
npm run dev
```

Endereço padrão: `http://127.0.0.1:3000`.

Exemplos de consultas no navegador ou Thunder Client:

```text
GET http://127.0.0.1:3000/teste-banco
GET http://127.0.0.1:3000/api/modulos
GET http://127.0.0.1:3000/api/disciplinas
GET http://127.0.0.1:3000/api/aulas
GET http://127.0.0.1:3000/api/projetos
```

Para configuração detalhada, endpoints e scripts de teste, consulte o [README do Back-end](backend/README.md).

---

## 🎨 Organização do CSS

O Front-end utiliza arquivos CSS separados por responsabilidade:

- `base.css` — configurações globais.
- `layout.css` — estrutura das páginas.
- `components.css` — componentes reutilizáveis.
- `pages.css` — estilos específicos das páginas.
- `responsive.css` — adaptação para diferentes dispositivos.

Essa organização facilita a manutenção, a reutilização de estilos e a evolução visual do projeto.

---

## 📈 Evolução do Projeto

### Fase 1 — Portfólio Estático

Criação das páginas iniciais utilizando HTML, CSS e JavaScript.

Implementação da navegação, organização dos estudos, páginas de disciplinas e apresentação de projetos.

### Fase 2 — Organização e Melhorias de Interface

- Modularização dos arquivos CSS.
- Melhorias de responsividade.
- Organização dos scripts JavaScript.
- Criação e evolução das páginas individuais.
- Inclusão de novos projetos.
- Melhorias na apresentação do portfólio.

### Fase 3 — Modelagem e Implementação do Banco de Dados

- Levantamento das entidades necessárias.
- Modelagem das oito tabelas.
- Definição de chaves e relacionamentos.
- Criação dos scripts SQL.
- Inserção de dados iniciais.
- Testes de consultas e relacionamentos.
- Versionamento da primeira estrutura do banco.

### Fase 4 — Desenvolvimento do Back-end

- Configuração do Node.js e Express.
- Conexão com MySQL utilizando MySQL2.
- Organização em Models, Controllers e Routes.
- Implementação do CRUD de projetos.
- Implementação das consultas de módulos.
- Implementação das consultas de disciplinas.
- Consultas com `INNER JOIN`.
- Busca de disciplinas por módulo.
- Implementação da listagem geral de aulas, listagem por disciplina e consulta individual.
- Aprovação dos 12 testes manuais planejados para a API de Aulas.
- Validação de parâmetros e tratamento de erros HTTP.
- Testes dos endpoints com Thunder Client.

**Status histórico:** consultas iniciais e CRUD de projetos implementados e testados com MySQL, antes da migração.

### Fase 5 — Migração para PostgreSQL e integração do Back-end

- Backup do MySQL e preservação dos scripts históricos.
- Conversão da estrutura e importação dos 29 registros previstos.
- Configuração de segurança, RLS e privilégios mínimos.
- Adaptação dos quatro Models e Controllers para PostgreSQL.
- Remoção do driver mysql2 e das variáveis antigas.
- Validação da API e auditoria das dependências.

**Arquitetura atual:**

```text
GitHub Pages → Front-end estático

Thunder Client → Express local → Pooler Supabase → PostgreSQL
```

### Fase 6 — ETL, integração e publicação (planejada)

```text
Front-end web
     │ HTTPS / JSON
     ▼
API REST — Node.js + Express (Vercel, implantação planejada)
     │ Conexão PostgreSQL protegida
     ▼
PostgreSQL (Supabase)
```

A publicação deverá considerar gerenciamento de segredos, TLS, pooling adequado ao ambiente serverless, CORS, autenticação e autorização. Nenhuma rota de escrita será publicada sem proteção.

---

## 🚀 Próximos Passos

### Concluído

- [x] Portfólio estático e organização dos conteúdos.
- [x] Modelagem relacional e implementação inicial em MySQL.
- [x] API REST com consultas acadêmicas e CRUD de projetos.
- [x] Backup do MySQL e criação da branch de migração.
- [x] Migração da estrutura e dos 29 registros previstos para PostgreSQL.
- [x] Configuração de segurança e validação TLS entre cliente e pooler.
- [x] Migração dos Models e Controllers.
- [x] Remoção do mysql2 e auditoria das dependências.
- [x] Aprovação dos 100 casos de teste da migração.
- [x] Documentação técnica do banco e Back-end.

### Pendente

- [ ] Versionar a migração do Back-end na branch dedicada.
- [ ] Validar a recuperação do backup e a reprodução integral dos scripts em ambiente isolado.
- [ ] Revisar a imposição de SSL e diferenças de collation.
- [ ] Importar aulas e materiais por ETL, preservando os conteúdos existentes.
- [ ] Validar consultas positivas de aulas e serialização de datas; atualizar os testes.
- [ ] Ampliar validações de entrada e testar falhas internas HTTP 500.
- [ ] Acompanhar vulnerabilidades das dependências de desenvolvimento.
- [ ] Desenvolver endpoints de materiais e consultas de projetos com tecnologias.
- [ ] Ampliar recursos de gerenciamento de conteúdo.
- [ ] Implementar autenticação e autorização.
- [ ] Integrar o Front-end à API e substituir gradualmente os dados estáticos.
- [ ] Avaliar a evolução do Front-end para React.
- [ ] Melhorar acessibilidade, performance e SEO.
- [ ] Preparar a implantação segura da API na Vercel e validar a integração publicada.

O objetivo é transformar gradualmente o portfólio em uma plataforma dinâmica, mantendo sua finalidade acadêmica e profissional.

---

## 🆕 Atualizações Recentes

### Dezembro/2026 — 17/12/2026

- Migração do banco e Back-end para PostgreSQL no Supabase.
- Importação de 29 registros e configuração de segurança.
- Aprovação de 100 casos de teste da migração.
- Remoção do mysql2, auditoria e documentação técnica.

Na etapa anterior, ainda com MySQL:

- Implementação dos três endpoints de consulta de aulas.
- Relacionamento entre aulas, disciplinas e módulos por meio de `INNER JOIN`.
- Validação de identificadores inteiros positivos e seguros nos novos Controllers.
- Distinção entre disciplina inexistente (404) e disciplina sem aulas (200 com array vazio).
- Aprovação dos 12 testes manuais planejados no Thunder Client.
- Definição da arquitetura de migração e publicação.
- Atualização da documentação técnica e do planejamento de migração.

### Outubro/2026

- Implementação da estrutura inicial do banco de dados relacional.
- Organização dos scripts SQL de criação, inserção e consultas.
- Configuração do Back-end utilizando Node.js e Express.
- Implementação da conexão com MySQL.
- Desenvolvimento do CRUD completo de projetos.
- Criação dos endpoints de módulos.
- Criação dos endpoints de disciplinas.
- Implementação de consultas com `INNER JOIN`.
- Desenvolvimento da consulta de disciplinas por módulo.
- Implementação de validações para identificadores.
- Tratamento de respostas HTTP 400, 404 e 500.
- Testes de integração local utilizando Thunder Client.
- Versionamento das funcionalidades com Git e GitHub.

---

## 🌱 Status do Projeto

**Em desenvolvimento contínuo**

O Front-end está publicado no GitHub Pages. O Back-end é testado localmente com o banco PostgreSQL hospedado no Supabase.

A migração do Back-end foi validada na branch `migration/postgresql-supabase`, com versionamento final pendente. As próximas etapas incluem ETL dos conteúdos acadêmicos, autenticação, integração do Front-end e implantação segura da API.

A evolução do projeto acompanha meus estudos e a aplicação prática dos conceitos de desenvolvimento de sistemas.

---

## 👨‍💻 Autor

**Luan Araujo**

Graduado em **Análise e Desenvolvimento de Sistemas** e estudante do curso Técnico em **Desenvolvimento de Sistemas**.

Interesse em desenvolvimento Front-end, Back-end, bancos de dados e arquitetura de aplicações, com foco na evolução profissional para desenvolvimento **Full Stack**.

**GitHub:** https://github.com/Luanlhp777

**Portfólio:** https://luanlhp777.github.io/meu-site-estudos/

*Aprendizado contínuo por meio de estudos, projetos acadêmicos e experiências práticas em tecnologia.*