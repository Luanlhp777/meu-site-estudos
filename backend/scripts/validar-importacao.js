import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { resolve } from 'node:path';
import { runInNewContext } from 'node:vm';
import { createHash } from 'node:crypto';
import pool from '../src/config/postgres.js';
import { posix } from 'node:path';

// Localiza o diretório dos arquivos acadêmicos originais.
const diretorioAulas = fileURLToPath(
    new URL('../../js/aulas/', import.meta.url)
);

// Relaciona cada arquivo à sua disciplina no PostgreSQL.
const disciplinas = [
    { id: 1, arquivo: 'web.js', variavel: 'aulasWeb' },
    { id: 2, arquivo: 'algoritmos.js', variavel: 'aulasAlgoritmos' },
    { id: 3, arquivo: 'bd.js', variavel: 'aulasBd' },
    { id: 4, arquivo: 'tic.js', variavel: 'aulasTic' },
    { id: 5, arquivo: 'web2.js', variavel: 'aulasWeb2' },
    { id: 6, arquivo: 'bd2.js', variavel: 'aulasBd2' },
    { id: 7, arquivo: 'desenvolvimento.js', variavel: 'aulasDesenvolvimento' },
    { id: 8, arquivo: 'mobile.js', variavel: 'aulasMobile' }
];

// Realiza a leitura dos arquivos originais.
function lerArquivosOriginais() {
    return disciplinas.map((disciplina) => {
        const caminho = resolve(
            diretorioAulas,
            disciplina.arquivo
        );

        const codigo = readFileSync(caminho, 'utf8');

        return {
            ...disciplina,
            codigo
        };
    });
}

// Extrai as aulas dos arquivos JavaScript originais.
function extrairAulas(arquivos) {
    return arquivos.flatMap((arquivo) => {
        // Executa o código em um contexto separado.
        const aulas = runInNewContext(
            `${arquivo.codigo}\n;${arquivo.variavel};`,
            {},
            {
                timeout: 1000,
                filename: arquivo.arquivo
            }
        );

        // Confirma que o conteúdo retornado é um array.
        if (!Array.isArray(aulas)) {
            throw new Error(
                `Array inválido: ${arquivo.arquivo}`
            );
        }

        // Associa cada aula à disciplina e gera seu hash.
        return aulas.map((aula) => ({
            id_disciplina: arquivo.id,
            data: aula.data,
            titulo: aula.titulo,
            conteudo: aula.conteudo,
            imagens: aula.imagens ?? [],
            hash_conteudo: gerarHash(aula.conteudo)
        }));
    });
}

// Gera o hash SHA-256 do conteúdo de uma aula.
function gerarHash(conteudo) {
    // Valida o tipo do conteúdo recebido.
    if (typeof conteudo !== 'string') {
        throw new Error('Conteúdo da aula inválido.');
    }

    // Normaliza as quebras de linha do Windows.
    const conteudoNormalizado = conteudo.replace(
        /\r\n/g,
        '\n'
    );

    // Gera a assinatura SHA-256 em hexadecimal.
    return createHash('sha256')
        .update(conteudoNormalizado, 'utf8')
        .digest('hex');
}

// Consulta as aulas armazenadas no PostgreSQL.
async function consultarAulasPostgres() {
    const resultado = await pool.query(`
        SELECT
            id_aula,
            id_disciplina,
            TO_CHAR(data_aula, 'YYYY-MM-DD') AS data,
            titulo,
            conteudo
        FROM public.aulas
        ORDER BY id_disciplina, data_aula, id_aula;
    `);

    // Gera os hashes utilizando a mesma função
    // aplicada aos conteúdos originais.
    return resultado.rows.map((aula) => ({
        ...aula,
        hash_conteudo: gerarHash(aula.conteudo)
    }));
}

// Consulta os materiais acadêmicos no PostgreSQL.
async function consultarMateriaisPostgres() {
    const resultado = await pool.query(`
        SELECT
            m.id_material,
            m.id_aula,
            a.id_disciplina,
            TO_CHAR(a.data_aula, 'YYYY-MM-DD') AS data,
            a.titulo AS titulo_aula,
            m.tipo,
            m.titulo AS titulo_material,
            m.url,
            m.ordem
        FROM public.materiais AS m
        INNER JOIN public.aulas AS a
            ON a.id_aula = m.id_aula
        ORDER BY
            a.id_disciplina,
            a.data_aula,
            a.id_aula,
            m.ordem;
    `);

    return resultado.rows;
}

// Gera uma chave de identificação para cada aula.
function gerarChaveAula(aula) {
    return JSON.stringify([
        aula.id_disciplina,
        aula.data,
        aula.titulo
    ]);
}

// Compara as aulas originais com as aulas do PostgreSQL.
function compararAulas(aulasOriginais, aulasPostgres) {
    const mapaPostgres = new Map();
    const chavesOriginais = new Set();
    const divergencias = [];

    let correspondentes = 0;

    // Indexa os registros do PostgreSQL.
    for (const aula of aulasPostgres) {
        const chave = gerarChaveAula(aula);

        if (mapaPostgres.has(chave)) {
            throw new Error(
                `Aula duplicada no PostgreSQL: ${chave}`
            );
        }

        mapaPostgres.set(chave, aula);
    }

    // Compara cada aula original com o banco.
    for (const original of aulasOriginais) {
        const chave = gerarChaveAula(original);

        if (chavesOriginais.has(chave)) {
            throw new Error(
                `Aula duplicada na origem: ${chave}`
            );
        }

        chavesOriginais.add(chave);

        const aulaBanco = mapaPostgres.get(chave);

        // Verifica se a aula existe no PostgreSQL.
        if (!aulaBanco) {
            divergencias.push({
                disciplina: original.id_disciplina,
                data: original.data,
                titulo: original.titulo,
                problema: 'AULA AUSENTE NO POSTGRESQL'
            });

            continue;
        }

        // Compara os hashes dos conteúdos.
        if (
            original.hash_conteudo !==
            aulaBanco.hash_conteudo
        ) {
            // Normaliza os conteúdos para investigação.
            const textoOriginal = original.conteudo.replace(
                /\r\n/g,
                '\n'
            );

            const textoBanco = aulaBanco.conteudo.replace(
                /\r\n/g,
                '\n'
            );

            // Identifica a primeira posição divergente.
            let posicao = 0;

            while (
                posicao < Math.min(
                    textoOriginal.length,
                    textoBanco.length
                ) &&
                textoOriginal[posicao] === textoBanco[posicao]
            ) {
                posicao++;
            }

            // Define o intervalo de texto para investigação.
            const inicio = Math.max(0, posicao - 80);
            const fim = posicao + 80;

            // Exibe os detalhes da divergência.
            console.log('\n=== DIAGNÓSTICO DA DIVERGÊNCIA ===\n');

            console.log('ID da aula:', aulaBanco.id_aula);
            console.log('Título:', original.titulo);
            console.log('Tamanho original:', textoOriginal.length);
            console.log('Tamanho PostgreSQL:', textoBanco.length);
            console.log('Posição divergente:', posicao);

            console.log(
                'Caractere original:',
                JSON.stringify(textoOriginal[posicao] ?? null)
            );

            console.log(
                'Caractere PostgreSQL:',
                JSON.stringify(textoBanco[posicao] ?? null)
            );

            console.log(
                'Trecho original:',
                JSON.stringify(textoOriginal.slice(inicio, fim))
            );

            console.log(
                'Trecho PostgreSQL:',
                JSON.stringify(textoBanco.slice(inicio, fim))
            );

            divergencias.push({
                id_aula: aulaBanco.id_aula,
                disciplina: original.id_disciplina,
                data: original.data,
                titulo: original.titulo,
                problema: 'CONTEUDO DIVERGENTE'
            });

            continue;
        }

        correspondentes++;
    }

    // Identifica registros excedentes no PostgreSQL.
    for (const aula of aulasPostgres) {
        const chave = gerarChaveAula(aula);

        if (!chavesOriginais.has(chave)) {
            divergencias.push({
                id_aula: aula.id_aula,
                disciplina: aula.id_disciplina,
                data: aula.data,
                titulo: aula.titulo,
                problema: 'AULA EXCEDENTE NO POSTGRESQL'
            });
        }
    }

    return {
        correspondentes,
        divergencias
    };
}

// Identifica cada material pela aula e sua posição.
function gerarChaveMaterial(material) {
    return JSON.stringify([
        material.id_disciplina,
        material.data,
        material.titulo_aula,
        material.ordem
    ]);
}

// Compara os materiais originais com o PostgreSQL.
function compararMateriais(originais, registrosBanco) {
    const mapaBanco = new Map();
    const chavesOriginais = new Set();
    const divergencias = [];

    let correspondentes = 0;

    // Indexa os materiais armazenados no banco.
    for (const material of registrosBanco) {
        const chave = gerarChaveMaterial(material);

        if (mapaBanco.has(chave)) {
            throw new Error(
                `Material duplicado no PostgreSQL: ${chave}`
            );
        }

        mapaBanco.set(chave, material);
    }

    // Compara cada material original.
    for (const original of originais) {
        const chave = gerarChaveMaterial(original);

        if (chavesOriginais.has(chave)) {
            throw new Error(
                `Material duplicado na origem: ${chave}`
            );
        }

        chavesOriginais.add(chave);

        const materialBanco = mapaBanco.get(chave);

        // Verifica se o material existe no banco.
        if (!materialBanco) {
            divergencias.push({
                ...original,
                problema: 'MATERIAL AUSENTE'
            });

            continue;
        }

        // Identifica os campos divergentes.
        const campos = [
            'tipo',
            'titulo_material',
            'url'
        ];

        const camposDivergentes = campos.filter(
            (campo) =>
                original[campo] !== materialBanco[campo]
        );

        if (camposDivergentes.length > 0) {
            divergencias.push({
                id_material: materialBanco.id_material,
                ...original,
                problema: camposDivergentes.join(', ')
            });

            continue;
        }

        correspondentes++;
    }

    // Identifica materiais excedentes no banco.
    for (const material of registrosBanco) {
        const chave = gerarChaveMaterial(material);

        if (!chavesOriginais.has(chave)) {
            divergencias.push({
                ...material,
                problema: 'MATERIAL EXCEDENTE'
            });
        }
    }

    return {
        correspondentes,
        divergencias
    };
}

// Organiza os materiais existentes nos arquivos originais.
function extrairMateriais(aulas) {
    return aulas.flatMap((aula) =>
        aula.imagens.map((url, indice) => ({
            id_disciplina: aula.id_disciplina,
            data: aula.data,
            titulo_aula: aula.titulo,
            tipo: 'imagem',
            titulo_material: posix.basename(url),
            url,
            ordem: indice + 1
        }))
    );
}

// Executa a validação dos arquivos originais.
async function executarValidacao() {
    const arquivos = lerArquivosOriginais();
    const aulas = extrairAulas(arquivos);

    console.log('\n=== VALIDAÇÃO DA IMPORTAÇÃO ===\n');

    // Consolida os registros por disciplina.
    const resumo = disciplinas.map((disciplina) => {
        const aulasDisciplina = aulas.filter(
            (aula) => aula.id_disciplina === disciplina.id
        );

        const totalMateriais = aulasDisciplina.reduce(
            (total, aula) => total + aula.imagens.length,
            0
        );

        return {
            id_disciplina: disciplina.id,
            arquivo: disciplina.arquivo,
            total_aulas: aulasDisciplina.length,
            total_materiais: totalMateriais
        };
    });

    console.table(resumo);

    const totalMateriais = aulas.reduce(
        (total, aula) => total + aula.imagens.length,
        0
    );

    console.log(`Total de arquivos: ${arquivos.length}`);
    console.log(`Total de aulas: ${aulas.length}`);
    console.log(`Total de materiais: ${totalMateriais}`);

    // Verifica se todos os hashes possuem formato válido.
    const hashesValidos = aulas.filter(
        (aula) => /^[a-f0-9]{64}$/.test(aula.hash_conteudo)
    ).length;

    console.log(
        `Hashes válidos: ${hashesValidos}/${aulas.length}`
    );

    // Exibe uma amostra das três primeiras aulas.
    console.log('\n=== AMOSTRA DOS HASHES ===\n');

    console.table(
        aulas.slice(0, 3).map((aula) => ({
            id_disciplina: aula.id_disciplina,
            data: aula.data,
            titulo: aula.titulo,
            hash_conteudo: aula.hash_conteudo
        }))
    );

    if (hashesValidos !== aulas.length) {
        throw new Error('Foram encontrados hashes inválidos.');
    }

    // Carrega as aulas armazenadas no PostgreSQL.
    const aulasPostgres = await consultarAulasPostgres();

    console.log('\n=== REGISTROS DO POSTGRESQL ===\n');

    console.log(
        `Total de aulas no PostgreSQL: ${aulasPostgres.length}`
    );

    // Exibe uma amostra dos registros consultados.
    console.table(
        aulasPostgres.slice(0, 3).map((aula) => ({
            id_aula: aula.id_aula,
            id_disciplina: aula.id_disciplina,
            data: aula.data,
            titulo: aula.titulo,
            hash_conteudo: aula.hash_conteudo
        }))
    );
    // Compara os conteúdos originais com o PostgreSQL.
    const resultado = compararAulas(aulas, aulasPostgres);

    console.log('\n=== RESULTADO DA COMPARAÇÃO ===\n');

    console.table({
        aulas_originais: aulas.length,
        aulas_postgresql: aulasPostgres.length,
        correspondentes: resultado.correspondentes,
        divergencias: resultado.divergencias.length
    });

    // Exibe eventuais inconsistências encontradas.
    if (resultado.divergencias.length > 0) {
        console.log('\n=== DIVERGÊNCIAS ENCONTRADAS ===\n');

        console.table(resultado.divergencias);

        console.log('\nValidação das aulas: REPROVADA');

        process.exitCode = 1;
    } else {
        console.log('\nValidação das aulas: APROVADA');
    }

    // Consulta os materiais utilizando o usuário da API.
    const materiaisPostgres = await consultarMateriaisPostgres();

    console.log('\n=== MATERIAIS DO POSTGRESQL ===\n');

    console.log(
        `Total de materiais no PostgreSQL: ${materiaisPostgres.length}`
    );

    // Exibe uma amostra dos materiais recuperados.
    console.table(materiaisPostgres.slice(0, 3));

    // Confirma o quantitativo esperado nesta importação.
    if (materiaisPostgres.length !== totalMateriais) {
        throw new Error(
            'Quantidade de materiais diferente da origem.'
        );
    }

    console.log('\nLeitura dos materiais: APROVADA');

    // Extrai os materiais dos arquivos originais.
    const materiaisOriginais = extrairMateriais(aulas);

    // Compara os materiais com os registros do banco.
    const resultadoMateriais = compararMateriais(
        materiaisOriginais,
        materiaisPostgres
    );

    console.log('\n=== COMPARAÇÃO DOS MATERIAIS ===\n');

    console.table({
        materiais_originais: materiaisOriginais.length,
        materiais_postgresql: materiaisPostgres.length,
        correspondentes: resultadoMateriais.correspondentes,
        divergencias: resultadoMateriais.divergencias.length
    });

    // Apresenta o resultado da validação.
    if (resultadoMateriais.divergencias.length > 0) {
        console.table(resultadoMateriais.divergencias);

        console.log('\nValidação dos materiais: REPROVADA');

        process.exitCode = 1;
    } else {
        console.log('\nValidação dos materiais: APROVADA');
    }

    // Consolida o resultado geral da importação.
    const importacaoAprovada =
        resultado.divergencias.length === 0 &&
        resultadoMateriais.divergencias.length === 0;

    console.log('\n=== RESULTADO GERAL ===\n');

    console.log(
        `Validação da importação: ${importacaoAprovada ? 'APROVADA' : 'REPROVADA'
        }`
    );
}

// Executa a validação e encerra a conexão.
try {
    await executarValidacao();
} catch (erro) {
    console.error('Erro na validação:', erro.message);
    process.exitCode = 1;
} finally {
    await pool.end();
}