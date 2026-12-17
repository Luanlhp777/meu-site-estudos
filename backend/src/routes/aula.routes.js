// Importa o Router do Express
import { Router } from "express";

// Importa o Controller de aulas
import { 
    getAulas,
    getAulaPorId
} from "../controllers/aula.controller.js";

// Cria uma instância do Router
const router = Router();

// Define a rota responsável por listar todas as aulas
router.get("/", getAulas);

// Busca uma aula pelo ID
router.get("/:id", getAulaPorId);

// Exporta as rotas para utilização no app.js
export default router;