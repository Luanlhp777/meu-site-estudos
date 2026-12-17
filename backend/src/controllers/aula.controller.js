// Importa as funções responsáveis por consultar as aulas.
import {
    listarAulas,
    listarAulasPorDisciplina,
    buscarAulaPorId
} from "../models/aula.model.js";

// Importa a função responsável por buscar uma disciplina.
import { buscarDisciplinaPorId } from "../models/disciplina.model.js";

// Valida o ID considerando o limite do tipo INTEGER
// utilizado no PostgreSQL.
function validarId(id) {
    return (
        Number.isInteger(id) &&
        id > 0 &&
        id <= 2147483647
    );
}

// Controller responsável por listar todas as aulas.
export async function getAulas(req, res) {
    try {
        // Consulta as aulas no PostgreSQL.
        const aulas = await listarAulas();

        // Retorna as aulas em JSON com status HTTP 200.
        res.status(200).json(aulas);

    } catch (erro) {
        console.error("Erro ao listar aulas:", erro);

        res.status(500).json({
            mensagem: "Erro interno ao buscar aulas."
        });
    }
}

// Controller responsável por listar as aulas de uma disciplina.
export async function getAulasPorDisciplina(req, res) {
    try {
        // Obtém e converte o ID informado na URL.
        const idDisciplina = Number(req.params.id);

        // Valida o identificador antes de consultar o banco.
        if (!validarId(idDisciplina)) {
            return res.status(400).json({
                mensagem: "ID da disciplina inválido."
            });
        }

        // Verifica se a disciplina existe no banco.
        const disciplina = await buscarDisciplinaPorId(
            idDisciplina
        );

        // Retorna HTTP 404 caso a disciplina não exista.
        if (!disciplina) {
            return res.status(404).json({
                mensagem: "Disciplina não encontrada."
            });
        }

        // Consulta as aulas vinculadas à disciplina.
        const aulas = await listarAulasPorDisciplina(
            idDisciplina
        );

        // Retorna as aulas encontradas.
        return res.status(200).json(aulas);

    } catch (erro) {
        console.error("Erro ao listar aulas por disciplina:", erro);

        return res.status(500).json({
            mensagem: "Erro interno ao buscar aulas da disciplina."
        });
    }
}

// Controller responsável por buscar uma aula pelo ID.
export async function getAulaPorId(req, res) {
    try {
        // Obtém e converte o ID informado na URL.
        const idAula = Number(req.params.id);

        // Valida o identificador.
        if (!validarId(idAula)) {
            return res.status(400).json({
                mensagem: "ID da aula inválido."
            });
        }

        // Busca a aula no PostgreSQL.
        const aula = await buscarAulaPorId(idAula);

        // Verifica se a aula existe.
        if (!aula) {
            return res.status(404).json({
                mensagem: "Aula não encontrada."
            });
        }

        // Retorna a aula encontrada.
        return res.status(200).json(aula);

    } catch (erro) {
        console.error("Erro ao buscar aula por ID:", erro);

        return res.status(500).json({
            mensagem: "Erro interno ao buscar aula."
        });
    }
}