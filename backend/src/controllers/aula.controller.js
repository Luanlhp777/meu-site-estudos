// Importa a função responsável por consultar as aulas no banco
import { 
    listarAulas,
    listarAulasPorDisciplina,
    buscarAulaPorId
} from "../models/aula.model.js";

// Importa a função responsável por buscar uma disciplina
import { buscarDisciplinaPorId } from "../models/disciplina.model.js";

// Controller responsável por listar todas as aulas
export async function getAulas(req, res) {
    try {
        // Chama o Model e aguarda o resultado da consulta
        const aulas = await listarAulas();

        // Retorna as aulas em JSON com status HTTP 200
        res.status(200).json(aulas);

    } catch (erro) {
        // Registra o erro no terminal para diagnóstico
        console.error("Erro ao listar aulas:", erro);

        // Retorna uma resposta HTTP 500 ao cliente
        res.status(500).json({
            mensagem: "Erro interno ao buscar aulas."
        });
    }
}

// Controller responsável por listar as aulas de uma disciplina
export async function getAulasPorDisciplina(req, res) {
    try {
        // Captura o ID informado na URL
        const idDisciplina = Number(req.params.id);

        // Valida se o ID é um número inteiro positivo e seguro
        if (!Number.isSafeInteger(idDisciplina) || idDisciplina <= 0) {
            return res.status(400).json({
                mensagem: "O ID da disciplina deve ser um número inteiro positivo."
            });
        }

        // Verifica se a disciplina existe no banco de dados
        const disciplina = await buscarDisciplinaPorId(idDisciplina);

        // Retorna HTTP 404 caso a disciplina não exista
        if (!disciplina) {
            return res.status(404).json({
                mensagem: "Disciplina não encontrada."
            });
        }

        // Consulta as aulas vinculadas à disciplina
        const aulas = await listarAulasPorDisciplina(idDisciplina);

        // Retorna as aulas encontradas
        return res.status(200).json(aulas);

    } catch (erro) {
        // Registra o erro no terminal para diagnóstico
        console.error("Erro ao listar aulas por disciplina:", erro);

        // Retorna HTTP 500 caso ocorra uma falha interna
        return res.status(500).json({
            mensagem: "Erro interno ao buscar aulas da disciplina."
        });
    }
}

// Controller responsável por buscar uma aula pelo ID
export async function getAulaPorId(req, res) {
    try {
        // Captura o ID informado na URL
        const idAula = Number(req.params.id);

        // Valida se o ID é um número inteiro positivo e seguro
        if (!Number.isSafeInteger(idAula) || idAula <= 0) {
            return res.status(400).json({
                mensagem: "O ID da aula deve ser um número inteiro positivo."
            });
        }

        // Busca a aula no banco de dados
        const aula = await buscarAulaPorId(idAula);

        // Verifica se a aula existe
        if (!aula) {
            return res.status(404).json({
                mensagem: "Aula não encontrada."
            });
        }

        // Retorna a aula encontrada
        return res.status(200).json(aula);

    } catch (erro) {
        // Registra o erro no terminal para diagnóstico
        console.error("Erro ao buscar aula por ID:", erro);

        // Retorna HTTP 500 caso ocorra uma falha interna
        return res.status(500).json({
            mensagem: "Erro interno ao buscar aula."
        });
    }
}