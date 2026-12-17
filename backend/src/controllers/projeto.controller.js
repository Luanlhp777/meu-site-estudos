import {
    listarProjetos,
    buscarProjetoPorId,
    criarProjeto,
    atualizarProjeto,
    excluirProjeto
} from "../models/projeto.model.js";

// Valida o ID considerando o limite do tipo INTEGER
// utilizado no PostgreSQL.
function validarId(id) {
    return (
        Number.isInteger(id) &&
        id > 0 &&
        id <= 2147483647
    );
}

// Verifica se o campo contém um texto não vazio.
function validarTexto(valor) {
    return typeof valor === "string" &&
        valor.trim().length > 0;
}

// Lista todos os projetos.
export async function getProjetos(req, res) {
    try {
        const projetos = await listarProjetos();

        res.status(200).json(projetos);

    } catch (erro) {
        console.error("Erro ao buscar projetos:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar projetos."
        });
    }
}

// Busca um projeto pelo ID.
export async function getProjetoPorId(req, res) {
    try {
        const id = Number(req.params.id);

        if (!validarId(id)) {
            return res.status(400).json({
                mensagem: "ID do projeto inválido."
            });
        }

        const projeto = await buscarProjetoPorId(id);

        if (!projeto) {
            return res.status(404).json({
                mensagem: "Projeto não encontrado."
            });
        }

        res.status(200).json(projeto);

    } catch (erro) {
        console.error("Erro ao buscar projeto:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar projeto."
        });
    }
}

// Cadastra um novo projeto.
export async function postProjeto(req, res) {
    try {
        const {
            nome,
            slug,
            descricao_curta,
            descricao_completa = null,
            url_repositorio = null,
            url_site = null,
            destaque = false,
            status = "Em desenvolvimento"
        } = req.body ?? {};

        // Valida os campos obrigatórios.
        if (
            !validarTexto(nome) ||
            !validarTexto(slug) ||
            !validarTexto(descricao_curta)
        ) {
            return res.status(400).json({
                mensagem: "Nome, slug e descrição curta são obrigatórios."
            });
        }

        // Valida o campo booleano.
        if (typeof destaque !== "boolean") {
            return res.status(400).json({
                mensagem: "O campo destaque deve ser true ou false."
            });
        }

        const projeto = {
            nome,
            slug,
            descricao_curta,
            descricao_completa,
            url_repositorio,
            url_site,
            destaque,
            status
        };

        const novoProjeto = await criarProjeto(projeto);

        res.status(201).json(novoProjeto);

    } catch (erro) {
        console.error("Erro ao criar projeto:", erro);

        // PostgreSQL: violação de restrição UNIQUE.
        if (erro.code === "23505") {
            return res.status(409).json({
                mensagem: "Já existe um projeto com esse slug."
            });
        }

        res.status(500).json({
            mensagem: "Erro interno ao criar projeto."
        });
    }
}

// Atualiza um projeto existente.
export async function putProjeto(req, res) {
    try {
        const id = Number(req.params.id);

        if (!validarId(id)) {
            return res.status(400).json({
                mensagem: "ID do projeto inválido."
            });
        }

        const {
            nome,
            slug,
            descricao_curta,
            descricao_completa = null,
            url_repositorio = null,
            url_site = null,
            destaque = false,
            status = "Em desenvolvimento"
        } = req.body ?? {};

        // Valida os campos obrigatórios.
        if (
            !validarTexto(nome) ||
            !validarTexto(slug) ||
            !validarTexto(descricao_curta)
        ) {
            return res.status(400).json({
                mensagem: "Nome, slug e descrição curta são obrigatórios."
            });
        }

        // Valida o campo booleano.
        if (typeof destaque !== "boolean") {
            return res.status(400).json({
                mensagem: "O campo destaque deve ser true ou false."
            });
        }

        const projeto = {
            nome,
            slug,
            descricao_curta,
            descricao_completa,
            url_repositorio,
            url_site,
            destaque,
            status
        };

        const linhasAfetadas = await atualizarProjeto(id, projeto);

        if (linhasAfetadas === 0) {
            return res.status(404).json({
                mensagem: "Projeto não encontrado."
            });
        }

        res.status(200).json({
            mensagem: "Projeto atualizado com sucesso."
        });

    } catch (erro) {
        console.error("Erro ao atualizar projeto:", erro);

        // PostgreSQL: violação de restrição UNIQUE.
        if (erro.code === "23505") {
            return res.status(409).json({
                mensagem: "Já existe um projeto com esse slug."
            });
        }

        res.status(500).json({
            mensagem: "Erro interno ao atualizar projeto."
        });
    }
}

// Exclui um projeto existente.
export async function deleteProjeto(req, res) {
    try {
        const id = Number(req.params.id);

        if (!validarId(id)) {
            return res.status(400).json({
                mensagem: "ID do projeto inválido."
            });
        }

        const linhasAfetadas = await excluirProjeto(id);

        if (linhasAfetadas === 0) {
            return res.status(404).json({
                mensagem: "Projeto não encontrado."
            });
        }

        res.status(200).json({
            mensagem: "Projeto excluído com sucesso."
        });

    } catch (erro) {
        console.error("Erro ao excluir projeto:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao excluir projeto."
        });
    }
}