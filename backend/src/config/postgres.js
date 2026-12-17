import pg from 'pg';
import dotenv from 'dotenv';
import { readFileSync } from 'node:fs';

// Carrega as variáveis de ambiente.
dotenv.config();

// Importa a classe Pool do driver PostgreSQL.
const { Pool } = pg;

// Cria o pool de conexões com o Supabase.
const pool = new Pool({
    host: process.env.PG_HOST,
    port: Number(process.env.PG_PORT),
    database: process.env.PG_DATABASE,
    user: process.env.PG_USER,
    password: process.env.PG_PASSWORD,

    // Configuração de segurança TLS.
    ssl: {
        ca: readFileSync(process.env.PG_SSL_CA, 'utf8'),
        rejectUnauthorized: true
    },

    // Configuração do gerenciamento de conexões.
    max: 5,
    idleTimeoutMillis: 30000,
    connectionTimeoutMillis: 10000
});

// Tratamento de erros inesperados em conexões ociosas.
pool.on('error', (error) => {
    console.error(
        'Erro inesperado no pool PostgreSQL:',
        error.code || 'ERRO_DESCONHECIDO'
    );
});

// Disponibiliza o pool para os demais arquivos.
export default pool;