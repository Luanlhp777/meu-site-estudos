-- 011_importar_aulas_tic.sql
-- Projetos de TIC (disciplina 4): 9 aulas do arquivo tic.js.
BEGIN;
LOCK TABLE public.aulas IN SHARE ROW EXCLUSIVE MODE;

DO $validacao$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM public.disciplinas WHERE id_disciplina = 4 AND nome = 'Projetos de TIC') THEN
        RAISE EXCEPTION 'Disciplina 4 nao encontrada';
    END IF;
    IF EXISTS (SELECT 1 FROM public.aulas WHERE id_disciplina = 4) THEN
        RAISE EXCEPTION 'Disciplina 4 ja possui aulas';
    END IF;
END;
$validacao$;

INSERT INTO public.aulas (id_disciplina, data_aula, titulo, conteudo) VALUES
(4, DATE '2026-03-05', 'Formatação', $aula$ Aula de hoje formatamos um texto no Word. $aula$),
(4, DATE '2026-03-09', 'Formatação', $aula$ Aula de hoje é continuação da anterior formatando um texto no Word. $aula$),
(4, DATE '2026-03-12', 'Questionário', $aula$ Aula de hoje respondemos um questionário sobre o Word. $aula$),
(4, DATE '2026-03-19', 'Excel', $aula$ Na aula de hoje aprendemos sobre formatação de células no Excel, explorando recursos que ajudam a organizar e estruturar melhor as informações em uma planilha. Foi demonstrado como renomear células, utilizando nomes específicos para facilitar a identificação e o uso em fórmulas.<br><br>
        Também vimos como “trancar” ou fixar uma célula, como no caso da célula chamada juros, permitindo que seu valor seja utilizado em cálculos sem ser alterado ao copiar fórmulas para outras células.<br><br>
        Ao final da aula, respondemos um questionário sobre Excel para revisar os conteúdos aprendidos e reforçar o entendimento sobre o uso de planilhas e suas funcionalidades.
        $aula$),
(4, DATE '2026-03-23', 'Mala Direta Word', $aula$Na aula de hoje aprendemos a utilizar o recurso de mala direta no Microsoft Word, que permite criar documentos personalizados em grande quantidade, como cartas, convites ou comunicados. Foi ensinado como configurar os destinatários, criar novas listas de contatos e personalizar os campos de endereço para cada pessoa.<br><br>
        Também vimos como integrar essas informações ao documento principal, possibilitando a geração automática de várias cópias com dados diferentes, tornando o processo mais rápido e organizado. 
        $aula$),
(4, DATE '2026-04-06', 'Excel', $aula$Na aula de hoje fizemos uma revisão geral sobre o Excel, relembrando suas principais funcionalidades e utilidades no dia a dia. Foram reforçados conceitos como organização de dados em planilhas, uso de células, formatação, além da aplicação de fórmulas básicas para cálculos.<br><br>
        Também revisamos como o Excel pode ser utilizado para facilitar análises, automatizar tarefas e melhorar a produtividade no tratamento de informações.
        $aula$),
(4, DATE '2026-04-09', 'Excel', $aula$Na aula de hoje trabalhamos de forma prática com formatação completa de uma planilha no Excel, focando na organização, padronização e visual profissional dos dados.<br><br>
        Inicialmente, organizamos os dados em colunas e linhas, ajustando automaticamente a largura das colunas (AutoFit) para que todo o conteúdo ficasse visível. Em seguida, aplicamos formatação de títulos, utilizando negrito, aumento de fonte e centralização, destacando o cabeçalho da tabela.<br><br>
        Também foram aplicadas cores de preenchimento nas células (background) para diferenciar títulos, totais ou categorias, além do uso de bordas para delimitar a tabela e melhorar a leitura visual.<br><br>
        Trabalhamos com formatação de números, convertendo valores para o formato adequado, como moeda (R$), garantindo melhor interpretação dos dados financeiros.
        $aula$),
(4, DATE '2026-04-13', 'Excel', $aula$Na aula de hoje demos continuidade ao uso do Excel, aprofundando a formatação e organização de planilhas. Trabalhamos com a estruturação dos dados, aplicando ajustes para melhorar a visualização e facilitar a análise das informações.<br><br>
        Foram utilizados recursos como formatação de células, incluindo cores, bordas, alinhamento e destaque de títulos, além da padronização de fontes para manter consistência visual. Também aplicamos formatação de valores numéricos, como moeda, garantindo melhor interpretação dos dados.<br><br>
        Outro ponto importante foi o uso de organização lógica da planilha, separando corretamente as informações em colunas e linhas, além de possíveis ajustes como mesclagem de células para títulos e melhor apresentação.<br><br>
        A aula reforçou a importância de uma planilha bem estruturada e formatada, não apenas para estética, mas para facilitar a leitura, análise e tomada de decisão com base nos dados apresentados.
        $aula$),
(4, DATE '2026-05-11', 'Entrega do Trabalho sobre IA', $aula$ Na aula de hoje realizamos um trabalho sobre Inteligência Artificial (IA), pesquisando seus conceitos fundamentais, história, tipos e aplicações no dia a dia. O objetivo da atividade foi compreender como a IA surgiu, como evoluiu ao longo dos anos e qual é sua importância atualmente para a sociedade e para a tecnologia.<br><br>
        Durante o trabalho, estudamos o conceito de Inteligência Artificial, entendendo que ela é um conjunto de tecnologias capazes de permitir que computadores aprendam, analisem informações, tomem decisões e executem tarefas que normalmente exigiriam inteligência humana, como reconhecimento de imagens, interpretação de textos e resolução de problemas.<br><br>
        Também pesquisamos sobre os principais pioneiros da IA, como Alan Turing, considerado o pai da computação moderna, além de John McCarthy, responsável por criar o termo “Inteligência Artificial” em 1956 durante a Conferência de Dartmouth, evento considerado o marco oficial do surgimento da IA como área de estudo.<br><br>
        Outro tema abordado foi a evolução histórica da inteligência artificial, desde os primeiros estudos sobre redes neurais artificiais até as tecnologias modernas baseadas em Machine Learning e Deep Learning. Aprendemos também sobre os períodos conhecidos como “invernos da IA”, quando houve redução nos investimentos e pesquisas na área.<br><br>
        Estudamos ainda os diferentes tipos de IA, classificados por capacidade:<br>
        - IA Estreita (ANI), utilizada atualmente em sistemas específicos;<br>
        - IA Geral (AGI), conceito teórico semelhante à inteligência humana;<br>
        - Superinteligência Artificial (ASI), conceito futurista onde a IA superaria a inteligência humana.<br><br>
        Também pesquisamos classificações por funcionalidade, como máquinas reativas, memória limitada, teoria da mente e IA autoconsciente.<br><br>
        Outro assunto importante foi a IA Generativa, uma das tendências atuais mais utilizadas, capaz de criar textos, imagens, vídeos, músicas e códigos. Foram analisadas ferramentas modernas como ChatGPT, Gemini, Copilot, Claude e DeepSeek.<br><br>
        Além disso, discutimos a diferença entre inteligências artificiais gratuitas e pagas, observando que muitas plataformas utilizam o modelo freemium, oferecendo recursos básicos gratuitos e funcionalidades avançadas mediante assinatura.<br><br>
        Também analisamos exemplos de IA no cotidiano, como:<br>
        - Assistentes virtuais (Siri, Alexa, Google Assistant)<br>
        - Redes sociais (Instagram, TikTok)<br>
        - Streaming (Netflix, Spotify)<br>
        - Aplicativos de navegação (Google Maps, Waze)<br>
        - Jogos eletrônicos e sistemas de recomendação<br><br>
        Por fim, desenvolvemos uma apresentação em slides resumindo os principais tópicos estudados e concluímos que a Inteligência Artificial já faz parte da rotina das pessoas, trazendo praticidade, automação e inovação para diversas áreas da sociedade.<br><br>
        A atividade reforçou habilidades de pesquisa, organização de informações, trabalho em equipe e apresentação de conteúdo técnico.
        $aula$);

DO $validacao$
BEGIN
    IF (SELECT COUNT(*) FROM public.aulas WHERE id_disciplina = 4) <> 9 THEN
        RAISE EXCEPTION 'Esperadas 9 aulas da disciplina 4';
    END IF;
END;
$validacao$;
COMMIT;

-- Conferencia final.
SELECT id_aula, id_disciplina, data_aula, titulo
FROM public.aulas
WHERE id_disciplina = 4
ORDER BY data_aula;
