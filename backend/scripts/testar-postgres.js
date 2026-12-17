import pool from '../src/config/postgres.js';

async function testarConexao() {
    let client;

    try {
        // Obtém uma conexão do pool.
        client = await pool.connect();

        // Inspeciona o socket utilizado pelo driver pg.
        const socket = client.connection.stream;

        console.log('\n=== SEGURANÇA DA CONEXÃO ===');

        console.table({
            tls_ativo: socket.encrypted === true,
            certificado_validado: socket.authorized === true,
            protocolo_tls: socket.getProtocol?.() ?? null,
            cifra: socket.getCipher?.()?.name ?? null
        });

        // Confirma a identidade da conexão.
        const resultado = await client.query(`
            SELECT
                current_database() AS banco_dados,
                current_user AS usuario_atual,
                session_user AS usuario_sessao;
        `);

        console.log('\n=== IDENTIDADE DA CONEXÃO ===');

        console.table(resultado.rows);

        // Confirma os requisitos de segurança.
        if (!socket.encrypted || !socket.authorized) {
            throw new Error(
                'A conexão não atende aos requisitos de TLS.'
            );
        }

        console.log('\nConexão PostgreSQL segura validada!');

    } catch (error) {
        console.error('Falha na validação PostgreSQL.');
        console.error('Código:', error.code);
        console.error('Mensagem:', error.message);

        process.exitCode = 1;

    } finally {
        // Devolve a conexão ao pool.
        if (client) {
            client.release();
        }

        // Encerra o pool.
        await pool.end();
    }
}

testarConexao();