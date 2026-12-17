// Importa o pool de conexões PostgreSQL.
import pool from "../config/postgres.js";

// Função responsável por listar todas as disciplinas.
export async function listarDisciplina() {

    // Executa a consulta SQL no PostgreSQL.
    const resultado = await pool.query(`
        SELECT
            d.id_disciplina,
            d.id_modulo,
            d.nome,
            d.descricao,
            d.slug,
            m.nome AS nome_modulo
        FROM public.disciplinas AS d
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        ORDER BY d.id_modulo, d.nome;
    `);

    // Retorna os registros encontrados.
    return resultado.rows;
}

// Lista as disciplinas pertencentes a um módulo específico.
export async function listarDisciplinasPorModulo(idModulo) {

    // Consulta as disciplinas e relaciona cada uma ao seu módulo.
    const resultado = await pool.query(`
        SELECT
            d.id_disciplina,
            d.id_modulo,
            d.nome,
            d.descricao,
            d.slug,
            m.nome AS nome_modulo
        FROM public.disciplinas AS d
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        WHERE d.id_modulo = $1
        ORDER BY d.nome;
    `, [idModulo]);

    // Retorna as disciplinas encontradas.
    return resultado.rows;
}

// Busca uma disciplina específica pelo ID.
export async function buscarDisciplinaPorId(id) {

    // Consulta a disciplina e o módulo ao qual pertence.
    const resultado = await pool.query(`
        SELECT
            d.id_disciplina,
            d.id_modulo,
            d.nome,
            d.descricao,
            d.slug,
            m.nome AS nome_modulo
        FROM public.disciplinas AS d
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        WHERE d.id_disciplina = $1;
    `, [id]);

    // Retorna somente a primeira disciplina encontrada.
    return resultado.rows[0];
}