-- 014_importar_aulas_desenvolvimento.sql
-- Origem: js/aulas/desenvolvimento.js
BEGIN;
LOCK TABLE public.aulas IN SHARE ROW EXCLUSIVE MODE;
DO $validacao$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM public.disciplinas WHERE id_disciplina = 7 AND id_modulo = 2 AND nome = 'Desenvolvimento de Sistemas I') THEN
        RAISE EXCEPTION 'Disciplina 7 incorreta ou inexistente';
    END IF;
    IF EXISTS (SELECT 1 FROM public.aulas WHERE id_disciplina = 7) THEN
        RAISE EXCEPTION 'Disciplina 7 ja possui aulas';
    END IF;
END;
$validacao$;

INSERT INTO public.aulas (id_disciplina, titulo, data_aula, conteudo) VALUES
(7, 'Cadastro de Veiculos', DATE '2026-07-31', $aula$ Na aula de hoje desenvolvemos um projeto de Cadastro de Veículos utilizando HTML, CSS e JavaScript, com foco principal em objetos e manipulação do DOM.<br><br>

        Inicialmente, revisamos o conceito de objeto em JavaScript, entendendo que ele armazena informações no formato chave: valor. Também praticamos diferentes formas de acessar propriedades, utilizando notação de ponto, colchetes e chaves dinâmicas armazenadas em variáveis. Além disso, utilizamos o operador delete para remover propriedades de um objeto.<br><br>

        Na aplicação principal, criamos um formulário para cadastrar:<br>
        - marca;<br>
        - modelo;<br>
        - ano;<br>
        - cor.<br><br>

        Os elementos da página foram capturados com document.getElementById(), permitindo que o JavaScript lesse os valores digitados pelo usuário e manipulasse dinamicamente a interface.<br><br>

        Também utilizamos addEventListener() para executar a lógica quando o botão de cadastro fosse clicado. Antes de criar o veículo, o sistema realiza uma validação para verificar se todos os campos foram preenchidos. Caso algum campo esteja vazio, uma mensagem de erro é exibida e o return interrompe a execução da função.<br><br>

        Quando os dados são válidos, criamos um objeto veiculo contendo as informações informadas no formulário. O ano é convertido de texto para número utilizando Number().<br><br>

        Depois da criação do objeto, seus dados são exibidos dinamicamente em um card através de propriedades como innerText e innerHTML. Também utilizamos template literals para combinar marca e modelo no título do veículo.<br><br>

        O card permanece oculto inicialmente e é exibido somente após um cadastro válido utilizando classList.remove(), reforçando a integração entre JavaScript e CSS.<br><br>

        Durante o desenvolvimento também trabalhamos com estilização e organização da interface utilizando CSS Grid, responsividade, efeitos de foco nos inputs, hover no botão e um layout visual dividido entre formulário e card de resultado.<br><br>

        A aula reforçou conceitos importantes como:<br>
        - objetos JavaScript;<br>
        - propriedades e estrutura chave: valor;<br>
        - notação de ponto e colchetes;<br>
        - chaves dinâmicas;<br>
        - operador delete;<br>
        - manipulação do DOM;<br>
        - getElementById();<br>
        - addEventListener();<br>
        - validação de formulários;<br>
        - Number();<br>
        - innerText e innerHTML;<br>
        - template literals;<br>
        - classList;<br>
        - integração entre HTML, CSS e JavaScript.<br><br>
    
        <a href="https://github.com/Luanlhp777/cadastroVeiculos" target="_blank" class="btn-github">Ver código no GitHub</a>$aula$),
(7, 'Introdução ao BackEnd', DATE '2026-08-05', $aula$ Na aula de hoje iniciamos os estudos de desenvolvimento Back-end utilizando Node.js e Express, com foco na criação de um servidor HTTP, definição de rotas e compreensão da comunicação entre cliente e servidor.<br><br>

        Inicialmente, criamos a estrutura básica do servidor utilizando o Express. O projeto importa a biblioteca com require('express'), cria uma aplicação com express() e define uma porta para execução do servidor. Em seguida, utilizamos app.listen() para iniciar o servidor e deixá-lo disponível para receber requisições.<br><br>

        Também configuramos o middleware express.json(), responsável por permitir que o servidor interprete dados enviados no formato JSON. Com isso, informações enviadas pelo cliente podem ser acessadas através de req.body.<br><br>

        Durante a aula, estudamos os dois principais objetos presentes em uma rota do Express:<br><br>

        - req: representa a requisição enviada pelo cliente;<br>
        - res: representa a resposta que o servidor envia de volta.<br><br>

        Foram apresentados os principais métodos HTTP e sua relação com as operações CRUD:<br><br>

        - GET → consultar dados;<br>
        - POST → criar ou enviar novos dados;<br>
        - PUT → atualizar ou substituir um recurso;<br>
        - DELETE → remover um recurso.<br><br>

        No método GET, criamos uma rota /usuario para simular uma consulta de usuários. O servidor responde utilizando res.status().json(), retornando uma mensagem em formato JSON.<br><br>

        Também criamos uma rota POST para /usuario. Nesse caso, os dados enviados pelo cliente são recebidos através de req.body e retornados juntamente com uma mensagem de confirmação. Para a criação de um recurso, utilizamos o código HTTP 201.<br><br>

        A aula também introduziu códigos de status HTTP, destacando:<br>
        - 200: requisição realizada com sucesso;<br>
        - 201: recurso criado com sucesso.<br><br>

        Outro exercício realizado foi o início de uma rota de login utilizando POST. Nessa rota, utilizamos desestruturação de objetos para retirar email e senha diretamente de req.body, utilizando:<br><br>

        const { email, senha } = req.body;<br><br>

        Essa abordagem simplifica o acesso às propriedades recebidas pelo servidor.<br><br>

        Também estudamos o padrão utilizado para criação das rotas no Express:<br><br>

        app.metodo('/rota', (req, res) => {<br>
            // processamento<br>
        });<br><br>

        Dessa forma, o Express identifica o método HTTP utilizado, a rota acessada e executa a função correspondente.<br><br>

        O projeto também utiliza Nodemon, ferramenta responsável por reiniciar automaticamente o servidor quando alterações são realizadas no código. Para executar o projeto utilizamos:<br><br>

        npm run dev<br><br>

        e para encerrar o servidor:<br><br>

        Ctrl + C<br><br>

        Além disso, configuramos o arquivo .gitignore para impedir o envio da pasta node_modules para o GitHub. As dependências do projeto ficam registradas nos arquivos package.json e package-lock.json e podem ser instaladas novamente utilizando npm install.

        A aula permitiu compreender o fluxo básico de uma aplicação Back-end:<br><br>

        Cliente<br>
        → Requisição HTTP<br>
        → Node.js<br>
        → Express<br>
        → Rota<br>
        → Processamento<br>
        → Resposta HTTP<br>
        → Cliente<br><br>

        Conceitos trabalhados:<br>
        - desenvolvimento Back-end;<br>
        - Node.js;<br>
        - Express;<br>
        - servidor HTTP;<br>
        - rotas;<br>
        - GET;<br>
        - POST;<br>
        - PUT;<br>
        - DELETE;<br>
        - CRUD;<br>
        - req e res;<br>
        - req.body;<br>
        - JSON;<br>
        - express.json();<br>
        - middleware;<br>
        - códigos de status HTTP;<br>
        - desestruturação de objetos;<br>
        - Nodemon;<br>
        - npm;<br>
        - .gitignore;<br>
        - estrutura inicial de uma API REST.<br><br>
        <br><br>
    
        <a href="https://github.com/Luanlhp777/backEndNodeExpress" target="_blank" class="btn-github">Ver código no GitHub</a>$aula$),
(7, 'Códigos de Status HTTP com Node.js e Express', DATE '2026-08-07', $aula$ Na aula de hoje demos continuidade aos estudos de Back-end com Node.js e Express, trabalhando principalmente com códigos de status HTTP e a forma como o servidor deve responder a diferentes situações durante uma requisição.<br><br>

        O projeto utiliza Express para criar o servidor, define a porta 3000 e configura o middleware express.json(), permitindo que dados enviados no corpo das requisições sejam interpretados em formato JSON. <br><br>

        Inicialmente, trabalhamos com o código HTTP 200, que representa uma requisição realizada com sucesso. Na rota GET /usuarios, o servidor retorna status 200 juntamente com uma mensagem informando que a lista de usuários foi retornada com sucesso.<br><br>

        Também utilizamos o código 201 na rota POST /usuarios. Esse status indica que um novo recurso foi criado com sucesso. O usuário enviado através de req.body é armazenado em uma variável e devolvido na resposta juntamente com a mensagem de confirmação. <br><br>

        Na rota POST /login, estudamos o código 400, utilizado quando existe um problema na requisição enviada pelo cliente. Os campos email e senha são obtidos através da desestruturação de req.body.<br><br>

        Foi criada uma validação utilizando:<br><br>

        if (!email || !senha)<br><br>

        Caso algum desses dados não seja informado, o servidor interrompe a execução com return e responde com status 400 e a mensagem “E-mail e senha são obrigatórios.”. Caso os campos estejam presentes, a rota retorna status 200 indicando que o login foi realizado.<br><br>

        Também iniciamos o estudo do status 401, relacionado à autenticação. Na rota GET /perfil, o servidor tenta obter um token através do header authorization:<br><br>

        req.headers.authorization<br><br>

        Se o token não existir, o servidor retorna status 401 com uma mensagem informando que o token não foi fornecido. Caso exista, a requisição recebe status 200 e o perfil é considerado acessado. <br><br>

        Além dos códigos já implementados, o arquivo possui rotas preparadas para continuar o estudo de outros códigos HTTP:<br><br>

        - 403: relacionado à falta de permissão para acessar determinado recurso;
        - 404: utilizado quando um recurso não é encontrado;
        - 500: representa erro interno do servidor;
        - 422: utilizado quando a requisição possui dados que não podem ser processados conforme as regras da aplicação.<br><br>

        Essas rotas ainda aparecem sem implementação completa no código, servindo como estrutura para a continuidade dos exercícios. <br><br>

        A aula mostrou que uma API não deve retornar apenas dados, mas também informar corretamente o resultado de cada requisição através dos códigos de status HTTP. Isso permite que aplicações Front-end, aplicativos mobile ou outros sistemas saibam se uma operação foi concluída, rejeitada ou apresentou algum erro.<br><br>

        Também reforçamos o uso de:<br><br>

        res.status().json()<br><br>

        Essa estrutura permite definir o código HTTP da resposta e enviar informações em formato JSON ao cliente.<br><br>

        Conceitos trabalhados:<br><br>
        - Node.js;<br>
        - Express;<br>
        - servidor HTTP;<br>
        - API;<br>
        - rotas;<br>
        - req e res;<br>
        - req.body;<br>
        - req.headers;<br>
        - authorization;<br>
        - express.json();<br>
        - JSON;<br>
        - res.status();<br>
        - res.json();<br>
        - validação de dados;<br>
        - return em rotas;<br>
        - códigos de status HTTP;<br>
        - 200 OK;<br>
        - 201 Created;<br>
        - 400 Bad Request;<br>
        - 401 Unauthorized;<br>
        - 403 Forbidden;<br>
        - 404 Not Found;<br>
        - 422 Unprocessable Entity;<br>
        - 500 Internal Server Error.<br><br>
        
    
        <a href="https://github.com/Luanlhp777/codigoStatusHTTP" target="_blank" class="btn-github">Ver código no GitHub</a>$aula$),
(7, 'Catálogo de Produtos com Node.js e Express', DATE '2026-08-12', $aula$ Na aula de hoje avançamos no desenvolvimento Back-end com Node.js e Express, começando a organizar a aplicação em uma estrutura mais próxima de um projeto real, separando responsabilidades em arquivos e pastas diferentes.<br><br>

        O projeto foi organizado dentro da pasta src, contendo:<br><br>
        - app.js;<br>
        - controllers;<br>
        - data;<br>
        - routes.<br><br>

        Essa separação permite deixar o código mais organizado, facilitando manutenção, leitura e crescimento da aplicação. <br><br>

        No arquivo app.js, configuramos o Express e definimos a porta 3000. Também utilizamos express.json() para permitir que o servidor receba dados em formato JSON enviados pelo front-end.<br><br>

        Depois, importamos as rotas de produtos e utilizamos:<br><br>

        app.use("/api/produtos", produtoRoutes);<br><br>

        Com isso, todas as rotas definidas em produtoRoutes passam a utilizar como endereço inicial /api/produtos. O servidor é iniciado através de app.listen(). <br><br>

        Na pasta routes, criamos o arquivo produtoRoutes.js. Nesse arquivo utilizamos express.Router() para criar um roteador separado para os produtos.<br><br>

        Foram definidas duas rotas principais:<br><br>

        GET /api/produtos<br>
        → lista os produtos cadastrados.<br><br>

        POST /api/produtos<br>
        → cadastra um novo produto.<br><br>

        As rotas não possuem toda a lógica diretamente dentro delas. Em vez disso, chamam funções que ficam no controller. Isso ajuda a manter cada arquivo com uma responsabilidade específica. <br><br>

        Na pasta controllers, criamos o arquivo produtoController.js, responsável pela lógica das operações relacionadas aos produtos.<br><br>

        A função listarProdutos() simplesmente retorna o array de produtos utilizando:<br><br>

        res.json(produtos);<br><br>

        Já a função cadastrarProduto() recebe os dados enviados pelo cliente através de req.body e utiliza desestruturação para obter:<br><br>

        - nome;<br>
        - descricao;<br>
        - preco.<br><br>

        Também foi implementada uma validação. Caso o nome não seja informado ou o preço esteja ausente, a API retorna status 400 com a mensagem “Nome e preço são obrigatórios.”. <br><br>

        Quando os dados são válidos, um novo objeto de produto é criado.<br><br>

        O id é gerado automaticamente utilizando o último produto existente no array e adicionando 1. Caso o array esteja vazio, o primeiro id será 1.<br><br>

        A descrição é opcional. Caso não seja informada, é armazenada como uma String vazia.<br><br>

        O preço é convertido utilizando Number(), garantindo que seja armazenado como valor numérico.<br><br>

        Depois disso, utilizamos:<br><br>

        produtos.push(novoProduto);<br><br>

        para inserir o novo produto no array.<br><br>

        Por fim, o servidor retorna o status HTTP 201 juntamente com o produto criado. <br><br>

        Na pasta data, criamos o arquivo produtos.js, que funciona como uma fonte temporária de dados.<br><br>

        Inicialmente, o array possui três produtos:<br><br>
        - Notebook;<br>
        - Mouse;<br>
        - Teclado.<br><br>

        Cada produto possui id, nome, descrição e preço.<br><br>

        Esses dados ficam somente na memória da aplicação. Portanto, quando o servidor é reiniciado, novos produtos adicionados durante a execução são perdidos. Ainda não existe persistência em banco de dados nesse projeto. <br><br>

        O fluxo da aplicação ficou organizado da seguinte maneira:<br><br>

        Cliente<br>
        → Requisição HTTP<br>
        → app.js<br>
        → produtoRoutes.js<br>
        → produtoController.js<br>
        → produtos.js<br>
        → Controller prepara a resposta<br>
        → Resposta HTTP<br>
        → Cliente<br><br>

        Essa estrutura mostrou na prática a importância da separação de responsabilidades no Back-end.<br><br>

        O app.js fica responsável pela configuração geral do servidor.<br><br>

        As routes definem quais URLs e métodos HTTP estarão disponíveis.<br><br>

        Os controllers possuem a lógica de processamento das requisições.<br><br>

        A pasta data mantém, neste momento, os dados utilizados pela aplicação.<br><br>

        Também reforçamos conceitos de API REST, utilizando métodos HTTP diferentes sobre o mesmo recurso:<br><br>

        GET /api/produtos<br>
        → consultar produtos.<br><br>

        POST /api/produtos<br>
        → cadastrar produto.<br><br>

        A aula representa uma evolução importante em relação aos primeiros servidores Express, pois começamos a deixar de concentrar toda a lógica em um único arquivo e passamos a trabalhar com uma arquitetura modular.<br><br>

        Conceitos trabalhados:<br><br>
        - Node.js;<br>
        - Express;<br>
        - API REST;<br>
        - modularização;<br>
        - separação de responsabilidades;<br>
        - estrutura de pastas;<br>
        - app.js;<br>
        - routes;<br>
        - controllers;<br>
        - camada de dados;<br>
        - express.Router();<br>
        - app.use();<br>
        - express.json();<br>
        - GET;<br>
        - POST;<br>
        - req.body;<br>
        - desestruturação de objetos;<br>
        - validação de dados;<br>
        - status HTTP 400;<br>
        - status HTTP 201;<br>
        - res.json();<br>
        - arrays de objetos;<br>
        - push();<br>
        - geração automática de id;<br>
        - Number();<br>
        - module.exports;<br>
        - require();<br>
        - dados temporários em memória;<br>
        - preparação para futura integração com banco de dados.<br><br>
        
        <a href="https://github.com/Luanlhp777/backend" target="_blank" class="btn-github">Ver código no GitHub</a>$aula$),
(7, 'Projeto Integrado - Catálogo de Produtos', DATE '2026-08-14', $aula$ Na aula de hoje demos continuidade ao Projeto Integrador — Catálogo de Produtos, trabalhando na evolução da aplicação Full Stack que reúne o Front-end em React e o Back-end em Node.js com Express.<br><br>

        A atividade proposta envolve as disciplinas de Programação Web II e Desenvolvimento de Sistemas I, justamente para reforçar a integração entre as duas partes do sistema. No Front-end, o foco está no React; no Back-end, em Node.js e Express; e a comunicação entre os dois ocorre através de uma API REST. <br><br>

        No Front-end, a atividade pede quatro evoluções principais.<br><br>

        A primeira é a criação de um contador de produtos. A aplicação deve mostrar quantos produtos estão cadastrados e esse valor precisa ser atualizado automaticamente sempre que a lista de produtos sofrer alguma alteração.<br><br>

        A segunda evolução é a validação do formulário. O sistema não deve permitir o cadastro de um produto sem nome e também não deve aceitar preço igual ou menor que zero. Além de impedir o cadastro inválido, a aplicação deve exibir uma mensagem adequada para informar o usuário sobre o problema.<br><br>

        A terceira funcionalidade é a busca de produtos. Deve ser criado um campo de pesquisa que permita filtrar os produtos pelo nome. Dessa forma, conforme a busca for realizada, apenas os produtos correspondentes ao texto pesquisado deverão aparecer na interface.<br><br>

        A quarta parte envolve melhorias visuais e de organização. A atividade pede a criação de um componente Footer, melhorias no CSS e a manutenção de uma interface organizada e responsiva.<br><br>

        No Back-end, também devemos continuar evoluindo a API desenvolvida com Node.js e Express. As novas funcionalidades devem seguir a estrutura organizada estudada anteriormente, mantendo a separação entre rotas, Controller e API REST. <br><br>

        Essa organização reforça o fluxo da aplicação:<br><br>

        Usuário<br>
        ↓<br>
        Front-end React<br>
        ↓<br>
        Requisição HTTP<br>
        ↓<br>
        API REST<br>
        ↓<br>
        Rotas<br>
        ↓<br>
        Controller<br>
        ↓<br>
        Processamento no Back-end<br>
        ↓<br>
        Resposta HTTP/JSON<br>
        ↓<br>
        Front-end<br>
        ↓<br>
        Interface atualizada<br><br>

        A atividade também reforça que o projeto precisa continuar funcionando de forma integrada. Ou seja, não basta desenvolver separadamente o React e o Node.js: o Front-end precisa se comunicar corretamente com o Back-end para que as funcionalidades do catálogo funcionem como um único sistema.<br><br>

        O objetivo da atividade é compreender melhor o funcionamento das duas partes de uma aplicação Full Stack e aprender a evoluir o projeto sem quebrar a integração já existente.<br><br>

        Ao final, o projeto deverá ser demonstrado funcionando em sala. Não será necessário entregar PDF ou relatório, pois a avaliação está concentrada no funcionamento e na evolução prática do sistema.<br><br>

        Funcionalidades propostas na atividade:<br><br>
        - contador de produtos;<br>
        - atualização automática do contador;<br>
        - validação do formulário;<br>
        - bloqueio de produto sem nome;<br>
        - bloqueio de preço igual ou menor que zero;<br>
        - mensagens de validação para o usuário;<br>
        - campo de busca;<br>
        - filtro de produtos pelo nome;<br>
        - componente Footer;<br>
        - melhorias no CSS;<br>
        - interface responsiva;<br>
        - evolução da API;<br>
        - manutenção de rotas e Controller;<br>
        - integração entre React e Node.js/Express.<br><br>

        Conceitos trabalhados:<br><br>
        - desenvolvimento Full Stack;<br>
        - React;<br>
        - Node.js;<br>
        - Express;<br>
        - API REST;<br>
        - integração Front-end e Back-end;<br>
        - requisições HTTP;<br>
        - respostas JSON;<br>
        - componentes;<br>
        - formulários;<br>
        - validação de dados;<br>
        - filtragem de informações;<br>
        - estado da aplicação;<br>
        - atualização dinâmica da interface;<br>
        - responsividade;<br>
        - CSS;<br>
        - rotas;<br>
        - Controller;<br>
        - separação de responsabilidades;<br>
        - evolução incremental de software.<br><br>
        
        
        <a href="https://github.com/Luanlhp777/projetoCatalogo" target="_blank" class="btn-github">Ver código no GitHub</a>$aula$),
(7, 'Projeto Integrado - Catálogo de Produtos v2', DATE '2026-08-19', $aula$ Na aula de hoje demos continuidade ao Projeto Integrador de Catálogo de Produtos, agora em uma nova versão do projeto, trabalhando novamente a integração entre o Front-end em React e o Back-end em Node.js com Express.<br><br>

        O objetivo principal continua sendo construir uma aplicação Full Stack simples, separando claramente as responsabilidades entre as duas partes do sistema. O React fica responsável pela interface e pela interação com o usuário, enquanto o Express mantém temporariamente os dados em memória e disponibiliza as operações utilizadas pelo Front-end. Nesta etapa ainda não existe banco de dados; os produtos são armazenados apenas em um vetor, portanto os dados são perdidos quando o servidor é reiniciado. <br><br>

        O projeto está dividido em duas pastas principais:<br><br>

        projetoCatalogoV2/<br>
        ├── frontend/<br>
        └── backend/<br><br>

        Essa organização permite executar as duas aplicações separadamente, mantendo cada camada com suas próprias dependências e responsabilidades. <br><br>

        No Back-end, continuamos utilizando Node.js e Express. O servidor é executado na porta 3000 e utiliza express.json() para permitir o recebimento de dados em formato JSON enviados pelo Front-end.<br><br>

        Também mantivemos a rota principal:<br><br>

        /api/produtos<br><br>

        Essa rota é encaminhada para o módulo produtoRoutes, mantendo a organização do projeto em rotas, controllers e camada de dados. <br><br>

        No Front-end, utilizamos React e começamos a trabalhar de maneira mais completa com a comunicação com a API.<br><br>

        No App.jsx foram utilizados os hooks:<br><br>

        - useState;<br>
        - useEffect.<br><br>

        O useState é utilizado para controlar diferentes informações da aplicação, como:<br><br>
        - produtos;<br>
        - mensagem;<br>
        - busca.<br><br>

        Já o useEffect é utilizado para executar a função carregarProdutos() quando a aplicação é carregada. <br><br>

        A função carregarProdutos() utiliza fetch() para realizar uma requisição GET para:<br><br>

        /api/produtos<br><br>

        Depois da resposta do Back-end, os dados são convertidos para JSON através de:<br><br>

        resposta.json()<br><br>

        e armazenados no estado produtos utilizando setProdutos().<br><br>

        Com isso, os produtos que estão no Back-end passam a ser exibidos pelo Front-end.<br><br>

        Também trabalhamos com o cadastro de produtos através de uma requisição POST.<br><br>

        A função cadastrarProduto() utiliza:<br><br>

        fetch("/api/produtos", {<br>
            method: "POST",<br>
            headers: {<br>
                "Content-Type": "application/json"<br>
            },<br>
            body: JSON.stringify(produto)<br>
        })<br><br>

        Nesse processo, o objeto JavaScript contendo os dados do produto é convertido para JSON utilizando JSON.stringify() e enviado para a API.<br><br>

        Caso a resposta não seja bem-sucedida, verificamos:<br><br>

        resposta.ok<br><br>

        e exibimos a mensagem de erro retornada pelo Back-end.<br><br>

        Quando o cadastro é realizado corretamente, o novo produto retornado pela API é adicionado ao estado da aplicação através de:<br><br>

        setProdutos((produtosAtuais) => [...produtosAtuais, novoProduto])<br><br>

        Dessa forma, a tela é atualizada imediatamente sem precisar recarregar a página. <br><br>

        Também foi implementado um contador de produtos utilizando:<br><br>

        produtos.length<br><br>

        Esse contador é exibido na interface e acompanha automaticamente a quantidade atual de itens presentes no estado.<br><br>

        Outra funcionalidade implementada foi a busca de produtos.<br><br>

        Criamos o estado busca e utilizamos:<br><br>

        produtos.filter()<br><br>

        para gerar uma nova lista contendo apenas os produtos cujo nome corresponde ao texto pesquisado.<br><br>

        A comparação utiliza:<br><br>

        produto.nome.toLowerCase().includes(busca.toLowerCase())<br><br>

        Com isso, a pesquisa não diferencia letras maiúsculas e minúsculas.<br><br>

        A lista filtrada é enviada para o componente ListaProdutos através de props.<br><br>

        Também evoluímos a estrutura de componentes do Front-end. Atualmente existem componentes separados para:<br><br>

        - Header;<br>
        - FormProduto;<br>
        - ListaProdutos;<br>
        - Produto;<br>
        - Footer.<br><br>

        Essa separação melhora a organização do código e reforça o conceito de componentização do React.<br><br>

        No formulário de produtos, continuamos utilizando useState para controlar os campos nome, descrição e preço.<br><br>

        Também adicionamos um estado chamado erro, responsável por armazenar mensagens de validação.<br><br>

        Antes de cadastrar um produto, verificamos se o nome foi preenchido:<br><br>

        if (!nome.trim())<br><br>

        Caso contrário, é exibida a mensagem:<br><br>

        "Digite o nome do produto."<br><br>

        Também verificamos se o preço foi preenchido e se é maior que zero:<br><br>

        if (!preco || Number(preco) <= 0)<br><br>

        Caso a condição seja verdadeira, o usuário recebe a mensagem:<br><br>

        "O preço deve ser maior que zero."<br><br>

        Assim, o formulário passou a possuir validação antes de enviar os dados para a API. <br><br>

        Depois que o produto é cadastrado, os campos são limpos utilizando:<br><br>

        setNome("");<br>
        setDescricao("");<br>
        setPreco("");<br><br>

        Além disso, as mensagens de erro são exibidas de maneira condicional dentro do JSX.<br><br>

        Outro ponto importante foi a integração através do proxy do Vite.<br><br>

        Quando o Front-end realiza uma requisição para:<br><br>

        /api/produtos<br><br>

        o Vite encaminha essa requisição para:<br><br>

        http://localhost:3000/api/produtos<br><br>

        Isso permite que o Front-end se comunique com o servidor Express durante o desenvolvimento sem precisar alterar cada chamada para utilizar diretamente o endereço completo do Back-end. <br><br>

        O fluxo da aplicação ficou semelhante a:<br><br>

        Usuário<br>
        ↓<br>
        React<br>
        ↓<br>
        Evento ou carregamento da página<br>
        ↓<br>
        fetch()<br>
        ↓<br>
        API /api/produtos<br>
        ↓<br>
        Node.js + Express<br>
        ↓<br>
        Processamento<br>
        ↓<br>
        Resposta JSON<br>
        ↓<br>
        React atualiza o estado<br>
        ↓<br>
        Interface é renderizada novamente<br><br>

        Com essa aula, reforçamos principalmente a comunicação real entre Front-end e Back-end, indo além de projetos separados e trabalhando com uma aplicação integrada.<br><br>

        Conceitos trabalhados:<br><br>
        - desenvolvimento Full Stack;<br>
        - React;<br>
        - Node.js;<br>
        - Express;<br>
        - API REST;<br>
        - integração Front-end e Back-end;<br>
        - useState;<br>
        - useEffect;<br>
        - fetch();<br>
        - async/await;<br>
        - GET;<br>
        - POST;<br>
        - JSON;<br>
        - JSON.stringify();<br>
        - resposta.json();<br>
        - resposta.ok;<br>
        - estado;<br>
        - atualização dinâmica da interface;<br>
        - arrays;<br>
        - spread operator;<br>
        - filter();<br>
        - includes();<br>
        - toLowerCase();<br>
        - busca de produtos;<br>
        - contador de produtos;<br>
        - validação de formulário;<br>
        - mensagens de erro;<br>
        - props;<br>
        - componentes;<br>
        - Header;<br>
        - Footer;<br>
        - FormProduto;<br>
        - ListaProdutos;<br>
        - proxy do Vite;<br>
        - separação de responsabilidades;<br>
        - dados temporários em memória.<br><br>
        
        
        <a href="https://github.com/Luanlhp777/projetoCatalogoV2" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
(7, 'Projeto Integrado - Catálogo de Produtos v3', DATE '2026-08-21', $aula$ Na aula de hoje demos continuidade ao Projeto Catálogo de Produtos, trabalhando na Parte 3 da aplicação Full Stack e completando as operações de alteração e exclusão de produtos tanto no Back-end quanto no Front-end.<br><br>

        Com essa evolução, o projeto passou a trabalhar com as quatro operações principais de um CRUD:<br><br>

        CREATE → POST<br>
        READ → GET<br>
        UPDATE → PUT<br>
        DELETE → DELETE<br><br>

        No Back-end, mantivemos as funções já existentes para listar e cadastrar produtos e criamos a função alterarProduto(). Nessa operação, o ID do produto é recebido pela URL através de req.params.id.<br><br>

        Depois, utilizamos find() para localizar o produto correspondente dentro do vetor.<br><br>

        Caso o produto não seja encontrado, o servidor retorna status HTTP 404.<br><br>

        Se o produto existir, os dados de nome, descrição e preço são atualizados, mantendo também as validações já existentes para nome e preço.<br><br>

        Também criamos a função excluirProduto().<br><br>

        Para excluir um produto, utilizamos findIndex() para encontrar sua posição dentro do vetor e depois splice() para removê-lo.<br><br>

        As novas funções alterarProduto() e excluirProduto() também foram adicionadas ao module.exports para que possam ser utilizadas pelas rotas da aplicação. <br><br>

        No arquivo produtoRoutes.js, mantivemos as rotas:<br><br>

        GET /<br>
        POST /<br><br>

        e adicionamos:<br><br>

        PUT /:id<br>
        DELETE /:id<br><br>

        A rota PUT é utilizada para atualizar um produto existente, enquanto DELETE é utilizada para excluir um produto.<br><br>

        No Front-end, criamos o estado produtoEmEdicao, responsável por armazenar o produto selecionado pelo usuário para alteração.<br><br>

        Também foi criada uma função alterarProduto(), que envia os novos dados para o Back-end utilizando fetch() com o método PUT.<br><br>

        O ID do produto é incluído na URL da API.<br><br>

        Depois que o Back-end retorna o produto atualizado, utilizamos map() para percorrer o estado atual e substituir somente o produto que foi alterado.<br><br>

        Também foi criada a função excluirProduto(), que utiliza fetch() com o método DELETE.<br><br>

        Após a exclusão ser confirmada pelo Back-end, utilizamos filter() para gerar uma nova lista sem o produto removido.<br><br>

        Caso o produto excluído esteja sendo editado naquele momento, o estado produtoEmEdicao também é limpo.<br><br>

        O componente FormProduto passou a receber novas props relacionadas à edição.<br><br>

        Foi adicionada a prop produtoEmEdicao e a função aoAlterar.<br><br>

        Também utilizamos useEffect() para detectar quando um produto é selecionado para edição e preencher automaticamente os campos do formulário com seus dados.<br><br>

        Com isso, o mesmo formulário passou a funcionar de duas formas:<br><br>

        - cadastro de novo produto;<br>
        - alteração de produto existente.<br><br>

        Também foi criada uma opção para cancelar a edição e limpar novamente o formulário.<br><br>

        O texto do botão também muda dependendo do modo atual da aplicação.<br><br>

        As validações de nome e preço continuaram sendo utilizadas normalmente.<br><br>

        O componente ListaProdutos também foi atualizado para receber as funções aoEditar e aoExcluir.<br><br>

        Essas funções são repassadas para cada componente Produto.<br><br>

        No componente Produto foram adicionados dois novos botões:<br><br>

        - Editar;<br>
        - Excluir.<br><br>

        O botão Editar envia o produto selecionado para o formulário.<br><br>

        O botão Excluir envia o ID do produto para a função responsável pela remoção.<br><br>

        Também foram adicionados novos estilos no CSS para os botões de ação e para o modo de edição do formulário, mantendo o tema visual e a responsividade da aplicação.<br><br>

        Ao final da aula, o sistema passou a permitir:<br><br>

        - listar produtos;<br>
        - cadastrar produtos;<br>
        - buscar produtos;<br>
        - validar o formulário;<br>
        - alterar produtos;<br>
        - excluir produtos.<br><br>

        O fluxo de edição ficou:<br><br>

        Usuário<br>
        → escolhe um produto<br>
        → clica em Editar<br>
        → produto é armazenado em produtoEmEdicao<br>
        → formulário é preenchido<br>
        → usuário altera os dados<br>
        → fetch() com PUT<br>
        → Back-end atualiza o produto<br>
        → resposta retorna ao React<br>
        → map() atualiza o estado<br>
        → interface é atualizada<br><br>

        Já a exclusão funciona assim:<br><br>

        Usuário<br>
        → clica em Excluir<br>
        → fetch() com DELETE<br>
        → Back-end remove o produto<br>
        → Front-end recebe a confirmação<br>
        → filter() remove o item do estado<br>
        → lista é atualizada<br><br>

        Com essa etapa, o Projeto Catálogo de Produtos passou a possuir um CRUD completo integrado entre React, Node.js e Express.<br><br>

        Os dados ainda continuam armazenados apenas em memória, portanto são perdidos quando o servidor é reiniciado. A persistência definitiva ainda será trabalhada em uma etapa posterior. <br><br>

        Conceitos trabalhados:<br><br>
        - CRUD;<br>
        - CREATE;<br>
        - READ;<br>
        - UPDATE;<br>
        - DELETE;<br>
        - React;<br>
        - Node.js;<br>
        - Express;<br>
        - API REST;<br>
        - GET;<br>
        - POST;<br>
        - PUT;<br>
        - DELETE;<br>
        - req.params.id;<br>
        - find();<br>
        - findIndex();<br>
        - splice();<br>
        - map();<br>
        - filter();<br>
        - fetch();<br>
        - useState;<br>
        - useEffect;<br>
        - props;<br>
        - estado de edição;<br>
        - alteração de dados;<br>
        - exclusão de dados;<br>
        - status HTTP 404;<br>
        - atualização dinâmica da interface;<br>
        - integração Front-end e Back-end;<br>
        - dados temporários em memória.<br><br>
        
        <a href="https://github.com/Luanlhp777/projetoCatalogoV3" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
(7, 'React com JSON + Server', DATE '2026-08-26', $aula$ Na aula de hoje trabalhamos com React integrado ao JSON Server, com o objetivo de praticar o consumo de APIs REST sem depender de um Back-end real já pronto.<br><br>

        O projeto utiliza um arquivo chamado db.json como fonte de dados, e o JSON Server transforma esse arquivo em uma API REST simulada. Dessa forma, foi possível desenvolver e testar o Front-end de maneira independente, mantendo uma estrutura parecida com a utilizada em aplicações reais. <br><br>

        As principais tecnologias utilizadas foram:<br><br>

        React | JavaScript | Vite | JSON Server | Fetch API | Node.js | npm | Git | GitHub<br><br>

        O JSON Server foi utilizado como Back-end simulado.<br><br>

        Para iniciar o servidor, utilizamos:<br><br>

        npm run server<br><br>

        A API fica disponível em:<br><br>

        http://localhost:3001<br><br>

        e o endpoint utilizado para trabalhar com as tarefas é:<br><br>

        http://localhost:3001/tarefas<br><br>

        Na primeira etapa da aula, o foco foi o consumo de dados utilizando o método HTTP GET.<br><br>

        A aplicação realiza uma requisição para:<br><br>

        GET /tarefas<br><br>

        e o JSON Server retorna os dados existentes no arquivo db.json em formato JSON.<br><br>

        O fluxo funciona da seguinte forma:<br><br>

        React<br>
        ↓<br>
        tarefaService.js<br>
        ↓<br>
        fetch()<br>
        ↓<br>
        GET /tarefas<br>
        ↓<br>
        JSON Server<br>
        ↓<br>
        db.json<br>
        ↓<br>
        Resposta JSON<br>
        ↓<br>
        React<br>
        ↓<br>
        Interface atualizada<br><br>

        Para realizar as requisições utilizamos a Fetch API através de:<br><br>

        fetch()<br><br>

        Como a comunicação com a API não acontece de forma instantânea, também trabalhamos com programação assíncrona utilizando:<br><br>

        async<br>
        await<br><br>

        Outro conceito importante foi o useState().<br><br>

        O useState() é utilizado para armazenar os dados dentro do componente React.<br><br>

        Um exemplo conceitual é:<br><br>

        const [tarefas, setTarefas] = useState([]);<br><br>

        Inicialmente, tarefas possui um array vazio.<br><br>

        Depois que os dados chegam da API, setTarefas() atualiza o estado e o React renderiza novamente a interface com as informações recebidas.<br><br>

        Também utilizamos useEffect().<br><br>

        O useEffect() permite executar determinada ação quando o componente é carregado.<br><br>

        Nesse projeto, ele é utilizado para buscar as tarefas automaticamente quando a aplicação inicia.<br><br>

        O fluxo é:<br><br>

        Componente carregado<br>
                ↓<br>
        useEffect()<br>
                ↓<br>
        Service<br>
                ↓<br>
        GET /tarefas<br>
                ↓<br>
        JSON Server<br>
                ↓<br>
        Dados recebidos<br>
                ↓<br>
        Estado atualizado<br>
                ↓<br>
        Lista renderizada<br><br>

        Um dos principais conceitos trabalhados foi a criação de uma camada de Service.<br><br>

        Foi utilizado um arquivo como:<br><br>

        tarefaService.js<br><br>

        para concentrar a comunicação com a API.<br><br>

        Assim, em vez de colocar todas as chamadas fetch() diretamente dentro dos componentes, utilizamos a organização:<br><br>

        Componentes React<br>
            ↓<br>
        Service<br>
            ↓<br>
        API<br><br>

        Essa separação melhora a organização do projeto e reduz o acoplamento entre a interface e a fonte dos dados.<br><br>

        Na segunda etapa, o projeto evoluiu para trabalhar com operações de CRUD.<br><br>

        Foram utilizados os métodos:<br><br>

        GET | POST | PATCH | DELETE<br><br>

        As rotas trabalhadas foram:<br><br>

        GET /tarefas<br>
        → listar tarefas<br><br>

        POST /tarefas<br>
        → criar uma nova tarefa<br><br>

        PATCH /tarefas/:id<br>
        → atualizar parcialmente uma tarefa<br><br>

        DELETE /tarefas/:id<br>
        → excluir uma tarefa<br><br>

        Na operação CREATE, utilizamos:<br><br>

        POST /tarefas<br><br>

        O React envia os dados da nova tarefa para o JSON Server e o novo objeto é registrado no arquivo db.json.<br><br>

        Na operação READ, utilizamos:<br><br>

        GET /tarefas<br><br>

        para buscar todas as tarefas cadastradas.<br><br>

        Na operação UPDATE, utilizamos PATCH:<br><br>

        PATCH /tarefas/:id<br><br>

        O PATCH permite alterar apenas alguns campos de um objeto, sem precisar substituir todo o registro.<br><br>

        Na operação DELETE, utilizamos:<br><br>

        DELETE /tarefas/:id<br><br>

        para remover a tarefa correspondente da base simulada.<br><br>

        As operações ficaram organizadas da seguinte maneira:<br><br>

        CREATE → POST<br>
        READ   → GET<br>
        UPDATE → PATCH<br>
        DELETE → DELETE<br><br>

        Outro ponto importante da aula foi compreender a independência entre Front-end e Back-end.<br><br>

        Durante o desenvolvimento, utilizamos:<br><br>

        React<br>
        ↓<br>
        Service<br>
        ↓<br>
        JSON Server<br><br>

        Porém, em uma aplicação real, essa estrutura poderia posteriormente ser substituída por:<br><br>

        React<br>
        ↓<br>
        Service<br>
        ↓<br>
        Back-end real<br>
        ↓<br>
        Banco de Dados<br><br>

        A principal vantagem é que os componentes React não precisam saber exatamente como o Back-end está implementado.<br><br>

        Se futuramente o JSON Server for substituído por uma API desenvolvida em Node.js, por exemplo, grande parte das alterações pode ficar concentrada dentro do Service.<br><br>

        Com isso, a arquitetura fica semelhante a:<br><br>

        Usuário<br>
        ↓<br>
        React<br>
        ↓<br>
        Evento<br>
        ↓<br>
        Service<br>
        ↓<br>
        Fetch API<br>
        ↓<br>
        JSON Server<br>
        ↓<br>
        db.json<br>
        ↓<br>
        Resposta JSON<br>
        ↓<br>
        Atualização do estado<br>
        ↓<br>
        Interface atualizada<br><br>

        Também foi necessário executar duas aplicações separadamente durante o desenvolvimento.<br><br>

        Em um terminal:<br><br>

        npm run server<br><br>

        para iniciar o JSON Server.<br><br>

        Em outro terminal:<br><br>

        npm run dev<br><br>

        para iniciar a aplicação React através do Vite.<br><br>

        Com essa aula, praticamos como consumir e manipular dados de uma API no React, utilizando uma estrutura que se aproxima de aplicações Front-end reais.<br><br>

        Conceitos trabalhados:<br><br>
        - React;<br>
        - JavaScript;<br>
        - Vite;<br>
        - JSON Server;<br>
        - API REST;<br>
        - JSON;<br>
        - db.json;<br>
        - dados mockados;<br>
        - Fetch API;<br>
        - fetch();<br>
        - async/await;<br>
        - useState();<br>
        - useEffect();<br>
        - gerenciamento de estado;<br>
        - renderização de listas;<br>
        - camada Service;<br>
        - separação de responsabilidades;<br>
        - integração Front-end e API;<br>
        - métodos HTTP;<br>
        - GET;<br>
        - POST;<br>
        - PATCH;<br>
        - DELETE;<br>
        - CRUD;<br>
        - endpoints;<br>
        - programação assíncrona;<br>
        - independência entre Front-end e Back-end.<br><br>
        
        <a href="https://github.com/Luanlhp777/reactComJSONServer" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
(7, 'Contrato de API', DATE '2026-09-02', $aula$ Na aula de hoje trabalhamos com o conceito de Contrato de API, desenvolvendo uma API REST de produtos utilizando Node.js, Express e MySQL. O objetivo principal foi entender como uma aplicação define regras claras de comunicação entre cliente, servidor e banco de dados. <br><br>

    O projeto implementa um CRUD completo de produtos e utiliza Stored Procedures no MySQL para executar as operações no banco de dados.<br><br>

    As principais tecnologias utilizadas foram:<br><br>

    - Node.js;<br>
    - Express;<br>
    - JavaScript;<br>
    - MySQL;<br>
    - mysql2;<br>
    - SQL;<br>
    - JSON;<br>
    - Git;<br>
    - GitHub.<br><br>

    A arquitetura trabalhada ficou:<br><br>

    Cliente<br>
    ↓<br>
    Requisição HTTP<br>
    ↓<br>
    Express<br>
    ↓<br>
    Rota da API<br>
    ↓<br>
    mysql2<br>
    ↓<br>
    Stored Procedure<br>
    ↓<br>
    MySQL<br>
    ↓<br>
    Resposta JSON<br><br>

    No banco de dados foi criado:<br><br>

    aula_crud<br><br>

    Dentro dele foi criada a tabela:<br><br>

    produtos<br><br>

    com os campos:<br><br>

    id<br>
    nome<br>
    preco<br><br>

    O campo id utiliza AUTO_INCREMENT e é a chave primária. O nome é VARCHAR(100) e o preço utiliza DECIMAL(10,2). <br><br>

    Um conceito importante da aula foi o uso de Stored Procedures.<br><br>

    Foram criadas quatro procedures:<br><br>

    sp_listar_produtos<br>
    sp_cadastrar_produto<br>
    sp_atualizar_produto<br>
    sp_excluir_produto<br><br>

    Cada uma ficou responsável por uma operação específica do CRUD.<br><br>

    Para listar os produtos foi criada:<br><br>

    sp_listar_produtos()<br><br>

    Ela executa um SELECT na tabela produtos e retorna:<br><br>

    id<br>
    nome<br>
    preco<br><br>

    ordenados pelo id.<br><br>

    Para cadastrar um produto foi criada:<br><br>

    sp_cadastrar_produto(?, ?)<br><br>

    Ela recebe:<br><br>

    nome<br>
    preco<br><br>

    e executa um INSERT na tabela.<br><br>

    Depois do cadastro, utilizamos:<br><br>

    LAST_INSERT_ID()<br><br>

    para retornar o ID gerado automaticamente pelo MySQL.<br><br>

    Para atualizar um produto foi criada:<br><br>

    sp_atualizar_produto(?, ?, ?)<br><br>

    Ela recebe:<br><br>

    id<br>
    nome<br>
    preco<br><br>

    e executa um UPDATE no registro correspondente.<br><br>

    Depois utilizamos:<br><br>

    ROW_COUNT()<br><br>

    para descobrir quantas linhas foram afetadas pela operação.<br><br>

    Essa informação permite verificar se o produto realmente existia.<br><br>

    Também criamos:<br><br>

    sp_excluir_produto(?)<br><br>

    que recebe o ID e executa um DELETE.<br><br>

    Novamente utilizamos:<br><br>

    ROW_COUNT()<br><br>

    para verificar se algum produto foi realmente removido.<br><br>

    Na parte do Back-end, o arquivo app.js utiliza:<br><br>

    const express = require('express');<br>
    const mysql = require('mysql2');<br><br>

    O Express é responsável pelo servidor e pelas rotas HTTP.<br><br>

    Já o mysql2 é responsável pela comunicação entre o Node.js e o banco MySQL. <br><br>

    Também utilizamos o middleware:<br><br>

    app.use(express.json());<br><br>

    Esse middleware permite que a API receba dados JSON através do corpo das requisições.<br><br>

    A conexão com o banco foi realizada utilizando:<br><br>

    mysql.createConnection()<br><br>

    com as informações de:<br><br>

    host<br>
    user<br>
    password<br>
    port<br>
    database<br><br>

    No projeto, a API trabalha com o banco:<br><br>

    aula_crud<br><br>

    Depois da conexão, utilizamos:<br><br>

    conexao.connect()<br><br>

    para verificar se o Node.js conseguiu acessar corretamente o MySQL.<br><br>

    As rotas da API ficaram definidas como:<br><br>

    GET /produtos<br>
    → listar produtos<br><br>

    POST /produtos<br>
    → cadastrar produto<br><br>

    PUT /produtos/:id<br>
    → atualizar produto<br><br>

    DELETE /produtos/:id<br>
    → excluir produto<br><br>

    Essas operações representam o CRUD:<br><br>

    CREATE → POST<br>
    READ   → GET<br>
    UPDATE → PUT<br>
    DELETE → DELETE<br><br>

    Na rota GET:<br><br>

    GET /produtos<br><br>

    a aplicação executa:<br><br>

    CALL sp_listar_produtos()<br><br>

    Depois, os produtos retornados pelo MySQL são enviados para o cliente em formato JSON.<br><br>

    Em caso de sucesso, utilizamos:<br><br>

    200 OK<br><br>

    Na rota POST:<br><br>

    POST /produtos<br><br>

    os dados são recebidos através de:<br><br>

    req.body<br><br>

    Utilizamos:<br><br>

    const { nome, preco } = req.body;<br><br>

    Depois a API executa:<br><br>

    CALL sp_cadastrar_produto(?, ?)<br><br>

    passando nome e preço como parâmetros.<br><br>

    Quando o cadastro é realizado corretamente, retornamos:<br><br>

    201 Created<br><br>

    junto com uma resposta contendo a mensagem de sucesso e o produto criado.<br><br>

    Um exemplo de entrada é:<br><br>

    {<br>
    "nome": "Notebook",<br>
    "preco": 3500<br>
    }<br><br>

    Na atualização utilizamos:<br><br>

    PUT /produtos/:id<br><br>

    O ID é obtido através de:<br><br>

    req.params.id<br><br>

    Já os novos valores de nome e preço vêm através de:<br><br>

    req.body<br><br>

    Depois executamos:<br><br>

    CALL sp_atualizar_produto(?, ?, ?)<br><br>

    passando:<br><br>

    id<br>
    nome<br>
    preco<br><br>

    A Stored Procedure retorna linhasAfetadas.<br><br>

    Quando:<br><br>

    linhasAfetadas === 0<br><br>

    a API retorna:<br><br>

    404 Not Found<br><br>

    indicando que o produto não foi localizado.<br><br>

    Caso o registro seja atualizado corretamente, retornamos:<br><br>

    200 OK<br><br>

    Na exclusão utilizamos:<br><br>

    DELETE /produtos/:id<br><br>

    O ID novamente é obtido pela URL através de:<br><br>

    req.params.id<br><br>

    Depois executamos:<br><br>

    CALL sp_excluir_produto(?)<br><br>

    Caso ROW_COUNT() retorne zero, significa que nenhum produto foi encontrado e a API responde:<br><br>

    404 Not Found<br><br>

    Caso a exclusão seja realizada, retornamos:<br><br>

    200 OK<br><br>

    com uma mensagem informando que o produto foi excluído com sucesso.<br><br>

    Também trabalhamos com tratamento de erros.<br><br>

    Nas operações de banco, caso aconteça algum erro interno, a API utiliza:<br><br>

    500 Internal Server Error<br><br>

    Os principais códigos HTTP utilizados foram:<br><br>

    200 → operação realizada com sucesso<br>
    201 → recurso criado<br>
    404 → produto não encontrado<br>
    500 → erro interno do servidor<br><br>

    Um dos conceitos centrais da aula foi justamente o Contrato de API.<br><br>

    O contrato define previamente como o cliente deve conversar com o servidor.<br><br>

    Por exemplo:<br><br>

    POST /produtos<br><br>

    Entrada esperada:<br><br>

    {<br>
    "nome": "Mouse",<br>
    "preco": 89.90<br>
    }<br><br>

    Saída esperada:<br><br>

    {<br>
    "mensagem": "Produto cadastrado com sucesso",<br>
    "produto": {<br>
        "id": 1,<br>
        "nome": "Mouse",<br>
        "preco": 89.9<br>
    }<br>
    }<br><br>

    Isso permite que diferentes partes do sistema saibam exatamente:<br><br>

    - qual endpoint utilizar;<br>
    - qual método HTTP utilizar;<br>
    - quais dados enviar;<br>
    - quais dados receber;<br>
    - quais códigos HTTP esperar.<br><br>

    Dessa forma, Front-end e Back-end podem ser desenvolvidos de maneira mais organizada seguindo uma estrutura de comunicação previamente definida.<br><br>

    O fluxo completo da aplicação ficou:<br><br>

    Cliente<br>
    ↓<br>
    Método HTTP<br>
    ↓<br>
    Endpoint<br>
    ↓<br>
    Express<br>
    ↓<br>
    req.body / req.params<br>
    ↓<br>
    mysql2<br>
    ↓<br>
    Stored Procedure<br>
    ↓<br>
    MySQL<br>
    ↓<br>
    Resultado<br>
    ↓<br>
    Código HTTP<br>
    ↓<br>
    Resposta JSON<br>
    ↓<br>
    Cliente<br><br>

    Com essa aula, avançamos na integração entre Back-end e banco de dados, deixando de trabalhar somente com dados em memória ou arquivos JSON e passando a utilizar um banco MySQL com Stored Procedures.<br><br>

    Conceitos trabalhados:<br><br>
    - API REST;<br>
    - contrato de API;<br>
    - Node.js;<br>
    - Express;<br>
    - MySQL;<br>
    - mysql2;<br>
    - SQL;<br>
    - banco de dados relacional;<br>
    - tabela;<br>
    - chave primária;<br>
    - AUTO_INCREMENT;<br>
    - Stored Procedures;<br>
    - CRUD;<br>
    - GET;<br>
    - POST;<br>
    - PUT;<br>
    - DELETE;<br>
    - endpoints;<br>
    - rotas;<br>
    - req.body;<br>
    - req.params;<br>
    - JSON;<br>
    - express.json();<br>
    - mysql.createConnection();<br>
    - conexao.query();<br>
    - callbacks;<br>
    - parâmetros SQL;<br>
    - LAST_INSERT_ID();<br>
    - ROW_COUNT();<br>
    - INSERT;<br>
    - SELECT;<br>
    - UPDATE;<br>
    - DELETE;<br>
    - status 200;<br>
    - status 201;<br>
    - status 404;<br>
    - status 500;<br>
    - tratamento de erros;<br>
    - integração entre Node.js e MySQL;<br>
    - comunicação entre cliente, API e banco de dados.<br><br>
        
    <a href="https://github.com/Luanlhp777/contratoDeAPI" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
(7, 'Back-end do Projeto Consulta CEP', DATE '2026-09-09', $aula$ Na aula de Desenvolvimento de Sistemas trabalhamos especificamente a parte de Back-end do projeto de consulta de CEP. O objetivo foi criar uma API simples com Node.js e Express capaz de receber um CEP pela URL, procurar esse valor em uma base local de dados e devolver o endereço correspondente em formato JSON.<br><br>

        Nesta aula vamos considerar somente o Back-end. A parte de Front-end em React será registrada separadamente na aula de Desenvolvimento Web.<br><br>

        No repositório, o Back-end está organizado dentro da pasta:<br><br>

        API CEP/<br><br>

        Nessa estrutura temos principalmente:<br><br>

        - server.js;<br>
        - package.json;<br>
        - package-lock.json;<br>
        - pasta data/;<br>
        - arquivo ceps.json.<br><br>

        O arquivo principal da aplicação é:<br><br>

        API CEP/server.js<br><br>

        Nele utilizamos três módulos:<br><br>

        express<br>
        cors<br>
        fs<br><br>

        O Express foi utilizado para criar o servidor e definir a rota da API.<br><br>

        O CORS foi habilitado para permitir que outra aplicação, como o Front-end em React, consiga acessar essa API mesmo estando executando em outra porta.<br><br>

        O módulo fs do Node.js foi utilizado para ler o arquivo JSON que funciona como nossa base de dados. <br><br>

        O servidor foi configurado para funcionar na porta:<br><br>

        3001<br><br>

        Assim, quando executado, fica disponível em:<br><br>

        http://localhost:3001<br><br>

        A base de dados utilizada nesta etapa não é um banco MySQL ou MongoDB. Os CEPs estão armazenados localmente no arquivo:<br><br>

        data/ceps.json<br><br>

        Esse arquivo contém objetos com informações como:<br><br>

        - cep;<br>
        - logradouro;<br>
        - bairro;<br>
        - localidade;<br>
        - uf;<br>
        - ddd.<br><br>

        Entre os exemplos cadastrados estão endereços de São Paulo, Rio de Janeiro e Belo Horizonte. <br><br>

        Para carregar esses dados no Back-end, utilizamos:<br><br>

        fs.readFileSync("./data/ceps.json", "utf-8")<br><br>

        O fs.readFileSync() lê o conteúdo do arquivo.<br><br>

        Como o conteúdo é originalmente texto no formato JSON, utilizamos:<br><br>

        JSON.parse()<br><br>

        para transformar esse texto em um array de objetos JavaScript.<br><br>

        O resultado é armazenado na variável:<br><br>

        ceps<br><br>

        A partir daí, o servidor consegue pesquisar os endereços existentes nesse array.<br><br>

        A principal rota criada na aula foi:<br><br>

        GET /cep/:cep<br><br>

        O :cep representa um parâmetro dinâmico da URL.<br><br>

        Por exemplo:<br><br>

        GET /cep/01001000<br><br>

        Nesse caso, o valor 01001000 é recebido pelo servidor através de:<br><br>

        req.params.cep<br><br>

        Esse conceito permite criar uma única rota capaz de pesquisar diferentes CEPs.<br><br>

        Antes de realizar a pesquisa, o CEP recebido passa por um tratamento:<br><br>

        req.params.cep.replace(/\D /g, "")<br><br>

        Essa expressão remove todos os caracteres que não sejam números.<br><br>

        Assim, caso o valor venha com símbolos de formatação, o Back-end trabalha apenas com os dígitos do CEP.<br><br>

        Depois do tratamento, utilizamos:<br><br>

        find()<br><br>

        para procurar o endereço dentro do array de CEPs.<br><br>

        A lógica utilizada é:<br><br>

        ceps.find(c => c.cep === cepBuscado)<br><br>

        O find() percorre os registros até encontrar aquele cujo campo cep seja igual ao valor informado na URL.<br><br>

        Quando o CEP é encontrado, a API devolve o objeto correspondente através de:<br><br>

        res.json(endereco)<br><br>

        A resposta segue o formato JSON.<br><br>

        Um exemplo conceitual de resposta seria:<br><br>

        {<br>
        "cep": "01001000",<br>
        "logradouro": "Praça da Sé",<br>
        "bairro": "Sé",<br>
        "localidade": "São Paulo",<br>
        "uf": "SP",<br>
        "ddd": "11"<br>
        }<br><br>

        Com isso, o Back-end funciona como intermediário entre quem faz a requisição e os dados armazenados no arquivo.<br><br>

        Também trabalhamos com tratamento para CEP inexistente.<br><br>

        Caso o find() não encontre nenhum registro, endereco não possuirá um endereço válido.<br><br>

        Nesse caso utilizamos:<br><br>

        if (!endereco)<br><br>

        e retornamos:<br><br>

        404 Not Found<br><br>

        com uma resposta JSON:<br><br>

        {<br>
        "erro": true,<br>
        "mensagem": "CEP não encontrado."<br>
        }<br><br>

        Isso mostra a importância de uma API não retornar apenas os dados, mas também informar corretamente quando um recurso não existe.<br><br>

        O fluxo da busca de CEP ficou:<br><br>

        Cliente<br>
        ↓<br>
        GET /cep/:cep<br>
        ↓<br>
        Express<br>
        ↓<br>
        req.params.cep<br>
        ↓<br>
        Tratamento do CEP<br>
        ↓<br>
        find()<br>
        ↓<br>
        Array carregado do ceps.json<br>
        ↓<br>
        CEP encontrado?<br>
        ↓<br>
        SIM → res.json(endereco)<br>
        NÃO → 404 Not Found<br><br>

        O fluxo completo do Back-end pode ser representado assim:<br><br>

        ceps.json<br>
        ↓<br>
        fs.readFileSync()<br>
        ↓<br>
        JSON.parse()<br>
        ↓<br>
        Array de CEPs<br>
        ↓<br>
        Servidor Express<br>
        ↓<br>
        GET /cep/:cep<br>
        ↓<br>
        req.params<br>
        ↓<br>
        replace()<br>
        ↓<br>
        find()<br>
        ↓<br>
        Resposta JSON<br><br>

        Outro conceito importante da aula foi perceber que a aplicação está criando uma API própria de consulta.<br><br>

        Neste momento, o servidor não está consultando diretamente um serviço externo de CEP. Ele consulta a base local presente no arquivo ceps.json do próprio projeto.<br><br>

        Isso permite entender primeiro como funciona a estrutura de uma API, antes de acrescentar integrações externas mais complexas.<br><br>

        Também reforçamos a separação entre Back-end e Front-end.<br><br>

        Na disciplina de Desenvolvimento de Sistemas, o foco desta aula ficou no Back-end:<br><br>

        Node.js<br>
        ↓<br>
        Express<br>
        ↓<br>
        Rota<br>
        ↓<br>
        Processamento<br>
        ↓<br>
        Busca nos dados<br>
        ↓<br>
        Resposta JSON<br><br>

        Já a interface em React ficará separada na aula de Desenvolvimento Web.<br><br>

        Com essa aula, praticamos a criação de uma API simples, leitura de arquivo JSON, parâmetros de rota, busca em arrays, tratamento de dados e códigos HTTP.<br><br>

        Conceitos trabalhados:<br><br>
        - Node.js;<br>
        - Express;<br>
        - API;<br>
        - API REST;<br>
        - Back-end;<br>
        - servidor HTTP;<br>
        - CORS;<br>
        - módulo fs;<br>
        - arquivo JSON;<br>
        - fs.readFileSync();<br>
        - JSON.parse();<br>
        - arrays de objetos;<br>
        - rota GET;<br>
        - endpoint;<br>
        - parâmetro de rota;<br>
        - req.params;<br>
        - replace();<br>
        - expressão regular;<br>
        - tratamento de CEP;<br>
        - find();<br>
        - Arrow Function;<br>
        - comparação de valores;<br>
        - res.json();<br>
        - status HTTP 404;<br>
        - tratamento de erro;<br>
        - resposta JSON;<br>
        - separação entre Back-end e Front-end;<br>
        - consulta de dados por CEP.<br><br>

        <a href="https://github.com/Luanlhp777/projetoViaCep/tree/main/API%20CEP" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
(7, 'Construção do Back-end utilizando padrão MVC', DATE '2026-09-11', $aula$Na aula de hoje trabalhamos a construção do Back-end utilizando o padrão MVC com Node.js, Express e MySQL.<br><br>

        O objetivo foi organizar melhor o projeto separando as responsabilidades em:<br><br>

        Model<br>
        View<br>
        Controller<br><br>

        A estrutura principal ficou:<br><br>

        View<br>
        ↓<br>
        Controller<br>
        ↓<br>
        Model<br>
        ↓<br>
        MySQL<br><br>

        O Model ficou responsável pelo acesso ao banco de dados.<br><br>

        Arquivo:<br><br>

        models/ClienteModel.js<br><br>

        Nele foram criadas funções para:<br><br>

        - cadastrar clientes;<br>
        - listar clientes;<br>
        - atualizar clientes.<br><br>

        Para cadastrar, utilizamos:<br><br>

        INSERT INTO Cliente (nome, cpf) VALUES (?, ?)<br><br>

        A consulta de todos os clientes utiliza:<br><br>

        SELECT * FROM Cliente<br><br>

        E a atualização utiliza:<br><br>

        UPDATE Cliente<br>
        SET nome = ?, cpf = ?<br>
        WHERE id = ?<br><br>

        Também utilizamos async/await para trabalhar com as operações assíncronas do banco.<br><br>

        A conexão com MySQL ficou separada em:<br><br>

        config/db.js<br><br>

        Nesse arquivo utilizamos o pacote mysql2 e configuramos:<br><br>

        host<br>
        user<br>
        password<br>
        database<br>
        port<br><br>

        O banco utilizado é:<br><br>

        mvc<br><br>

        e a conexão é exportada utilizando:<br><br>

        connection.promise()<br><br>

        Isso permite utilizar async/await nas consultas.<br><br>

        O Controller ficou em:<br><br>

        controllers/clienteController.js<br><br>

        Ele recebe as requisições HTTP, valida os dados e chama as funções do Model.<br><br>

        No cadastro, por exemplo, recebemos:<br><br>

        nome<br>
        cpf<br><br>

        através de:<br><br>

        req.body<br><br>

        Caso algum dos campos não seja informado, o Controller retorna:<br><br>

        400 Bad Request<br><br>

        Se o cadastro for realizado corretamente, retorna:<br><br>

        201 Created<br><br>

        Também existe uma função para listar os clientes, retornando:<br><br>

        200 OK<br><br>

        e tratamento de erro utilizando:<br><br>

        500 Internal Server Error<br><br>

        A função de atualização já começou a ser estruturada no Controller, recebendo:<br><br>

        id → req.params<br>
        nome e cpf → req.body<br><br>

        mas ainda não foi concluída.<br><br>

        No arquivo app.js configuramos o servidor Express.<br><br>

        Utilizamos:<br><br>

        express.json()<br><br>

        para receber dados JSON.<br><br>

        Também utilizamos:<br><br>

        express.static()<br><br>

        para disponibilizar os arquivos da pasta public.<br><br>

        A rota implementada no servidor foi:<br><br>

        POST /api/clientes<br><br>

        Ela chama:<br><br>

        clienteController.createNewClient<br><br>

        O servidor funciona na porta:<br><br>

        3000<br><br>

        O banco de dados foi criado no arquivo banco.sql.<br><br>

        Foi criado o banco:<br><br>

        mvc<br><br>

        e a tabela:<br><br>

        cliente<br><br>

        com os campos:<br><br>

        id<br>
        nome<br>
        cpf<br><br>

        O campo id utiliza AUTO_INCREMENT e é a chave primária.<br><br>

        O fluxo do cadastro ficou:<br><br>

        Cliente<br>
        ↓<br>
        POST /api/clientes<br>
        ↓<br>
        Controller<br>
        ↓<br>
        Validação<br>
        ↓<br>
        Model<br>
        ↓<br>
        INSERT no MySQL<br>
        ↓<br>
        Resposta JSON<br>

        Com essa aula, o principal foco foi entender como organizar um Back-end utilizando MVC, evitando deixar conexão, regras, rotas e comandos SQL todos no mesmo arquivo.<br><br>

        O projeto ainda está em desenvolvimento. O cadastro já está ligado à rota, enquanto listagem, atualização e exclusão ainda fazem parte da continuação do CRUD.<br><br>

        Conceitos trabalhados:<br><br>
        - MVC;<br>
        - Node.js;<br>
        - Express;<br>
        - MySQL;<br>
        - mysql2;<br>
        - Model;<br>
        - Controller;<br>
        - View;<br>
        - API REST;<br>
        - CRUD;<br>
        - async/await;<br>
        - req.body;<br>
        - req.params;<br>
        - express.json();<br>
        - express.static();<br>
        - INSERT;<br>
        - SELECT;<br>
        - UPDATE;<br>
        - parâmetros SQL;<br>
        - status 200;<br>
        - status 201;<br>
        - status 400;<br>
        - status 500;<br>
        - separação de responsabilidades;<br>
        - integração entre Back-end e banco de dados.<br><br>

        <a href="https://github.com/Luanlhp777/baseMVC" target="_blank" class="btn-github">Ver código no Github</a>$aula$);

DO $validacao$
BEGIN
    IF (SELECT COUNT(*) FROM public.aulas WHERE id_disciplina = 7) <> 11 THEN
        RAISE EXCEPTION 'Quantidade de aulas incorreta';
    END IF;
END;
$validacao$;
COMMIT;

SELECT id_aula, id_disciplina, data_aula, titulo
FROM public.aulas WHERE id_disciplina = 7
ORDER BY data_aula, id_aula;
