import assert from 'node:assert/strict';
import pool from '../src/config/postgres.js';

import {
    listarAulas,
    listarAulasPorDisciplina,
    buscarAulaPorId
} from '../src/models/aula.model.js';

async function testarAulas() {
    try {
        // CT01 - Listar todas as aulas.
        const aulas = await listarAulas();

        assert.deepEqual(aulas, []);
        console.log('CT01 - APROVADO');

        // CT02 - Listar aulas de uma disciplina existente.
        const disciplinaExistente =
            await listarAulasPorDisciplina(5);

        assert.deepEqual(disciplinaExistente, []);
        console.log('CT02 - APROVADO');

        // CT03 - Listar aulas de uma disciplina inexistente.
        const disciplinaInexistente =
            await listarAulasPorDisciplina(999);

        assert.deepEqual(disciplinaInexistente, []);
        console.log('CT03 - APROVADO');

        // CT04 - Buscar uma aula inexistente.
        const aula = await buscarAulaPorId(999);

        assert.equal(aula, undefined);
        console.log('CT04 - APROVADO');

        console.log('\nTodos os 4 testes foram aprovados!');

    } catch (error) {
        console.error('Falha nos testes:', error.message);
        process.exitCode = 1;

    } finally {
        // Encerra o pool de conexões.
        await pool.end();
    }
}

testarAulas();