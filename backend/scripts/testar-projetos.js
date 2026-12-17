import assert from 'node:assert/strict';
import { randomUUID } from 'node:crypto';
import pool from '../src/config/postgres.js';

import {
    listarProjetos,
    buscarProjetoPorId,
    criarProjeto,
    atualizarProjeto,
    excluirProjeto
} from '../src/models/projeto.model.js';

async function testarProjetos() {

    let idProjetoTeste;

    // Gera um slug exclusivo para evitar conflitos
    // com projetos reais ou outros testes.
    const slugTeste = `projeto-teste-${randomUUID()}`;

    const projetoTeste = {
        nome: 'Projeto de Teste PostgreSQL',
        slug: slugTeste,
        descricao_curta: 'Registro temporário para testes.',
        descricao_completa: 'Validação automatizada do CRUD.',
        url_repositorio: null,
        url_site: null,
        destaque: false,
        status: 'Em desenvolvimento'
    };

    try {

        // CT01 - Listar todos os projetos.
        const projetosOriginais = await listarProjetos();

        assert.equal(projetosOriginais.length, 2);
        console.log('CT01 - APROVADO');


        // CT02 - Buscar um projeto existente.
        const projetoExistente = await buscarProjetoPorId(1);

        assert.equal(projetoExistente?.id_projeto, 1);
        assert.equal(projetoExistente.slug, 'coguis-informatica');
        console.log('CT02 - APROVADO');


        // CT03 - Buscar um projeto inexistente.
        const inexistente = await buscarProjetoPorId(-1);

        assert.equal(inexistente, undefined);
        console.log('CT03 - APROVADO');


        // CT04 - Cadastrar um projeto de teste.
        const criado = await criarProjeto(projetoTeste);

        idProjetoTeste = criado.id_projeto;

        assert.ok(Number.isInteger(idProjetoTeste));
        assert.ok(idProjetoTeste > 0);

        const cadastrado = await buscarProjetoPorId(idProjetoTeste);

        assert.equal(cadastrado?.slug, slugTeste);
        assert.equal(cadastrado.nome, projetoTeste.nome);
        assert.equal(cadastrado.destaque, false);

        console.log('CT04 - APROVADO');


        // CT05 - Impedir cadastro com slug duplicado.
        await assert.rejects(
            () => criarProjeto(projetoTeste),
            { code: '23505' }
        );

        console.log('CT05 - APROVADO');


        // CT06 - Atualizar o projeto de teste.
        const projetoAtualizado = {
            ...projetoTeste,
            nome: 'Projeto de Teste Atualizado',
            destaque: true
        };

        const linhasAtualizadas = await atualizarProjeto(
            idProjetoTeste,
            projetoAtualizado
        );

        assert.equal(linhasAtualizadas, 1);

        const atualizado = await buscarProjetoPorId(idProjetoTeste);

        assert.equal(atualizado.nome, projetoAtualizado.nome);
        assert.equal(atualizado.destaque, true);

        console.log('CT06 - APROVADO');


        // CT07 - Atualizar um projeto inexistente.
        const atualizacaoInexistente = await atualizarProjeto(
            -1,
            projetoAtualizado
        );

        assert.equal(atualizacaoInexistente, 0);
        console.log('CT07 - APROVADO');


        // CT08 - Excluir o projeto de teste.
        const linhasExcluidas = await excluirProjeto(idProjetoTeste);

        assert.equal(linhasExcluidas, 1);

        const excluido = await buscarProjetoPorId(idProjetoTeste);

        assert.equal(excluido, undefined);
        console.log('CT08 - APROVADO');


        // CT09 - Excluir um projeto inexistente.
        const exclusaoInexistente = await excluirProjeto(-1);

        assert.equal(exclusaoInexistente, 0);
        console.log('CT09 - APROVADO');


        // CT10 - Confirmar a preservação dos projetos originais.
        const projetosFinais = await listarProjetos();

        assert.deepEqual(projetosFinais, projetosOriginais);

        console.table(
            projetosFinais.map(projeto => ({
                id: projeto.id_projeto,
                nome: projeto.nome,
                slug: projeto.slug
            }))
        );

        console.log('CT10 - APROVADO');

        console.log('\nTodos os 10 testes foram aprovados!');

    } catch (error) {

        console.error('Falha nos testes:', error.message);
        process.exitCode = 1;

    } finally {

        try {

            // Remove eventual registro temporário restante,
            // mesmo que algum teste tenha falhado.
            const limpeza = await pool.query(`
                DELETE FROM public.projetos
                WHERE slug = $1
                RETURNING id_projeto;
            `, [slugTeste]);

            if (limpeza.rowCount > 0) {
                console.log('Registro temporário removido.');
            }

        } catch (error) {

            console.error('Falha na limpeza:', error.message);
            console.error('Slug temporário:', slugTeste);
            process.exitCode = 1;

        } finally {

            // Encerra o pool de conexões.
            await pool.end();
        }
    }
}

testarProjetos();