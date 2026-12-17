import { Router } from "express";

import { 
    getDisciplinas,
    getDisciplinaPorId
} from "../controllers/disciplina.controller.js";

// Importa o Controller de aulas por disciplina
import { getAulasPorDisciplina } from "../controllers/aula.controller.js";

const router = Router();

// Lista todas as disciplinas
router.get("/", getDisciplinas);

// Busca uma disciplina específica pelo ID
router.get("/:id", getDisciplinaPorId);

// Lista todas as aulas de uma determinada disciplina
router.get("/:id/aulas", getAulasPorDisciplina);

export default router;