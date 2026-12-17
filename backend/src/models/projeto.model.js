// Importa o pool de conexões PostgreSQL.
import pool from "../config/postgres.js";

// Lista todos os projetos cadastrados.
export async function listarProjetos() {

    const resultado = await pool.query(`
        SELECT
            id_projeto,
            nome,
            slug,
            descricao_curta,
            descricao_completa,
            url_repositorio,
            url_site,
            destaque,
            status,
            criado_em,
            atualizado_em
        FROM public.projetos
        ORDER BY id_projeto DESC;
    `);

    return resultado.rows;
}

// Busca um projeto específico pelo ID.
export async function buscarProjetoPorId(id) {

    const resultado = await pool.query(`
        SELECT
            id_projeto,
            nome,
            slug,
            descricao_curta,
            descricao_completa,
            url_repositorio,
            url_site,
            destaque,
            status,
            criado_em,
            atualizado_em
        FROM public.projetos
        WHERE id_projeto = $1;
    `, [id]);

    return resultado.rows[0];
}

// Cadastra um novo projeto.
export async function criarProjeto(projeto) {

    const {
        nome,
        slug,
        descricao_curta,
        descricao_completa,
        url_repositorio,
        url_site,
        destaque,
        status
    } = projeto;

    const resultado = await pool.query(`
        INSERT INTO public.projetos (
            nome,
            slug,
            descricao_curta,
            descricao_completa,
            url_repositorio,
            url_site,
            destaque,
            status
        )
        VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
        RETURNING id_projeto;
    `, [
        nome,
        slug,
        descricao_curta,
        descricao_completa,
        url_repositorio,
        url_site,
        destaque,
        status
    ]);

    // Retorna o identificador gerado pelo PostgreSQL
    // juntamente com os dados do projeto.
    return {
        ...projeto,
        id_projeto: resultado.rows[0].id_projeto
    };
}

// Atualiza um projeto existente.
export async function atualizarProjeto(id, projeto) {

    const {
        nome,
        slug,
        descricao_curta,
        descricao_completa,
        url_repositorio,
        url_site,
        destaque,
        status
    } = projeto;

    const resultado = await pool.query(`
        UPDATE public.projetos
        SET
            nome = $1,
            slug = $2,
            descricao_curta = $3,
            descricao_completa = $4,
            url_repositorio = $5,
            url_site = $6,
            destaque = $7,
            status = $8
        WHERE id_projeto = $9;
    `, [
        nome,
        slug,
        descricao_curta,
        descricao_completa,
        url_repositorio,
        url_site,
        destaque,
        status,
        id
    ]);

    // Retorna a quantidade de registros afetados.
    return resultado.rowCount;
}

// Exclui um projeto pelo ID.
export async function excluirProjeto(id) {

    const resultado = await pool.query(`
        DELETE FROM public.projetos
        WHERE id_projeto = $1;
    `, [id]);

    // Retorna a quantidade de registros excluídos.
    return resultado.rowCount;
}