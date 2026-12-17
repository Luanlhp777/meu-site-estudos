-- 006_importar_materiais_web1.sql
-- Programação Web I: 30 referências de imagens, em ordem original.
-- Executar como administrador no SQL Editor após as migrações 004 e 005.
BEGIN;

-- Evita importações simultâneas de materiais durante esta carga.
LOCK TABLE public.materiais IN SHARE ROW EXCLUSIVE MODE;

-- Confere as cinco aulas de destino e impede duplicidade.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM (VALUES
            (DATE '2026-04-10'), (DATE '2026-04-17'),
            (DATE '2026-05-08'), (DATE '2026-05-15'),
            (DATE '2026-05-22')
        ) AS datas(data_aula)
        WHERE (SELECT COUNT(*) FROM public.aulas a
               WHERE a.id_disciplina = 1 AND a.data_aula = datas.data_aula) <> 1
    ) THEN
        RAISE EXCEPTION 'Aulas de destino ausentes ou duplicadas.';
    END IF;
    IF EXISTS (SELECT 1 FROM public.materiais m
        JOIN public.aulas a ON a.id_aula = m.id_aula
        WHERE a.id_disciplina = 1) THEN
        RAISE EXCEPTION 'Programação Web I já possui materiais. Revise antes de importar.';
    END IF;
END $$;

-- Localiza o ID da aula pela disciplina e data, sem fixar IDs gerados.
INSERT INTO public.materiais (id_aula, tipo, titulo, url, ordem)
SELECT a.id_aula, 'imagem', v.titulo, v.url, v.ordem
FROM (VALUES
    (DATE '2026-04-10', 1, '1004img1.png', '../../images/imgWeb/1004img1.png'),
    (DATE '2026-04-10', 2, '1004img2.png', '../../images/imgWeb/1004img2.png'),
    (DATE '2026-04-17', 1, 'locadoraHTML.png', '../../images/imgWeb/locadoraHTML.png'),
    (DATE '2026-04-17', 2, 'locadoraJS.png', '../../images/imgWeb/locadoraJS.png'),
    (DATE '2026-04-17', 3, 'locadoraWEB.png', '../../images/imgWeb/locadoraWEB.png'),
    (DATE '2026-04-17', 4, 'revendaHTML.png', '../../images/imgWeb/revendaHTML.png'),
    (DATE '2026-04-17', 5, 'revendaJS.png', '../../images/imgWeb/revendaJS.png'),
    (DATE '2026-04-17', 6, 'revendaWEB.png', '../../images/imgWeb/revendaWEB.png'),
    (DATE '2026-04-17', 7, 'restauranteHTML.png', '../../images/imgWeb/restauranteHTML.png'),
    (DATE '2026-04-17', 8, 'restauranteJS.png', '../../images/imgWeb/restauranteJS.png'),
    (DATE '2026-04-17', 9, 'restauranteWEB.png', '../../images/imgWeb/restauranteWEB.png'),
    (DATE '2026-05-08', 1, 'caixaEletronicoHTML.png', '../../images/imgWeb/caixaEletronicoHTML.png'),
    (DATE '2026-05-08', 2, 'caixaEletronicojs.png', '../../images/imgWeb/caixaEletronicojs.png'),
    (DATE '2026-05-08', 3, 'calculoMediaHTML.png', '../../images/imgWeb/calculoMediaHTML.png'),
    (DATE '2026-05-08', 4, 'calculoMediaJS.png', '../../images/imgWeb/calculoMediaJS.png'),
    (DATE '2026-05-08', 5, 'calculoPesoHTML.png', '../../images/imgWeb/calculoPesoHTML.png'),
    (DATE '2026-05-08', 6, 'calculoPesoJS.png', '../../images/imgWeb/calculoPesoJS.png'),
    (DATE '2026-05-08', 7, 'contaMesHTML.png', '../../images/imgWeb/contaMesHTML.png'),
    (DATE '2026-05-08', 8, 'contaMesJS.png', '../../images/imgWeb/contaMesJS.png'),
    (DATE '2026-05-15', 1, 'preferencialClinica.png', '../../images/imgWeb/preferencialClinica.png'),
    (DATE '2026-05-15', 2, 'preferencialClinicaHTML.png', '../../images/imgWeb/preferencialClinicaHTML.png'),
    (DATE '2026-05-15', 3, 'preferencialClinicaJS.png', '../../images/imgWeb/preferencialClinicaJS.png'),
    (DATE '2026-05-15', 4, 'revendaAnoFabricacao.png', '../../images/imgWeb/revendaAnoFabricacao.png'),
    (DATE '2026-05-15', 5, 'revendaAnoFabricacaoHTML.png', '../../images/imgWeb/revendaAnoFabricacaoHTML.png'),
    (DATE '2026-05-15', 6, 'revendaAnoFabricacaoJS.png', '../../images/imgWeb/revendaAnoFabricacaoJS.png'),
    (DATE '2026-05-22', 1, 'programaSenhaHTML.png', '../../images/imgWeb/programaSenhaHTML.png'),
    (DATE '2026-05-22', 2, 'programaSenhaJS.png', '../../images/imgWeb/programaSenhaJS.png'),
    (DATE '2026-05-22', 3, 'programaCaixaHTML.png', '../../images/imgWeb/programaCaixaHTML.png'),
    (DATE '2026-05-22', 4, 'programaCaixaJS1.png', '../../images/imgWeb/programaCaixaJS1.png'),
    (DATE '2026-05-22', 5, 'programaCaixaJS2.png', '../../images/imgWeb/programaCaixaJS2.png')
) AS v(data_aula, ordem, titulo, url)
JOIN public.aulas a ON a.id_disciplina = 1 AND a.data_aula = v.data_aula;

-- Confere a quantidade e a sequência por aula antes de confirmar.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM (VALUES
            (DATE '2026-04-10', 2), (DATE '2026-04-17', 9),
            (DATE '2026-05-08', 8), (DATE '2026-05-15', 6),
            (DATE '2026-05-22', 5)
        ) AS esperado(data_aula, quantidade)
        JOIN public.aulas a ON a.id_disciplina = 1 AND a.data_aula = esperado.data_aula
        LEFT JOIN public.materiais m ON m.id_aula = a.id_aula
        GROUP BY a.id_aula, esperado.quantidade
        HAVING COUNT(m.id_material) <> esperado.quantidade
            OR COUNT(DISTINCT m.ordem) <> esperado.quantidade
            OR MIN(m.ordem) <> 1 OR MAX(m.ordem) <> esperado.quantidade
    ) OR (SELECT COUNT(*) FROM public.materiais m JOIN public.aulas a
          ON a.id_aula = m.id_aula WHERE a.id_disciplina = 1) <> 30 THEN
        RAISE EXCEPTION 'Falha na validação dos 30 materiais.';
    END IF;
END $$;
COMMIT;

-- Resultado esperado: 11 aulas, 30 materiais no total.
SELECT a.id_aula, a.data_aula, a.titulo, COUNT(m.id_material) AS total_materiais
FROM public.aulas a
LEFT JOIN public.materiais m ON m.id_aula = a.id_aula
WHERE a.id_disciplina = 1
GROUP BY a.id_aula, a.data_aula, a.titulo
ORDER BY a.data_aula, a.id_aula;
