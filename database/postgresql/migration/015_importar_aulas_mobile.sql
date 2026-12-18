-- 015 - Importação das aulas de Programação de Aplicativos Mobile I.
-- Origem: js/aulas/mobile.js. Executar integralmente no SQL Editor.
BEGIN;
LOCK TABLE public.aulas IN SHARE ROW EXCLUSIVE MODE;

-- Valida a disciplina e impede uma segunda importação.
DO $validacao$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM public.disciplinas WHERE id_disciplina = 8 AND id_modulo = 2 AND nome = 'Programação de Aplicativos Mobile I') THEN
        RAISE EXCEPTION 'Disciplina 8 não encontrada ou incompatível.';
    END IF;
    IF EXISTS (SELECT 1 FROM public.aulas WHERE id_disciplina = 8) THEN
        RAISE EXCEPTION 'Disciplina 8 já possui aulas.';
    END IF;
END;
$validacao$;

-- Preserva os conteúdos originais, incluindo espaços e HTML.
INSERT INTO public.aulas (id_disciplina, titulo, data_aula, conteudo)
VALUES
    (8, 'Flutter', DATE '2026-07-28', $aula$ Na aula de hoje iniciamos o desenvolvimento mobile com Flutter e Dart, criando o primeiro aplicativo da disciplina. O objetivo foi compreender a estrutura básica de um projeto Flutter e como os widgets são organizados para montar a interface da aplicação.<br><br>

        Inicialmente, importamos o pacote material.dart, que disponibiliza os componentes visuais do Material Design. Em seguida, criamos a função main(), responsável por iniciar o programa, e utilizamos runApp() para executar o widget principal da aplicação.<br><br>

        Também criamos a classe MainApp estendendo StatelessWidget. Esse tipo de widget representa uma interface sem estado mutável, ou seja, sua aparência não muda durante a execução sem que o widget seja reconstruído.<br><br>

        Dentro do método build(), utilizamos o MaterialApp como estrutura principal do aplicativo. A propriedade debugShowCheckedModeBanner foi configurada como false para remover a faixa de depuração exibida no canto da tela.<br><br>

        Na sequência, utilizamos o widget Scaffold, responsável por fornecer a estrutura visual básica da página. Dentro dele, adicionamos uma AppBar com fundo roxo, título personalizado e texto na cor branca.<br><br>

        No corpo da aplicação, utilizamos o widget Center para centralizar o conteúdo na tela. Dentro dele, inserimos um widget Text exibindo a mensagem “Hello World!”. O texto recebeu personalizações por meio de TextStyle, como:<br>
        - tamanho da fonte;<br>
        - cor personalizada com Color.fromARGB();<br>
        - família da fonte;<br>
        - texto em negrito.<br><br>

        A aula reforçou que, no Flutter, praticamente todos os elementos da interface são widgets e podem ser combinados em uma árvore hierárquica. Também observamos a importância da indentação e da organização dos parênteses para representar corretamente a estrutura dos componentes.<br><br>

        Além da criação do aplicativo, o projeto completo foi organizado e enviado ao GitHub, incluindo os arquivos e pastas gerados pelo Flutter, permitindo que o projeto possa ser clonado e executado corretamente em outros ambientes.<br><br>

        Conceitos trabalhados:<br>
        - Flutter e Dart;<br>
        - função main();<br>
        - runApp();<br>
        - StatelessWidget;<br>
        - método build();<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - Center;<br>
        - Text e TextStyle;<br>
        - propriedades de cor, fonte e alinhamento;<br>
        - organização em árvore de widgets;<br>
        - estrutura completa de um projeto Flutter;<br>
        - versionamento do projeto no GitHub.<br><br>
        <a href="https://github.com/Luanlhp777/mobile01" target="_blank" class="btn-github">Ver código no GitHub</a> $aula$),
    (8, 'Organização de Widgets com Flutter', DATE '2026-08-03', $aula$Na aula de hoje demos continuidade ao desenvolvimento mobile com Flutter e Dart, trabalhando com novos widgets para organizar melhor os elementos na tela.<br><br>

        O projeto continua utilizando a estrutura básica do Flutter com a função main(), responsável por iniciar a aplicação através de runApp(), e a classe MainApp estendendo StatelessWidget. <br><br>

        Dentro do MaterialApp, mantivemos debugShowCheckedModeBanner como false para remover a faixa de depuração e utilizamos Scaffold como estrutura principal da tela.<br><br>

        Na AppBar, alteramos a aparência utilizando backgroundColor: Colors.black e adicionamos o título “Adicionando novos widgets”, configurando tamanho da fonte e cor através do TextStyle.<br><br>

        O principal conteúdo da aula foi o uso dos widgets Column, Row e SizedBox.<br><br>

        O widget Column foi utilizado para organizar vários elementos verticalmente, ou seja, um abaixo do outro. Dentro da propriedade children foram adicionados diferentes widgets Text.<br><br>

        Também utilizamos:<br><br>

        mainAxisAlignment: MainAxisAlignment.center<br><br>

        Essa propriedade permitiu centralizar os elementos da Column no eixo principal, que nesse caso é o eixo vertical.<br><br>

        Foram adicionados textos como:<br><br>
        - “Boa noite”;<br>
        - “Aula Mobile”;<br>
        - “Etec Albert Einstein”.<br><br>

        Cada texto recebeu sua própria estilização utilizando TextStyle, permitindo alterar propriedades como fontSize e color.<br><br>

        Também trabalhamos com o widget SizedBox, utilizado para criar espaçamento entre elementos. No primeiro caso utilizamos:<br><br>

        SizedBox(height: 30)<br><br>

        para criar um espaço vertical entre os textos.<br><br>

        Na sequência, utilizamos o widget Row, responsável por organizar elementos horizontalmente, ou seja, lado a lado.<br><br>

        Dentro da Row foram inseridos dois widgets Text:<br><br>
        - “Aula Mobile”;<br>
        - “Etec Albert Einstein”.<br><br>

        Também utilizamos:<br><br>

        mainAxisAlignment: MainAxisAlignment.center<br><br>

        para centralizar os elementos horizontalmente.<br><br>

        Entre os dois textos da Row foi utilizado:<br><br>

        SizedBox(width: 20)<br><br>

        criando um espaço horizontal entre os elementos.<br><br>

        Com essa prática, foi possível compreender melhor a diferença entre Column e Row:<br><br>

        - Column organiza widgets verticalmente;<br>
        - Row organiza widgets horizontalmente;<br>
        - SizedBox cria espaçamento entre widgets;<br>
        - Center centraliza seu widget filho;<br>
        - mainAxisAlignment controla o alinhamento no eixo principal.<br><br>

        A aula reforçou que a interface Flutter é construída através da composição e do aninhamento de widgets. Um widget pode conter outros widgets, formando uma árvore responsável pela organização visual da aplicação.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - Center;<br>
        - Column;<br>
        - Row;<br>
        - children;<br>
        - mainAxisAlignment;<br>
        - MainAxisAlignment.center;<br>
        - SizedBox;<br>
        - height e width;<br>
        - Text;<br>
        - TextStyle;<br>
        - fontSize;<br>
        - color;<br>
        - organização vertical e horizontal de widgets;<br>
        - composição e árvore de widgets.<br><br>
        <a href="https://github.com/Luanlhp777/mobile02" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Estilização e Organização de Widgets', DATE '2026-08-04', $aula$Na aula de hoje demos continuidade aos estudos de desenvolvimento mobile utilizando Flutter e Dart, reforçando principalmente a organização de widgets na tela e a personalização visual da interface.<br><br>

        O projeto mantém a estrutura básica de uma aplicação Flutter, utilizando a função main() para iniciar o aplicativo com runApp() e uma classe MainApp que estende StatelessWidget. Dentro do método build(), utilizamos MaterialApp como estrutura principal da aplicação. <br><br>

        Também utilizamos Scaffold para organizar a tela e configuramos uma cor de fundo personalizada através de backgroundColor com Color.fromARGB(). Na parte superior, criamos uma AppBar com fundo preto e o título “Adicionando novos widgets”.<br><br>

        No corpo da aplicação, utilizamos Center para centralizar todo o conteúdo e uma Column para organizar os widgets verticalmente.<br><br>

        Dentro da Column foram adicionados vários textos:<br><br>
        - “Olá, Pessoal!”;<br>
        - “Estudando Flutter”;<br>
        - “Bora Codar”;<br>
        - “2026 - Vamos nessa!”.<br><br>

        Cada Text recebeu uma estilização própria através de TextStyle, utilizando diferentes tamanhos de fonte e cores personalizadas.<br><br>

        Também reforçamos o uso do widget SizedBox para controlar o espaçamento vertical entre os elementos. Foram utilizados diferentes valores de height, permitindo ajustar visualmente a distância entre os textos.<br><br>

        Na sequência, utilizamos uma Row para organizar informações horizontalmente. Dentro dela foram adicionados os textos:<br><br>
        - “Jogos”;<br>
        - “Música”;<br>
        - “Série”.<br><br>

        A Row utilizou MainAxisAlignment.center para centralizar seus elementos e widgets SizedBox com width para criar espaçamento horizontal entre os textos.<br><br>

        Além do tamanho e da cor das fontes, também utilizamos fontWeight em um dos textos, permitindo controlar a espessura da fonte.<br><br>

        Com essa atividade, reforçamos a diferença entre os principais widgets de organização:<br><br>

        - Column: organiza os elementos verticalmente;<br>
        - Row: organiza os elementos horizontalmente;<br>
        - Center: centraliza um widget;<br>
        - SizedBox: cria espaços entre os elementos;<br>
        - Text: exibe informações na tela;<br>
        - TextStyle: permite personalizar texto;<br>
        - Scaffold: fornece a estrutura principal da tela;<br>
        - AppBar: cria a barra superior da aplicação.<br><br>

        A aula mostrou novamente que o Flutter trabalha com composição de widgets, onde componentes podem ser aninhados dentro de outros componentes para construir interfaces mais completas.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - backgroundColor;<br>
        - Color.fromARGB();<br>
        - Center;<br>
        - Column;<br>
        - Row;<br>
        - children;<br>
        - MainAxisAlignment.center;<br>
        - SizedBox;<br>
        - height e width;<br>
        - Text;<br>
        - TextStyle;<br>
        - fontSize;<br>
        - fontWeight;<br>
        - cores personalizadas;<br>
        - organização vertical e horizontal;<br>
        - composição e árvore de widgets.<br><br>

        <a href="https://github.com/Luanlhp777/mobile03" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Atividade Avaliativa com Flutter', DATE '2026-08-10', $aula$Na aula de hoje realizamos uma atividade avaliativa em Flutter e Dart, aplicando na prática os conceitos de organização de layout, estilização de textos e composição de widgets estudados nas aulas anteriores.<br><br>

        O projeto foi estruturado como uma aplicação Flutter completa dentro da pasta atividade01. No arquivo main.dart, utilizamos a função main() para iniciar o aplicativo com runApp() e criamos a classe MainApp estendendo StatelessWidget. <br><br>

        Dentro do MaterialApp, mantivemos debugShowCheckedModeBanner como false e utilizamos Scaffold para organizar a estrutura principal da tela.<br><br>

        Também personalizamos o fundo da aplicação utilizando backgroundColor com Color.fromARGB(), reforçando o uso de cores personalizadas no Flutter.<br><br>

        Na parte superior da tela, criamos uma AppBar com fundo preto e o título “Adicionando novos widgets”, utilizando TextStyle para definir o tamanho e a cor da fonte.<br><br>

        No corpo da aplicação, utilizamos Center e Column para centralizar e organizar verticalmente os elementos da interface.<br><br>

        Foram adicionados os textos:<br><br>
        - “ETEC ALBERT EINSTEIN”;<br>
        - “Desenvolvimento de Sistemas”;<br>
        - “Desenvolvimento Mobile I”;<br>
        - uma frase sobre imaginação e conhecimento.<br><br>

        Cada texto recebeu uma estilização própria, utilizando diferentes valores de fontSize e Color.fromARGB().<br><br>

        Também utilizamos diversos widgets SizedBox para controlar o espaçamento vertical entre os elementos, reforçando o uso de height para ajustar a distância entre os widgets.<br><br>

        Na parte inferior, utilizamos uma Row para exibir as informações “Agosto” e “2026” horizontalmente.<br><br>

        Diferente dos exercícios anteriores, nessa Row utilizamos:<br><br>

        MainAxisAlignment.spaceBetween<br><br>

        Essa propriedade distribui os elementos ocupando os extremos do espaço disponível, deixando um item de um lado e outro no lado oposto.<br><br>

        Também trabalhamos novamente com fontWeight através de FontWeight.w100, controlando a espessura de um dos textos.<br><br>

        A atividade serviu para reunir vários conceitos estudados nas aulas anteriores em uma única interface, exigindo a correta organização da árvore de widgets e o uso de propriedades para controlar alinhamento, espaçamento, cores e tipografia.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - backgroundColor;<br>
        - Color.fromARGB();<br>
        - Center;<br>
        - Column;<br>
        - Row;<br>
        - children;<br>
        - MainAxisAlignment.center;<br>
        - MainAxisAlignment.spaceBetween;<br>
        - SizedBox;<br>
        - height;<br>
        - Text;<br>
        - TextStyle;<br>
        - fontSize;<br>
        - fontWeight;<br>
        - organização vertical e horizontal;<br>
        - estilização da interface;<br>
        - composição e árvore de widgets;<br>
        - atividade avaliativa prática.<br><br>

        <a href="https://github.com/Luanlhp777/mobile04" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'StatefulWidget, Inputs e Operações Matemáticas', DATE '2026-08-11', $aula$ Na aula de hoje avançamos no desenvolvimento com Flutter e Dart criando uma aplicação de calculadora simples, capaz de receber dois números e realizar operações de soma, subtração, multiplicação e divisão.<br><br>

        A principal novidade foi o uso de StatefulWidget. Diferente das aulas anteriores, em que trabalhamos principalmente com StatelessWidget, agora a tela precisa armazenar e atualizar informações durante a execução do aplicativo. Por isso, foi criada a classe TelaSoma estendendo StatefulWidget e uma classe de estado chamada _TelaSomaState.<br><br>

        Dentro do estado da aplicação, criamos dois TextEditingController:<br><br>

        - numero1Controller;<br>
        - numero2Controller.<br><br>

        Esses controllers são responsáveis por acessar os valores digitados pelo usuário nos campos de entrada.<br><br>

        Também criamos uma variável double chamada resultado, utilizada para armazenar o resultado das operações matemáticas.<br><br>

        Para receber os valores, utilizamos dois widgets TextField. Cada campo recebeu um controller específico, um InputDecoration com labelText e OutlineInputBorder, além de keyboardType: TextInputType.number para indicar que o campo deve receber valores numéricos.<br><br>

        Os valores dos campos são inicialmente recebidos como texto. Para convertê-los em números, utilizamos:<br><br>

        double.tryParse()<br><br>

        Também foi utilizado o operador:<br><br>

        ?? 0<br><br>

        Dessa forma, caso o valor não possa ser convertido corretamente, o programa utiliza 0 como valor padrão.<br><br>

        Foram criadas quatro funções responsáveis pelas operações:<br><br>

        - somar();<br>
        - subtrair();<br>
        - multiplicar();<br>
        - dividir().<br><br>

        Dentro de cada função, os dois valores são capturados dos controllers e convertidos para double. Em seguida, utilizamos setState() para atualizar a variável resultado.<br><br>

        O uso de setState() foi um dos principais conceitos da aula. Sempre que o valor de resultado é alterado dentro de setState(), o Flutter reconstrói a interface e exibe automaticamente o novo resultado na tela.<br><br>

        Na operação de divisão também foi criada uma verificação para impedir uma divisão normal por zero. Quando o segundo número é igual a zero, o resultado recebe double.nan. Caso contrário, a divisão é realizada normalmente.<br><br>

        Na interface, utilizamos ElevatedButton.icon para criar botões que possuem texto e ícones. Cada botão recebeu uma função através da propriedade onPressed.<br><br>

        Os botões foram organizados em duas linhas utilizando Row:<br><br>

        Primeira linha:<br>
        - Somar;<br>
        - Subtrair.<br><br>

        Segunda linha:<br><br>
        - Multiplicar;<br>
        - Dividir.<br><br>

        Também utilizamos SizedBox para criar espaçamento entre os botões e entre os demais elementos da tela.<br><br>

        Outro widget utilizado foi Padding, com EdgeInsets.all(20), criando um espaçamento interno ao redor do conteúdo da aplicação.<br><br>

        Ao final da tela, utilizamos um widget Text para mostrar dinamicamente:<br><br>

        Resultado: $resultado<br><br>

        Esse exemplo também reforçou a interpolação de variáveis dentro de Strings em Dart utilizando o símbolo $.<br><br>

        Com essa atividade, começamos a trabalhar com aplicações Flutter realmente interativas, nas quais o usuário fornece dados, executa ações através de botões e recebe uma resposta atualizada na própria interface.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatefulWidget;<br>
        - State;<br>
        - createState();<br>
        - gerenciamento de estado;<br>
        - setState();<br>
        - TextEditingController;<br>
        - TextField;<br>
        - controller;<br>
        - InputDecoration;<br>
        - labelText;<br>
        - OutlineInputBorder;<br>
        - TextInputType.number;<br>
        - double;<br>
        - double.tryParse();<br>
        - operador ??;<br>
        - funções;<br>
        - soma;<br>
        - subtração;<br>
        - multiplicação;<br>
        - divisão;<br>
        - validação de divisão por zero;<br>
        - ElevatedButton.icon;<br>
        - onPressed;<br>
        - Icon;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - EdgeInsets;<br>
        - SizedBox;<br>
        - interpolação de Strings;<br>
        - atualização dinâmica da interface.<br><br>

        <a href="https://github.com/Luanlhp777/mobile05" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Exercício 1 E-sports', DATE '2026-08-17', $aula$ Na aula de hoje demos continuidade aos estudos de desenvolvimento mobile com Flutter e Dart, realizando exercícios práticos para reforçar os principais conceitos trabalhados nas aulas anteriores. O repositório possui um projeto chamado exercicios e também um material em PDF com exercícios de Flutter Básico. <br><br>

        No exercício implementado no arquivo main.dart, desenvolvemos uma aplicação chamada “Campeonato de E-sports”. A proposta foi criar uma interface capaz de receber dados sobre vitórias, derrotas e quantidade de pontos por vitória e, a partir dessas informações, calcular resultados automaticamente. <br><br>

        A aplicação começa utilizando a estrutura padrão do Flutter com main(), runApp(), MaterialApp e a classe MainApp estendendo StatelessWidget.<br><br>

        Como a tela precisa armazenar valores e atualizar os resultados durante a execução, utilizamos StatefulWidget através da classe TelaCampeonato.<br><br>

        Dentro da classe de estado _TelaCampeonatoState foram criados três TextEditingController:<br><br>

        - vitoriasController;<br>
        - derrotasController;<br>
        - pontosController.<br><br>

        Esses controllers são responsáveis por acessar os valores digitados pelo usuário nos campos de entrada.<br><br>

        Também foram criadas três variáveis para armazenar os resultados:<br><br>

        - totalPartidas;<br>
        - pontuacaoFinal;<br>
        - percentualVitorias.<br><br>

        A principal função da aplicação é calcularResultados(). Nela, os valores digitados são convertidos de texto para números inteiros utilizando:<br><br>

        int.tryParse()<br><br>

        Também utilizamos:<br><br>

        ?? 0<br><br>

        para definir zero como valor padrão quando a conversão não puder ser realizada.<br><br>

        O total de partidas é calculado somando vitórias e derrotas:<br><br>

        total = vitorias + derrotas<br><br>

        A pontuação final é calculada multiplicando a quantidade de vitórias pela quantidade de pontos que cada vitória vale:<br><br>

        pontos = vitorias * pontosPorVitoria<br><br>

        Também calculamos o percentual de vitórias utilizando:<br><br>

        (vitorias / total) * 100<br><br>

        Antes desse cálculo, existe uma condição verificando se o total de partidas é maior que zero. Isso evita tentar realizar o cálculo quando ainda não existem partidas cadastradas.<br><br>

        Depois dos cálculos, utilizamos setState() para atualizar os valores de totalPartidas, pontuacaoFinal e percentualVitorias. Com isso, o Flutter reconstrói a interface e mostra automaticamente os novos resultados na tela. <br><br>

        Também criamos a função limparCampos(). Nela utilizamos o método clear() dos controllers para apagar os valores digitados e setState() para retornar todos os resultados para zero.<br><br>

        Outro conceito importante trabalhado foi o método dispose(). Ele foi utilizado para liberar os TextEditingController quando a tela deixa de ser utilizada:<br><br>

        vitoriasController.dispose();<br>
        derrotasController.dispose();<br>
        pontosController.dispose();<br><br>

        Isso mostra uma prática importante no gerenciamento de recursos em componentes com estado.<br><br>

        Na interface, utilizamos três TextField para receber:<br><br>
        - quantidade de vitórias;<br>
        - quantidade de derrotas;<br>
        - pontos por vitória.<br><br>

        Cada campo utiliza keyboardType: TextInputType.number, indicando entrada numérica, além de InputDecoration, labelText, OutlineInputBorder e prefixIcon.<br><br>

        Também foram utilizados ícones diferentes para facilitar a identificação visual de cada campo.<br><br>

        Os botões foram organizados em uma Row.<br><br>

        O botão “Calcular” foi desenvolvido com ElevatedButton.icon e chama a função calcularResultados.<br><br>

        Já o botão “Limpar” utiliza OutlinedButton.icon e chama a função limparCampos.<br><br>

        Isso permitiu praticar diferentes tipos de botões disponíveis no Flutter.<br><br>

        Os resultados são apresentados através de widgets Text mostrando:<br><br>
        - total de partidas;<br>
        - pontuação final;<br>
        - percentual de vitórias.<br><br>

        Para limitar o percentual a uma casa decimal, utilizamos:<br><br>

        toStringAsFixed(1)<br><br>

        Assim, o resultado fica apresentado de forma mais organizada, por exemplo:<br><br>

        Percentual de vitórias: 75.0%<br><br>

        A interface também utiliza widgets como Padding, Column, Row e SizedBox para controlar organização, alinhamento e espaçamento dos elementos.<br><br>

        Com esse exercício, reforçamos a criação de aplicações interativas em Flutter, combinando entrada de dados, operações matemáticas, condições, funções, gerenciamento de estado e atualização dinâmica da interface.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - StatefulWidget;<br>
        - State;<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - TextEditingController;<br>
        - TextField;<br>
        - InputDecoration;<br>
        - OutlineInputBorder;<br>
        - prefixIcon;<br>
        - TextInputType.number;<br>
        - int.tryParse();<br>
        - operador ??;<br>
        - variáveis int e double;<br>
        - operações matemáticas;<br>
        - estrutura if;<br>
        - funções;<br>
        - setState();<br>
        - gerenciamento de estado;<br>
        - clear();<br>
        - dispose();<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - onPressed;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - SizedBox;<br>
        - Text;<br>
        - TextStyle;<br>
        - interpolação de Strings;<br>
        - toStringAsFixed();<br>
        - atualização dinâmica da interface.<br><br>
        

        <a href="https://github.com/Luanlhp777/mobile06" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Exercício 2 Influencer por um dia', DATE '2026-08-18', $aula$ Na aula de hoje demos continuidade aos estudos de desenvolvimento mobile com Flutter e Dart, realizando um novo exercício prático para reforçar o uso de StatefulWidget, entrada de dados, cálculos, funções e atualização dinâmica da interface.<br><br>

        O exercício desenvolvido foi uma aplicação chamada “Influencer por um Dia”. A proposta é permitir que o usuário informe sua quantidade atual de seguidores, quantos seguidores ganha por dia e durante quantos dias deseja realizar uma simulação. A partir desses valores, o aplicativo calcula quantos seguidores serão ganhos e qual será o total final. <br><br>

        A aplicação começa com a estrutura básica do Flutter utilizando main(), runApp(), MaterialApp e a classe MainApp estendendo StatelessWidget.<br><br>

        A tela principal foi criada através da classe TelaInfluencer, que estende StatefulWidget. Esse tipo de widget é necessário porque os resultados da aplicação mudam durante sua execução e precisam ser atualizados na interface.<br><br>

        Dentro da classe _TelaInfluencerState foram criados três TextEditingController:<br><br>

        - seguidoresController;<br>
        - ganhoDiarioController;<br>
        - diasController.<br><br>

        Esses controllers são responsáveis por capturar os valores digitados nos campos do formulário.<br><br>

        Também foram criadas duas variáveis para armazenar os resultados:<br><br>

        - seguidoresFinais;<br>
        - seguidoresGanhos.<br><br>

        A principal função desenvolvida foi calcularCrescimento(). Nela, os valores digitados nos campos são convertidos de String para int utilizando:<br><br>

        int.tryParse()<br><br>

        Também foi utilizado:<br><br>

        ?? 0<br><br>

        para definir zero como valor padrão caso algum valor não possa ser convertido corretamente.<br><br>

        O cálculo da quantidade de seguidores ganhos foi feito multiplicando o ganho diário pela quantidade de dias:<br><br>

        totalGanhos = seguidoresPorDia * quantidadeDias<br><br>

        Depois, calculamos o total final de seguidores:<br><br>

        totalFinal = seguidoresAtuais + totalGanhos<br><br>

        Após realizar os cálculos, utilizamos setState() para atualizar as variáveis seguidoresGanhos e seguidoresFinais. Dessa forma, o Flutter reconstrói a parte necessária da interface e mostra imediatamente os novos resultados.<br><br>

        Também foi criada a função limparCampos(). Ela utiliza o método clear() dos controllers para apagar os valores digitados e setState() para retornar os resultados para zero.<br><br>

        Na construção da interface utilizamos três widgets TextField.<br><br>

        O primeiro recebe:<br>
        - número atual de seguidores.<br><br>

        O segundo recebe:<br>
        - quantidade de seguidores ganhos por dia.<br><br>

        O terceiro recebe:<br>
        - quantidade de dias que será simulada.<br><br>

        Todos os campos utilizam keyboardType: TextInputType.number, pois os valores informados são numéricos.<br><br>

        Os TextField também utilizam InputDecoration com:<br><br>
        - labelText;<br>
        - OutlineInputBorder;<br>
        - prefixIcon.<br><br>

        Foram utilizados diferentes ícones para representar visualmente cada informação:<br><br>
        - pessoas para seguidores atuais;<br>
        - adicionar pessoa para novos seguidores;<br>
        - calendário para quantidade de dias.<br><br>

        Também foram criados dois botões organizados dentro de uma Row.<br><br>

        O botão “Calcular” utiliza ElevatedButton.icon e executa a função calcularCrescimento através da propriedade onPressed.<br><br>

        O botão “Limpar” utiliza OutlinedButton.icon e executa a função limparCampos.<br><br>

        Na parte inferior da tela, dois widgets Text mostram dinamicamente:<br><br>

        - Total de seguidores;<br>
        - Seguidores ganhos.<br><br>

        Os valores são inseridos diretamente nas Strings utilizando interpolação de variáveis do Dart:<br><br>

        $seguidoresFinais<br>
        $seguidoresGanhos<br><br>

        Além da lógica, continuamos utilizando widgets de organização como Padding, Column, Row e SizedBox para controlar alinhamento, espaçamento e disposição dos elementos na tela.<br><br>

        Com esse exercício, reforçamos como uma aplicação Flutter pode receber dados do usuário, processar essas informações, realizar cálculos e atualizar os resultados automaticamente através do gerenciamento de estado.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - StatefulWidget;<br>
        - State;<br>
        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - TextEditingController;<br>
        - TextField;<br>
        - InputDecoration;<br>
        - OutlineInputBorder;<br>
        - prefixIcon;<br>
        - TextInputType.number;<br>
        - int.tryParse();<br>
        - operador ??;<br>
        - variáveis int;<br>
        - funções;<br>
        - operações matemáticas;<br>
        - multiplicação;<br>
        - soma;<br>
        - setState();<br>
        - gerenciamento de estado;<br>
        - clear();<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - onPressed;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - SizedBox;<br>
        - Text;<br>
        - TextStyle;<br>
        - interpolação de Strings;<br>
        - atualização dinâmica da interface.<br><br>

        <a href="https://github.com/Luanlhp777/mobile07" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Exercício 3 Estatísticas do Time', DATE '2026-08-24', $aula$ Na aula de hoje demos continuidade aos estudos de Desenvolvimento Mobile I com Flutter e Dart, realizando o Exercício 3, chamado “Estatísticas do Time”. O foco principal foi trabalhar entrada de dados numéricos, cálculos de médias, gerenciamento de estado e atualização dinâmica da interface. <br><br>

        A aplicação desenvolvida permite informar três dados:<br><br>

        - número de jogos disputados;<br>
        - total de gols marcados;<br>
        - total de assistências.<br><br>

        A partir dessas informações, o aplicativo calcula:<br><br>

        - média de gols por jogo;<br>
        - média de participações em gols por jogo.<br><br>

        As participações consideram a soma de gols e assistências.<br><br>

        A estrutura da aplicação começa com main(), runApp(), MaterialApp e a classe MainApp utilizando StatelessWidget.<br><br>

        A tela principal foi criada através de TelaEstatisticas, que utiliza StatefulWidget. Isso é necessário porque os resultados mudam durante a execução e precisam ser atualizados na tela.<br><br>

        Dentro da classe de estado foram criados três TextEditingController:<br><br>

        - jogosController;<br>
        - golsController;<br>
        - assistenciasController.<br><br>

        Esses controllers são utilizados para acessar os valores digitados nos TextField. <br><br>

        Também foram criadas duas variáveis do tipo double:<br><br>

        mediaGols<br>
        mediaParticipacoes<br><br>

        Essas variáveis armazenam os resultados dos cálculos.<br><br>

        A principal função desenvolvida foi:<br><br>

        calcularEstatisticas()<br><br>

        Dentro dela, os valores dos campos são convertidos de texto para números inteiros utilizando:<br><br>

        int.tryParse()<br><br>

        Também utilizamos:<br><br>

        ?? 0<br><br>

        para utilizar zero caso algum campo não possa ser convertido corretamente.<br><br>

        O cálculo da média de gols é realizado através de:<br><br>

        mediaGols = gols / jogos;<br><br>

        Já a média de participações considera gols e assistências:<br><br>

        mediaParticipacoes = (gols + assistencias) / jogos;<br><br>

        Por exemplo:<br><br>

        10 gols<br>
        +<br>
        5 assistências<br>
        =<br>
        15 participações<br><br>

        Se foram disputados 5 jogos:<br><br>

        15 / 5 = 3 participações por jogo.<br><br>

        Antes de realizar as divisões, utilizamos uma condição:<br><br>

        if (jogos > 0)<br><br>

        Essa validação é importante para evitar divisão por zero.<br><br>

        Caso o número de jogos seja zero, os dois resultados permanecem em 0.<br><br>

        Os cálculos são realizados dentro de setState().<br><br>

        O setState() informa ao Flutter que os valores foram alterados e que a interface precisa ser reconstruída para mostrar os novos resultados.<br><br>

        Também foi criada a função limparCampos().<br><br>

        Essa função utiliza:<br><br>

        jogosController.clear();<br>
        golsController.clear();<br>
        assistenciasController.clear();<br><br>

        para limpar os campos.<br><br>

        Depois, utiliza setState() para redefinir as médias para zero.<br><br>

        Outro conceito reforçado foi o método dispose().<br><br>

        Os três TextEditingController são liberados utilizando:<br><br>

        dispose()<br><br>

        quando a tela deixa de ser utilizada, evitando que esses recursos continuem ocupando memória desnecessariamente.<br><br>

        Na interface foram utilizados três TextField com:<br><br>

        keyboardType: TextInputType.number<br><br>

        indicando que os campos devem receber valores numéricos.<br><br>

        Também utilizamos InputDecoration com:<br><br>

        - labelText;<br>
        - OutlineInputBorder;<br>
        - prefixIcon.<br><br>

        Os ícones utilizados ajudam a identificar visualmente cada informação do formulário.<br><br>

        Os botões foram organizados dentro de uma Row.<br><br>

        O botão “Calcular” utiliza:<br><br>

        ElevatedButton.icon<br><br>

        e executa calcularEstatisticas().<br><br>

        O botão “Limpar” utiliza:<br><br>

        OutlinedButton.icon<br><br>

        e executa limparCampos().<br><br>

        Os resultados são exibidos através de widgets Text.<br><br>

        Para deixar os valores das médias formatados com duas casas decimais, utilizamos:<br><br>

        toStringAsFixed(2)<br><br>

        Assim, um valor pode ser apresentado, por exemplo, como:<br><br>

        Média de gols por jogo: 2.50<br><br>

        O fluxo da aplicação ficou:<br><br>

        Usuário informa os dados<br>
                ↓<br>
        TextField<br>
                ↓<br>
        TextEditingController<br>
                ↓<br>
        Botão Calcular<br>
                ↓<br>
        calcularEstatisticas()<br>
                ↓<br>
        Conversão dos valores<br>
                ↓<br>
        Validação de jogos > 0<br>
                ↓<br>
        Cálculo das médias<br>
                ↓<br>
        setState()<br>
                ↓<br>
        Interface atualizada<br><br>

        Com esse exercício, reforçamos conceitos já trabalhados anteriormente em Flutter, mas agora aplicados em um novo problema envolvendo estatísticas e médias.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - StatefulWidget;<br>
        - gerenciamento de estado;<br>
        - TextEditingController;<br>
        - TextField;<br>
        - TextInputType.number;<br>
        - InputDecoration;<br>
        - OutlineInputBorder;<br>
        - prefixIcon;<br>
        - int.tryParse();<br>
        - operador ??;<br>
        - variáveis int e double;<br>
        - operações matemáticas;<br>
        - cálculo de média;<br>
        - condicionais;<br>
        - prevenção de divisão por zero;<br>
        - setState();<br>
        - clear();<br>
        - dispose();<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - SizedBox;<br>
        - Text;<br>
        - TextStyle;<br>
        - toStringAsFixed(2);<br>
        - atualização dinâmica da interface.<br><br>

        <a href="https://github.com/Luanlhp777/mobile08" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Exercício 4 Planejamento de Mesada', DATE '2026-08-25', $aula$ Na aula de hoje demos continuidade aos estudos de Desenvolvimento Mobile I utilizando Flutter e Dart, realizando o Exercício 4 — “Planejamento de Mesada”. O foco principal foi trabalhar entrada de dados, operações matemáticas, gerenciamento de estado e atualização dinâmica da interface. <br><br>

        A aplicação desenvolvida simula um planejamento financeiro simples. O usuário informa quatro valores:<br><br>

        - valor total da mesada;<br>
        - quanto pretende guardar;<br>
        - quanto gasta com lanches;<br>
        - quanto gasta com jogos ou lazer.<br><br>

        A partir desses dados, o aplicativo calcula:<br><br>

        - total comprometido;<br>
        - valor restante da mesada.<br><br>

        A estrutura do aplicativo começa com main(), runApp(), MaterialApp e a classe MainApp utilizando StatelessWidget.<br><br>

        A tela principal foi criada com a classe TelaMesada, que utiliza StatefulWidget. Isso é necessário porque os resultados mudam durante a execução e precisam ser atualizados na interface.<br><br>

        Dentro da classe _TelaMesadaState foram criados quatro TextEditingController:<br><br>

        - mesadaController;<br>
        - guardarController;<br>
        - lanchesController;<br>
        - lazerController.<br><br>

        Esses controllers são utilizados para acessar os valores digitados nos TextField. <br><br>

        Também foram criadas duas variáveis do tipo double:<br><br>

        totalGasto<br>
        valorRestante<br><br>

        Essas variáveis armazenam os resultados dos cálculos.<br><br>

        A principal função desenvolvida foi:<br><br>

        calcularMesada()<br><br>

        Dentro dela, os valores digitados são convertidos de texto para números utilizando:<br><br>

        double.tryParse()<br><br>

        Também utilizamos:<br><br>

        ?? 0<br><br>

        para definir zero caso algum valor não possa ser convertido corretamente.<br><br>

        O total utilizado no planejamento é calculado através da soma:<br><br>

        gastos = guardar + lanches + lazer<br><br>

        Depois, o valor restante é calculado através de:<br><br>

        restante = mesada - gastos<br><br>

        Por exemplo:<br><br>

        Mesada: R$ 500,00<br>
        Guardar: R$ 100,00<br>
        Lanches: R$ 50,00<br>
        Lazer: R$ 80,00<br><br>

        Total comprometido:<br>
        100 + 50 + 80 = R$ 230,00<br><br>

        Valor restante:<br>
        500 - 230 = R$ 270,00<br><br>

        Após realizar os cálculos, utilizamos setState() para atualizar:<br><br>

        totalGasto<br>
        valorRestante<br><br>

        O setState() informa ao Flutter que o estado foi alterado e que a interface precisa ser reconstruída para exibir os novos resultados.<br><br>

        Também foi criada a função limparCampos().<br><br>

        Essa função utiliza o método clear() para apagar os valores digitados nos quatro campos e depois utiliza setState() para redefinir os resultados para zero.<br><br>

        Outro conceito reforçado foi o método dispose().<br><br>

        Os quatro TextEditingController são liberados através de:<br><br>

        dispose()<br><br>

        quando a tela deixa de ser utilizada. Isso evita que recursos permaneçam ocupados desnecessariamente.<br><br>

        Na construção da interface foram utilizados quatro TextField.<br><br>

        Cada campo utiliza:<br><br>

        keyboardType: TextInputType.number<br><br>

        indicando entrada numérica.<br><br>

        Também foram utilizadas propriedades de InputDecoration, como:<br><br>

        - labelText;<br>
        - OutlineInputBorder;<br>
        - prefixIcon.<br><br>

        Os ícones utilizados representam visualmente cada tipo de informação:<br><br>

        - dinheiro para valor da mesada;<br>
        - economia para valor que será guardado;<br>
        - alimentação para gastos com lanches;<br>
        - videogame para gastos com lazer.<br><br>

        Os botões foram organizados dentro de uma Row.<br><br>

        O botão “Calcular” utiliza:<br><br>

        ElevatedButton.icon<br><br>

        e executa a função calcularMesada().<br><br>

        O botão “Limpar” utiliza:<br><br>

        OutlinedButton.icon<br><br>

        e executa limparCampos().<br><br>

        Os resultados são exibidos através de widgets Text.<br><br>

        Para apresentar os valores monetários com duas casas decimais, utilizamos:<br><br>

        toStringAsFixed(2)<br><br>

        Assim, os resultados aparecem no formato:<br><br>

        Total gasto: R$ 230.00<br>
        Valor restante: R$ 270.00<br><br>

        O fluxo da aplicação ficou:<br><br>

        Usuário informa os valores<br>
                ↓<br>
        TextField<br>
                ↓<br>
        TextEditingController<br>
                ↓<br>
        Botão Calcular<br>
                ↓<br>
        calcularMesada()<br>
                ↓<br>
        double.tryParse()<br>
                ↓<br>
        Soma dos valores<br>
                ↓<br>
        Subtração da mesada<br>
                ↓<br>
        setState()<br>
                ↓<br>
        Resultados atualizados<br><br>

        Com esse exercício, reforçamos os conceitos de entrada numérica, conversão de dados, operações matemáticas, estado e construção de interfaces interativas com Flutter.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatelessWidget;<br>
        - StatefulWidget;<br>
        - gerenciamento de estado;<br>
        - TextEditingController;<br>
        - TextField;<br>
        - TextInputType.number;<br>
        - InputDecoration;<br>
        - OutlineInputBorder;<br>
        - prefixIcon;<br>
        - double.tryParse();<br>
        - operador ??;<br>
        - variáveis double;<br>
        - operações matemáticas;<br>
        - soma;<br>
        - subtração;<br>
        - valores monetários;<br>
        - setState();<br>
        - clear();<br>
        - dispose();<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - SizedBox;<br>
        - Text;<br>
        - TextStyle;<br>
        - toStringAsFixed(2);<br>
        - atualização dinâmica da interface.<br><br>

        <a href="https://github.com/Luanlhp777/mobile09" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Atividade Missão Espacial | Flutter', DATE '2026-08-31', $aula$ Na aula de hoje realizamos uma atividade prática de Desenvolvimento Mobile I utilizando Flutter e Dart. O projeto desenvolvido foi um “Simulador de Missão Espacial”, criado para trabalhar entrada de dados, cálculos matemáticos, estruturas condicionais, gerenciamento de estado, validações e atualização dinâmica da interface. A atividade também está registrada no repositório junto ao PDF da Atividade Avaliativa 2. <br><br>

        A aplicação simula uma missão espacial a partir de quatro informações fornecidas pelo usuário:<br><br>

        - distância da viagem em quilômetros;<br>
        - velocidade da nave em km/h;<br>
        - consumo de combustível em litros por hora;<br>
        - quantidade inicial de combustível em litros.<br><br>

        A estrutura do aplicativo começa com main(), runApp(), MaterialApp e MainApp utilizando StatelessWidget. A tela principal, chamada MissaoEspacial, utiliza StatefulWidget porque os resultados da simulação precisam mudar dinamicamente conforme os valores informados pelo usuário. <br><br>

        Para controlar os campos de entrada foram utilizados quatro TextEditingController:<br><br>

        distanciaController<br>
        velocidadeController<br>
        consumoController<br>
        combustivelController<br><br>

        Os valores digitados são convertidos de String para double utilizando:<br><br>

        double.tryParse()<br><br>

        Também utilizamos:<br><br>

        ?? 0<br><br>

        para definir zero caso o conteúdo de algum campo não possa ser convertido corretamente.<br><br>

        A principal função criada foi: calcularTempoViagem()<br><br>

        Ela recebe os valores dos controllers e realiza todos os cálculos e verificações necessários para simular a missão.<br><br>

        O primeiro cálculo realizado é o tempo de viagem:<br><br>

        tempo = distância / velocidade<br><br>

        Por exemplo:<br><br>

        Distância = 10.000 km<br>
        Velocidade = 1.000 km/h<br><br>

        10.000 / 1.000 = 10 horas<br><br>

        Antes de realizar essa divisão, existe uma validação para verificar se a velocidade é maior que zero.<br><br>

        Caso: velocidade <= 0<br><br>

        a aplicação apresenta: “A velocidade deve ser maior que zero.”<br><br>

        Além disso, os resultados são zerados e a função é encerrada com return, evitando uma divisão inválida.<br><br>

        Depois calculamos a quantidade de combustível necessária para completar a missão:<br><br>

        combustível necessário = tempo × consumo<br><br>

        Por exemplo:<br><br>

        Tempo = 10 horas<br>
        Consumo = 50 litros/hora<br><br>

        10 × 50 = 500 litros<br><br>

        Em seguida, calculamos quanto combustível permanecerá disponível:<br><br>

        combustível restante =<br>
        combustível inicial - combustível necessário<br><br>

        Se a nave possuir 1.000 litros inicialmente e consumir 500 litros:<br><br>

        1.000 - 500 = 500 litros restantes.<br><br>

        A aplicação também verifica se existe combustível suficiente para realizar a missão.<br><br>

        Quando: combustivelRestante >= 0<br><br>

        é apresentada uma mensagem informando a quantidade restante.<br><br>

        Caso o resultado seja negativo, a aplicação informa: “Combustível insuficiente para a missão.”<br><br>

        Outro cálculo trabalhado foi a energia da nave. No código da atividade foi utilizada a expressão:<br><br>

        energia = (2000 × velocidade × velocidade) / 2<br><br>

        ou, de forma equivalente:<br><br>

        energia = (2000 × velocidade²) / 2<br><br>

        O valor calculado é armazenado na variável energiaCinetica e posteriormente apresentado em Joules na interface. <br><br>

        Além dos cálculos principais, também implementamos regras especiais utilizando estruturas condicionais.<br><br>

        Quando: velocidade > 50000<br><br>

        a aplicação acrescenta a mensagem: “Velocidade de dobra ativada.”<br><br>

        Também verificamos a duração da missão.<br><br>

        Quando: tempo > 100<br><br>

        é acrescentada a mensagem: “Missão muito longa.”<br><br>

        Com isso, praticamos o uso de diferentes estruturas if para criar regras de negócio baseadas nos resultados dos cálculos.<br><br>

        Os resultados da aplicação são armazenados nas seguintes variáveis:<br><br>

        double tempo = 0;<br>
        double combustivelNecessario = 0;<br>
        double combustivelRestante = 0;<br>
        double energiaCinetica = 0;<br><br>

        String mensagem = "";<br><br>

        Depois dos cálculos, utilizamos setState() para alterar esses valores.<br><br>

        O setState() informa ao Flutter que houve uma mudança no estado da aplicação, fazendo com que a interface seja reconstruída e apresente os novos resultados.<br><br>

        Também criamos a função: limparCampos()<br><br>

        Ela utiliza clear() para apagar os quatro campos de entrada e setState() para retornar todos os resultados para zero e remover a mensagem apresentada anteriormente.<br><br>

        Outro conceito reforçado foi o método dispose().<br><br>

        Quando o widget deixa de existir, utilizamos:<br><br>

        distanciaController.dispose();<br>
        velocidadeController.dispose();<br>
        consumoController.dispose();<br>
        combustivelController.dispose();<br><br>

        Isso libera os recursos utilizados pelos controllers.<br><br>

        Na construção da interface utilizamos componentes do Material Design, como:<br><br>

        - MaterialApp;<br>
        - Scaffold;<br>
        - AppBar;<br>
        - Padding;<br>
        - Column;<br>
        - Row;<br>
        - TextField;<br>
        - InputDecoration;<br>
        - OutlineInputBorder;<br>
        - Icon;<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - Text;<br>
        - SizedBox.<br><br>

        O botão “Calcular” executa calcularTempoViagem(), enquanto o botão “Limpar” executa limparCampos().<br><br>

        Os resultados são exibidos através de widgets Text e formatados utilizando: toStringAsFixed(2) permitindo mostrar os valores com duas casas decimais.<br><br>

        O fluxo geral da aplicação ficou:<br><br>

        Usuário informa os dados<br>
                ↓<br>
        TextField<br>
                ↓<br>
        TextEditingController<br>
                ↓<br>
        double.tryParse()<br>
                ↓<br>
        calcularTempoViagem()<br>
                ↓<br>
        Validação da velocidade<br>
                ↓<br>
        Cálculo do tempo<br>
                ↓<br>
        Cálculo do combustível necessário<br>
                ↓
        Cálculo do combustível restante<br>
                ↓<br>
        Cálculo da energia<br>
                ↓<br>
        Estruturas condicionais<br>
                ↓<br>
        setState()<br>
                ↓<br>
        Interface atualizada<br>
                ↓<br>
        Resultados da missão exibidos<br><br>

        Com essa atividade, conseguimos reunir vários conceitos estudados nas aulas anteriores em uma única aplicação, trabalhando desde a entrada e conversão dos dados até cálculos, validações, regras condicionais e atualização visual dos resultados.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - Material Design;<br>
        - StatelessWidget;<br>
        - StatefulWidget;<br>
        - State;<br>
        - gerenciamento de estado;<br>
        - setState();<br>
        - TextField;<br>
        - TextEditingController;<br>
        - TextInputType.number;<br>
        - double.tryParse();<br>
        - operador ??;<br>
        - variáveis double;<br>
        - String;<br>
        - funções;<br>
        - cálculos matemáticos;<br>
        - divisão;<br>
        - multiplicação;<br>
        - subtração;<br>
        - estruturas condicionais;<br>
        - if;<br>
        - else;<br>
        - validação de dados;<br>
        - return;
        - regras de negócio;<br>
        - clear();<br>
        - dispose();<br>
        - ElevatedButton.icon;<br>
        - OutlinedButton.icon;<br>
        - Row;<br>
        - Column;<br>
        - Padding;<br>
        - SizedBox;<br>
        - Text;<br>
        - toStringAsFixed(2);<br>
        - interpolação de Strings;<br>
        - atualização dinâmica da interface.<br><br>

        <a href="https://github.com/Luanlhp777/simuladorMissaoEspacial" target="_blank" class="btn-github">Ver código no GitHub</a>
        $aula$),
    (8, 'Reaproveitamento de componentes no Flutter', DATE '2026-09-14', $aula$ Na aula de Desenvolvimento Mobile trabalhamos o reaproveitamento de componentes no Flutter, utilizando Dart. O objetivo foi evitar repetição de código e organizar melhor a aplicação criando widgets reutilizáveis.<br><br>

        O projeto desenvolvido foi uma tela de cadastro de produtos com os campos:<br><br>

        - Nome do produto;<br>
        - Preço;<br>
        - Quantidade em estoque;<br>
        - Categoria;<br>
        - Código de acesso.<br><br>

        Para capturar os valores digitados, utilizamos TextEditingController. Foram criados controllers separados para cada campo, permitindo acessar os dados através de:<br><br>

        controller.text<br><br>

        Também utilizamos:<br><br>

        controller.clear()<br><br>

        para limpar os campos.<br><br>

        Um dos principais pontos da aula foi separar componentes em arquivos próprios.<br><br>

        Na pasta:<br><br>

        lib/widgets/<br><br>

        foram criados:<br><br>

        botoes.dart<br>
        campo_texto.dart<br><br>

        O componente meuTextField() foi criado para reaproveitar a estrutura dos campos de texto. Ele recebe:<br><br>

        - texto;<br>
        - ícone;<br>
        - controller;<br>
        - opção de senha.<br><br>

        No campo Código de Acesso utilizamos:<br><br>

        senha: true<br><br>

        que ativa:<br><br>

        obscureText<br><br>

        escondendo o conteúdo digitado.<br><br>

        Também foi criado o componente:<br><br>

        meuBotao()<br><br>

        Ele recebe:<br><br>

        - texto do botão;<br>
        - cor;<br>
        - função que será executada.<br><br>

        Assim, o mesmo componente foi reutilizado para os botões:<br><br>

        Calcular Total<br>
        Limpar<br>
        Salvar<br><br>

        As funções são passadas para o botão através de callback, utilizando VoidCallback.<br><br>

        Na função calcularTotal(), utilizamos:<br><br>

        double.tryParse()<br>
        int.tryParse()<br><br>

        para converter os valores digitados.<br><br>

        O cálculo realizado foi:<br><br>

        Total = Preço × Quantidade<br><br>

        Depois o resultado é formatado utilizando:<br><br>

        toStringAsFixed(2)<br><br>

        Também criamos a função limpar(), responsável por limpar todos os controllers.<br><br>

        A função salvar() recupera os valores informados no formulário e, nesta etapa do projeto, exibe os dados no console.<br><br>

        A estrutura principal ficou:<br><br>

        main.dart<br>
        ↓<br>
        Tela de Cadastro<br>
        ↓<br>
        Componentes reutilizáveis<br>
        ↓<br>
        meuTextField()<br>
        meuBotao()<br><br>

        Com essa aula, aprendemos que criar componentes reutilizáveis reduz a duplicação de código e deixa o projeto mais organizado e fácil de manter.<br><br>

        Conceitos trabalhados:<br>
        - Flutter;<br>
        - Dart;<br>
        - widgets;<br>
        - componentes reutilizáveis;<br>
        - TextField;<br>
        - TextEditingController;<br>
        - ElevatedButton;<br>
        - parâmetros;<br>
        - callbacks;<br>
        - VoidCallback;<br>
        - obscureText;<br>
        - double.tryParse();<br>
        - int.tryParse();<br>
        - funções;<br>
        - organização em arquivos;<br>
        - reutilização de código;<br>
        - cálculo com valores do formulário.<br><br>
        
        <a href="https://github.com/Luanlhp777/mobile10" target="_blank" class="btn-github">Ver código no Github</a>$aula$),
    (8, 'Flutter | Alert e SnackBar', DATE '2026-09-21', $aula$ Na aula de Desenvolvimento Mobile trabalhamos mensagens de feedback ao usuário no Flutter, utilizando SnackBar e AlertDialog. Para praticar esses recursos, desenvolvemos uma calculadora com as quatro operações matemáticas básicas.<br><br>

        A aplicação foi criada com StatefulWidget porque o resultado precisa ser atualizado na tela conforme o usuário realiza as operações.<br><br>

        Foram utilizados dois:<br><br>

        TextEditingController<br><br>

        para capturar os valores digitados nos campos.<br><br>

        Os valores são convertidos utilizando:<br><br>

        double.tryParse()<br><br>

        Caso a conversão falhe, o valor utilizado é 0.<br><br>

        As operações implementadas foram:<br><br>

        - soma;<br>
        - subtração;<br>
        - multiplicação;<br>
        - divisão.<br><br>

        O resultado é armazenado na variável:<br><br>

        resultado<br><br>

        e atualizado através de:<br><br>

        setState()<br><br>

        fazendo com que a interface seja reconstruída com o novo valor.<br><br>

        Na operação de soma utilizamos um SnackBar para mostrar o resultado temporariamente na parte inferior da tela.<br><br>

        O recurso utilizado foi:<br><br>

        ScaffoldMessenger.of(context).showSnackBar()<br><br>

        com duração de 3 segundos.<br><br>

        Na operação de subtração utilizamos um AlertDialog.<br><br>

        Ele é exibido através de:<br><br>

        showDialog()<br><br>

        e possui título, mensagem e um botão "Ok".<br><br>

        Para fechar a janela utilizamos:<br><br>

        Navigator.pop(context)<br><br>

        A principal diferença estudada foi:<br><br>

        SnackBar<br>
        → mensagem temporária;<br>
        → não bloqueia a interface.<br><br>

        AlertDialog<br>
        → janela modal;<br>
        → exige interação do usuário para fechar.<br><br>

        Na divisão também foi feito tratamento para divisão por zero.<br><br>

        Quando o segundo número é igual a 0:<br><br>

        resultado = double.nan<br><br>

        Caso contrário:<br><br>

        resultado = n1 / n2<br><br>

        Os botões foram organizados em duas linhas com Row e utilizamos:<br><br>

        ElevatedButton.icon<br><br>

        para adicionar ícones às operações.<br><br>

        O fluxo principal ficou:<br><br>

        Usuário digita os números<br>
                ↓<br>
        TextEditingController<br>
                ↓<br>
        double.tryParse()<br>
                ↓<br>
        Operação matemática<br>
                ↓<br>
        setState()<br>
                ↓<br>
        Resultado atualizado<br>
                ↓<br>
        SnackBar ou AlertDialog<br><br>

        Com essa aula, praticamos não apenas cálculos e gerenciamento de estado, mas também diferentes formas de apresentar mensagens e feedback ao usuário em aplicações Flutter.<br><br>

        Conceitos trabalhados:<br><br>
        - Flutter;<br>
        - Dart;<br>
        - StatefulWidget;<br>
        - State;<br>
        - setState();<br>
        - TextField;<br>
        - TextEditingController;<br>
        - double.tryParse();<br>
        - ElevatedButton.icon;<br>
        - Row;<br>
        - ScaffoldMessenger;<br>
        - SnackBar;<br>
        - showDialog();<br>
        - AlertDialog;<br>
        - Navigator.pop();<br>
        - tratamento de divisão por zero;<br>
        - feedback ao usuário.<br><br>
                
                <a href="https://github.com/Luanlhp777/mobile11" target="_blank" class="btn-github">Ver código no Github</a>$aula$);

-- Confere a quantidade antes de confirmar a transação.
DO $validacao$
BEGIN
    IF (SELECT COUNT(*) FROM public.aulas WHERE id_disciplina = 8) <> 12 THEN
        RAISE EXCEPTION 'Quantidade de aulas diferente de 12.';
    END IF;
END;
$validacao$;
COMMIT;

-- Resultado da importação.
SELECT id_aula, id_disciplina, data_aula, titulo
FROM public.aulas
WHERE id_disciplina = 8
ORDER BY data_aula, id_aula;
