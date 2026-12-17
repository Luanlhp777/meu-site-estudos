import assert from 'node:assert/strict';
import pool from '../src/config/postgres.js';

import {
    listarModulos,
    buscarModuloPorId
} from '../src/models/modulo.model.js';

async function testarModulos() {
    try {
        // CT01 - Listar todos os módulos.
        const modulos = await listarModulos();

        assert.equal(modulos.length, 2);
        console.table(modulos);
        console.log('CT01 - APROVADO');

        // CT02 - Buscar um módulo existente.
        const modulo = await buscarModuloPorId(1);

        assert.equal(modulo?.id_modulo, 1);
        console.table([modulo]);
        console.log('CT02 - APROVADO');

        // CT03 - Buscar um módulo inexistente.
        const inexistente = await buscarModuloPorId(999);

        assert.equal(inexistente, undefined);
        console.log('CT03 - APROVADO');

        console.log('\nTodos os testes foram aprovados!');

    } catch (error) {
        console.error('Falha nos testes:', error.message);
        process.exitCode = 1;

    } finally {
        await pool.end();
    }
}

testarModulos();