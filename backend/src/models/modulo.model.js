import pool from "../config/postgres.js";

// Lista todos os módulos em ordem acadêmica.
export async function listarModulos() {
    const resultado = await pool.query(`
        SELECT
            id_modulo,
            nome,
            descricao,
            ordem
        FROM public.modulos
        ORDER BY ordem;
    `);

    return resultado.rows;
}

// Busca um módulo específico pelo ID.
export async function buscarModuloPorId(id) {
    const resultado = await pool.query(
        `SELECT
            id_modulo,
            nome,
            descricao,
            ordem
         FROM public.modulos
         WHERE id_modulo = $1`,
        [id]
    );

    return resultado.rows[0];
}