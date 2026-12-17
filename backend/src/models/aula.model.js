// Importa o pool de conexões PostgreSQL.
import pool from "../config/postgres.js";

// Função responsável por listar todas as aulas.
export async function listarAulas() {

    // Consulta as aulas e suas respectivas disciplinas e módulos.
    const resultado = await pool.query(`
        SELECT
            a.id_aula,
            a.id_disciplina,
            a.titulo,
            a.data_aula,
            a.conteudo,
            a.criado_em,
            a.atualizado_em,
            d.nome AS nome_disciplina,
            m.nome AS nome_modulo
        FROM public.aulas AS a
        INNER JOIN public.disciplinas AS d
            ON a.id_disciplina = d.id_disciplina
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        ORDER BY a.data_aula DESC, a.id_aula DESC;
    `);

    // Retorna os registros encontrados.
    return resultado.rows;
}

// Função responsável por listar as aulas de uma disciplina.
export async function listarAulasPorDisciplina(idDisciplina) {

    // Consulta as aulas vinculadas à disciplina informada.
    const resultado = await pool.query(`
        SELECT
            a.id_aula,
            a.id_disciplina,
            a.titulo,
            a.data_aula,
            a.conteudo,
            a.criado_em,
            a.atualizado_em,
            d.nome AS nome_disciplina,
            m.nome AS nome_modulo
        FROM public.aulas AS a
        INNER JOIN public.disciplinas AS d
            ON a.id_disciplina = d.id_disciplina
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        WHERE a.id_disciplina = $1
        ORDER BY a.data_aula DESC, a.id_aula DESC;
    `, [idDisciplina]);

    // Retorna as aulas da disciplina.
    return resultado.rows;
}

// Função responsável por buscar uma aula pelo ID.
export async function buscarAulaPorId(idAula) {

    // Consulta a aula e seus respectivos relacionamentos.
    const resultado = await pool.query(`
        SELECT
            a.id_aula,
            a.id_disciplina,
            a.titulo,
            a.data_aula,
            a.conteudo,
            a.criado_em,
            a.atualizado_em,
            d.nome AS nome_disciplina,
            m.nome AS nome_modulo
        FROM public.aulas AS a
        INNER JOIN public.disciplinas AS d
            ON a.id_disciplina = d.id_disciplina
        INNER JOIN public.modulos AS m
            ON d.id_modulo = m.id_modulo
        WHERE a.id_aula = $1;
    `, [idAula]);

    // Retorna a aula encontrada ou undefined.
    return resultado.rows[0];
}