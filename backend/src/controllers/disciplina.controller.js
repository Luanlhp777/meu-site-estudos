// Importa as funções responsáveis por consultar as disciplinas.
import {
    listarDisciplina,
    listarDisciplinasPorModulo,
    buscarDisciplinaPorId
} from "../models/disciplina.model.js";

// Importa a função que busca um módulo pelo ID.
import { buscarModuloPorId } from "../models/modulo.model.js";

// Valida o ID considerando o limite do tipo INTEGER
// utilizado no PostgreSQL.
function validarId(id) {
    return (
        Number.isInteger(id) &&
        id > 0 &&
        id <= 2147483647
    );
}

// Controller responsável por listar todas as disciplinas.
export async function getDisciplinas(req, res) {
    try {
        // Consulta as disciplinas no PostgreSQL.
        const disciplinas = await listarDisciplina();

        // Retorna as disciplinas em JSON com status HTTP 200.
        res.status(200).json(disciplinas);

    } catch (erro) {
        console.error("Erro ao listar disciplinas:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar disciplinas."
        });
    }
}

// Controller responsável por listar disciplinas de um módulo.
export async function getDisciplinasPorModulo(req, res) {
    try {
        // Obtém e converte o ID informado na URL.
        const idModulo = Number(req.params.id);

        // Valida o identificador antes de consultar o banco.
        if (!validarId(idModulo)) {
            return res.status(400).json({
                mensagem: "ID do módulo inválido."
            });
        }

        // Verifica se o módulo informado existe no banco.
        const modulo = await buscarModuloPorId(idModulo);

        // Se o módulo não existir, retorna HTTP 404.
        if (!modulo) {
            return res.status(404).json({
                mensagem: "Módulo não encontrado."
            });
        }

        // Consulta as disciplinas pertencentes ao módulo.
        const disciplinas = await listarDisciplinasPorModulo(
            idModulo
        );

        // Retorna as disciplinas encontradas.
        res.status(200).json(disciplinas);

    } catch (erro) {
        console.error("Erro ao buscar disciplinas do módulo:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar disciplinas do módulo."
        });
    }
}

// Controller responsável por buscar uma disciplina pelo ID.
export async function getDisciplinaPorId(req, res) {
    try {
        // Obtém e converte o ID informado na URL.
        const idDisciplina = Number(req.params.id);

        // Valida o identificador.
        if (!validarId(idDisciplina)) {
            return res.status(400).json({
                mensagem: "ID da disciplina inválido."
            });
        }

        // Consulta a disciplina no PostgreSQL.
        const disciplina = await buscarDisciplinaPorId(
            idDisciplina
        );

        // Verifica se a disciplina foi encontrada.
        if (!disciplina) {
            return res.status(404).json({
                mensagem: "Disciplina não encontrada."
            });
        }

        // Retorna a disciplina encontrada.
        res.status(200).json(disciplina);

    } catch (erro) {
        console.error("Erro ao buscar disciplina:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar disciplina."
        });
    }
}