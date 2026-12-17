import express from "express";

// Importa o pool de conexões PostgreSQL.
import pool from "./config/postgres.js";

// Importa as rotas da aplicação.
import projetoRoutes from "./routes/projeto.routes.js";
import moduloRoutes from "./routes/modulo.routes.js";
import disciplinaRoutes from "./routes/disciplina.routes.js";
import aulaRoutes from "./routes/aula.routes.js";

// Inicializa a aplicação Express.
const app = express();

// Configura a porta e o endereço do servidor.
const PORT = Number(process.env.PORT || 3000);
const HOST = "127.0.0.1";

// Middleware para interpretar requisições JSON.
app.use(express.json());

// Rotas de projetos.
app.use("/api/projetos", projetoRoutes);

// Rotas de módulos.
app.use("/api/modulos", moduloRoutes);

// Rotas de disciplinas.
app.use("/api/disciplinas", disciplinaRoutes);

// Rotas de aulas.
app.use("/api/aulas", aulaRoutes);

// Rota responsável por verificar se a API está funcionando.
app.get("/", (req, res) => {
    res.status(200).json({
        mensagem: "API do Meu Site de Estudos funcionando!"
    });
});

// Rota responsável por testar a conexão com o PostgreSQL.
app.get("/teste-banco", async (req, res) => {
    try {
        const resultado = await pool.query(`
            SELECT 1 AS conectado;
        `);

        res.status(200).json({
            mensagem: "Conexão com PostgreSQL realizada com sucesso!",
            resultado: resultado.rows
        });

    } catch (erro) {
        console.error("Erro ao conectar com PostgreSQL:", erro);

        res.status(500).json({
            mensagem: "Erro ao conectar com o banco de dados."
        });
    }
});

// Inicializa o servidor HTTP apenas no ambiente local.
app.listen(PORT, HOST, () => {
    console.log(`Servidor rodando em http://${HOST}:${PORT}`);
});