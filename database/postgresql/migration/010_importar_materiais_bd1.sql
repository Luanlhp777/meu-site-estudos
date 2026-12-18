-- 010_importar_materiais_bd1.sql
-- Banco de Dados I (disciplina 3): 21 imagens do arquivo bd.js.
BEGIN;

-- Evita importações concorrentes e duplicadas.
LOCK TABLE public.aulas IN SHARE MODE;
LOCK TABLE public.materiais IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE tmp_materiais_bd1 (
    data_aula DATE NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    url VARCHAR(500) NOT NULL,
    ordem SMALLINT NOT NULL CHECK (ordem > 0),
    PRIMARY KEY (data_aula, ordem)
) ON COMMIT DROP;

INSERT INTO tmp_materiais_bd1 (data_aula, titulo, url, ordem) VALUES
    (DATE '2026-03-09', 'derLivro.png', '../../images/imgBd/derLivro.png', 1),
    (DATE '2026-03-09', 'derConsulta.png', '../../images/imgBd/derConsulta.png', 2),
    (DATE '2026-03-30', 'imgBanco1.png', '../../images/imgBd/imgBanco1.png', 1),
    (DATE '2026-03-30', 'imgBanco2.png', '../../images/imgBd/imgBanco2.png', 2),
    (DATE '2026-03-30', 'imgBanco3.png', '../../images/imgBd/imgBanco3.png', 3),
    (DATE '2026-03-30', 'imgBanco4.png', '../../images/imgBd/imgBanco4.png', 4),
    (DATE '2026-03-30', 'imgBanco5.png', '../../images/imgBd/imgBanco5.png', 5),
    (DATE '2026-04-06', '0604img1.png', '../../images/imgBd/0604img1.png', 1),
    (DATE '2026-04-06', '0604img2.png', '../../images/imgBd/0604img2.png', 2),
    (DATE '2026-04-06', '0604img3.png', '../../images/imgBd/0604img3.png', 3),
    (DATE '2026-04-06', '0604img4.png', '../../images/imgBd/0604img4.png', 4),
    (DATE '2026-04-06', '0604img5.png', '../../images/imgBd/0604img5.png', 5),
    (DATE '2026-04-06', '0604img6.png', '../../images/imgBd/0604img6.png', 6),
    (DATE '2026-04-06', '0604img7.png', '../../images/imgBd/0604img7.png', 7),
    (DATE '2026-04-06', '0604img8.png', '../../images/imgBd/0604img8.png', 8),
    (DATE '2026-04-13', '1304img1.png', '../../images/imgBd/1304img1.png', 1),
    (DATE '2026-04-13', '1304img2.png', '../../images/imgBd/1304img2.png', 2),
    (DATE '2026-04-13', '1304img3.png', '../../images/imgBd/1304img3.png', 3),
    (DATE '2026-04-27', '2704img1.png', '../../images/imgBd/2704img1.png', 1),
    (DATE '2026-04-27', '2704img2.png', '../../images/imgBd/2704img2.png', 2),
    (DATE '2026-05-04', '0405img1.png', '../../images/imgBd/0405img1.png', 1);

DO $validacao$
BEGIN
    IF (SELECT COUNT(*) FROM public.aulas WHERE id_disciplina = 3) <> 12 THEN
        RAISE EXCEPTION 'Esperadas 12 aulas da disciplina 3';
    END IF;
    IF EXISTS (SELECT 1 FROM public.materiais m JOIN public.aulas a USING (id_aula) WHERE a.id_disciplina = 3) THEN
        RAISE EXCEPTION 'Disciplina 3 ja possui materiais';
    END IF;
    IF EXISTS (
        SELECT 1 FROM tmp_materiais_bd1 t
        WHERE (SELECT COUNT(*) FROM public.aulas a WHERE a.id_disciplina = 3 AND a.data_aula = t.data_aula) <> 1
    ) THEN
        RAISE EXCEPTION 'Data de aula ausente ou ambigua';
    END IF;
END;
$validacao$;

-- Vincula cada imagem pela disciplina e data, sem fixar IDs.
INSERT INTO public.materiais (id_aula, tipo, titulo, url, ordem)
SELECT a.id_aula, 'imagem', t.titulo, t.url, t.ordem
FROM tmp_materiais_bd1 t
JOIN public.aulas a ON a.id_disciplina = 3 AND a.data_aula = t.data_aula
ORDER BY t.data_aula, t.ordem;

DO $validacao$
BEGIN
    IF (SELECT COUNT(*) FROM public.materiais m JOIN public.aulas a USING (id_aula) WHERE a.id_disciplina = 3) <> 21 THEN
        RAISE EXCEPTION 'Quantidade de materiais incorreta';
    END IF;
    IF EXISTS (
        SELECT 1 FROM tmp_materiais_bd1 t
        JOIN public.aulas a ON a.id_disciplina = 3 AND a.data_aula = t.data_aula
        WHERE NOT EXISTS (SELECT 1 FROM public.materiais m WHERE m.id_aula = a.id_aula AND m.tipo = 'imagem' AND m.titulo = t.titulo AND m.url = t.url AND m.ordem = t.ordem)
    ) THEN
        RAISE EXCEPTION 'Material divergente da origem';
    END IF;
END;
$validacao$;

COMMIT;

-- Conferencia final, incluindo aulas sem imagens.
SELECT a.id_aula, a.data_aula, a.titulo, COUNT(m.id_material) AS total_materiais
FROM public.aulas a
LEFT JOIN public.materiais m ON m.id_aula = a.id_aula
WHERE a.id_disciplina = 3
GROUP BY a.id_aula, a.data_aula, a.titulo
ORDER BY a.data_aula;
