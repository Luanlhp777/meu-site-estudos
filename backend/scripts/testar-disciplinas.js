import assert from 'node:assert/strict';
import pool from '../src/config/postgres.js';

import {
    listarDisciplina,
    listarDisciplinasPorModulo,
    buscarDisciplinaPorId
} from '../src/models/disciplina.model.js';

async function testarDisciplinas() {
    try {
        // CT01 - Listar todas as disciplinas.
        const disciplinas = await listarDisciplina();

        assert.equal(disciplinas.length, 11);
        console.table(disciplinas);
        console.log('CT01 - APROVADO');

        // CT02 - Listar disciplinas do módulo 1.
        const modulo1 = await listarDisciplinasPorModulo(1);

        assert.equal(modulo1.length, 4);
        assert.ok(modulo1.every(d => d.id_modulo === 1));
        console.log('CT02 - APROVADO');

        // CT03 - Listar disciplinas do módulo 2.
        const modulo2 = await listarDisciplinasPorModulo(2);

        assert.equal(modulo2.length, 7);
        assert.ok(modulo2.every(d => d.id_modulo === 2));
        console.log('CT03 - APROVADO');

        // CT04 - Buscar disciplinas de módulo inexistente.
        const moduloInexistente =
            await listarDisciplinasPorModulo(999);

        assert.deepEqual(moduloInexistente, []);
        console.log('CT04 - APROVADO');

        // CT05 - Buscar uma disciplina existente.
        const disciplina = await buscarDisciplinaPorId(1);

        assert.equal(disciplina?.id_disciplina, 1);
        assert.equal(disciplina.nome, 'Programação Web I');
        assert.equal(disciplina.id_modulo, 1);
        assert.equal(disciplina.nome_modulo, 'Módulo 1');

        console.table([disciplina]);
        console.log('CT05 - APROVADO');

        // CT06 - Buscar uma disciplina inexistente.
        const inexistente = await buscarDisciplinaPorId(999);

        assert.equal(inexistente, undefined);
        console.log('CT06 - APROVADO');

        console.log('\nTodos os 6 testes foram aprovados!');

    } catch (error) {
        console.error('Falha nos testes:', error.message);
        process.exitCode = 1;

    } finally {
        // Encerra o pool de conexões.
        await pool.end();
    }
}

testarDisciplinas();