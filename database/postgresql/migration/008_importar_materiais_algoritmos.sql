-- 008_importar_materiais_algoritmos.sql
-- Programação e Algoritmos: 84 referências de imagens, em ordem original.
-- Executar como administrador no SQL Editor após as migrações 005 e 007.
BEGIN;

-- Evita importações simultâneas de materiais durante esta carga.
LOCK TABLE public.materiais IN SHARE ROW EXCLUSIVE MODE;

-- Confere as treze aulas de destino e impede duplicidade.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM (VALUES
            (DATE '2026-02-24'),
            (DATE '2026-02-25'),
            (DATE '2026-03-03'),
            (DATE '2026-03-04'),
            (DATE '2026-03-10'),
            (DATE '2026-03-11'),
            (DATE '2026-03-17'),
            (DATE '2026-03-24'),
            (DATE '2026-03-25'),
            (DATE '2026-03-31'),
            (DATE '2026-04-01'),
            (DATE '2026-04-07'),
            (DATE '2026-04-15')
        ) AS datas(data_aula)
        WHERE (SELECT COUNT(*) FROM public.aulas a
               WHERE a.id_disciplina = 2 AND a.data_aula = datas.data_aula) <> 1
    ) THEN
        RAISE EXCEPTION 'Aulas de destino ausentes ou duplicadas.';
    END IF;
    IF EXISTS (SELECT 1 FROM public.materiais m
        JOIN public.aulas a ON a.id_aula = m.id_aula
        WHERE a.id_disciplina = 2) THEN
        RAISE EXCEPTION 'Programação e Algoritmos já possui materiais. Revise antes de importar.';
    END IF;
END $$;

-- Localiza o ID da aula pela disciplina e data, sem fixar IDs gerados.
INSERT INTO public.materiais (id_aula, tipo, titulo, url, ordem)
SELECT a.id_aula, 'imagem', v.titulo, v.url, v.ordem
FROM (VALUES
    (DATE '2026-02-24', 1, '2402img1.png', '../../images/imgAlgoritmos/2402img1.png'),
    (DATE '2026-02-24', 2, '2402img2.png', '../../images/imgAlgoritmos/2402img2.png'),
    (DATE '2026-02-24', 3, '2402img3.png', '../../images/imgAlgoritmos/2402img3.png'),
    (DATE '2026-02-25', 1, '2502img1.png', '../../images/imgAlgoritmos/2502img1.png'),
    (DATE '2026-02-25', 2, '2502img2.png', '../../images/imgAlgoritmos/2502img2.png'),
    (DATE '2026-02-25', 3, '2502img3.png', '../../images/imgAlgoritmos/2502img3.png'),
    (DATE '2026-02-25', 4, '2502img4.png', '../../images/imgAlgoritmos/2502img4.png'),
    (DATE '2026-03-03', 1, '0303img1.png', '../../images/imgAlgoritmos/0303img1.png'),
    (DATE '2026-03-03', 2, '0303img2.png', '../../images/imgAlgoritmos/0303img2.png'),
    (DATE '2026-03-03', 3, '0303img3.png', '../../images/imgAlgoritmos/0303img3.png'),
    (DATE '2026-03-04', 1, '0403img1.png', '../../images/imgAlgoritmos/0403img1.png'),
    (DATE '2026-03-04', 2, '0403img2.png', '../../images/imgAlgoritmos/0403img2.png'),
    (DATE '2026-03-10', 1, '1003img1.png', '../../images/imgAlgoritmos/1003img1.png'),
    (DATE '2026-03-10', 2, '1003img2.png', '../../images/imgAlgoritmos/1003img2.png'),
    (DATE '2026-03-11', 1, '1103img1.png', '../../images/imgAlgoritmos/1103img1.png'),
    (DATE '2026-03-11', 2, '1103img2.png', '../../images/imgAlgoritmos/1103img2.png'),
    (DATE '2026-03-11', 3, '1103img3.png', '../../images/imgAlgoritmos/1103img3.png'),
    (DATE '2026-03-11', 4, '1103img4.png', '../../images/imgAlgoritmos/1103img4.png'),
    (DATE '2026-03-11', 5, '1103img5.png', '../../images/imgAlgoritmos/1103img5.png'),
    (DATE '2026-03-11', 6, '1103img6.png', '../../images/imgAlgoritmos/1103img6.png'),
    (DATE '2026-03-17', 1, '1703img1.png', '../../images/imgAlgoritmos/1703img1.png'),
    (DATE '2026-03-17', 2, '1703img2.png', '../../images/imgAlgoritmos/1703img2.png'),
    (DATE '2026-03-17', 3, '1703img3.png', '../../images/imgAlgoritmos/1703img3.png'),
    (DATE '2026-03-17', 4, '1703img4.png', '../../images/imgAlgoritmos/1703img4.png'),
    (DATE '2026-03-17', 5, '1703img5.png', '../../images/imgAlgoritmos/1703img5.png'),
    (DATE '2026-03-17', 6, '1703img6.png', '../../images/imgAlgoritmos/1703img6.png'),
    (DATE '2026-03-17', 7, '1703img7.png', '../../images/imgAlgoritmos/1703img7.png'),
    (DATE '2026-03-17', 8, '1703img8.png', '../../images/imgAlgoritmos/1703img8.png'),
    (DATE '2026-03-17', 9, '1703img9.png', '../../images/imgAlgoritmos/1703img9.png'),
    (DATE '2026-03-17', 10, '1703img10.png', '../../images/imgAlgoritmos/1703img10.png'),
    (DATE '2026-03-24', 1, '2403img1.png', '../../images/imgAlgoritmos/2403img1.png'),
    (DATE '2026-03-24', 2, '2403img2.png', '../../images/imgAlgoritmos/2403img2.png'),
    (DATE '2026-03-24', 3, '2403img3.png', '../../images/imgAlgoritmos/2403img3.png'),
    (DATE '2026-03-24', 4, '2403img4.png', '../../images/imgAlgoritmos/2403img4.png'),
    (DATE '2026-03-24', 5, '2403img5.png', '../../images/imgAlgoritmos/2403img5.png'),
    (DATE '2026-03-24', 6, '2403img6.png', '../../images/imgAlgoritmos/2403img6.png'),
    (DATE '2026-03-25', 1, '2503img1.png', '../../images/imgAlgoritmos/2503img1.png'),
    (DATE '2026-03-25', 2, '2503img2.png', '../../images/imgAlgoritmos/2503img2.png'),
    (DATE '2026-03-25', 3, '2503img3.png', '../../images/imgAlgoritmos/2503img3.png'),
    (DATE '2026-03-25', 4, '2503img4.png', '../../images/imgAlgoritmos/2503img4.png'),
    (DATE '2026-03-25', 5, '2503img5.png', '../../images/imgAlgoritmos/2503img5.png'),
    (DATE '2026-03-25', 6, '2503img6.png', '../../images/imgAlgoritmos/2503img6.png'),
    (DATE '2026-03-25', 7, '2503img7.png', '../../images/imgAlgoritmos/2503img7.png'),
    (DATE '2026-03-25', 8, '2503img8.png', '../../images/imgAlgoritmos/2503img8.png'),
    (DATE '2026-03-25', 9, '2503img9.png', '../../images/imgAlgoritmos/2503img9.png'),
    (DATE '2026-03-25', 10, '2503img10.png', '../../images/imgAlgoritmos/2503img10.png'),
    (DATE '2026-03-31', 1, '3103img1.png', '../../images/imgAlgoritmos/3103img1.png'),
    (DATE '2026-03-31', 2, '3103img2.png', '../../images/imgAlgoritmos/3103img2.png'),
    (DATE '2026-03-31', 3, '3103img3.png', '../../images/imgAlgoritmos/3103img3.png'),
    (DATE '2026-03-31', 4, '3103img4.png', '../../images/imgAlgoritmos/3103img4.png'),
    (DATE '2026-03-31', 5, '3103img5.png', '../../images/imgAlgoritmos/3103img5.png'),
    (DATE '2026-03-31', 6, '3103img6.png', '../../images/imgAlgoritmos/3103img6.png'),
    (DATE '2026-03-31', 7, '3103img7.png', '../../images/imgAlgoritmos/3103img7.png'),
    (DATE '2026-03-31', 8, '3103img8.png', '../../images/imgAlgoritmos/3103img8.png'),
    (DATE '2026-04-01', 1, '0104img1.png', '../../images/imgAlgoritmos/0104img1.png'),
    (DATE '2026-04-01', 2, '0104img2.png', '../../images/imgAlgoritmos/0104img2.png'),
    (DATE '2026-04-01', 3, '0104img3.png', '../../images/imgAlgoritmos/0104img3.png'),
    (DATE '2026-04-01', 4, '0104img4.png', '../../images/imgAlgoritmos/0104img4.png'),
    (DATE '2026-04-01', 5, '0104img5.png', '../../images/imgAlgoritmos/0104img5.png'),
    (DATE '2026-04-01', 6, '0104img6.png', '../../images/imgAlgoritmos/0104img6.png'),
    (DATE '2026-04-01', 7, '0104img7.png', '../../images/imgAlgoritmos/0104img7.png'),
    (DATE '2026-04-01', 8, '0104img8.png', '../../images/imgAlgoritmos/0104img8.png'),
    (DATE '2026-04-07', 1, '0704img1.png', '../../images/imgAlgoritmos/0704img1.png'),
    (DATE '2026-04-07', 2, '0704img2.png', '../../images/imgAlgoritmos/0704img2.png'),
    (DATE '2026-04-07', 3, '0704img3.png', '../../images/imgAlgoritmos/0704img3.png'),
    (DATE '2026-04-07', 4, '0704img4.png', '../../images/imgAlgoritmos/0704img4.png'),
    (DATE '2026-04-07', 5, '0704img5.png', '../../images/imgAlgoritmos/0704img5.png'),
    (DATE '2026-04-07', 6, '0704img6.png', '../../images/imgAlgoritmos/0704img6.png'),
    (DATE '2026-04-07', 7, '0704img7.png', '../../images/imgAlgoritmos/0704img7.png'),
    (DATE '2026-04-07', 8, '0704img8.png', '../../images/imgAlgoritmos/0704img8.png'),
    (DATE '2026-04-07', 9, '0704img9.png', '../../images/imgAlgoritmos/0704img9.png'),
    (DATE '2026-04-07', 10, '0704img10.png', '../../images/imgAlgoritmos/0704img10.png'),
    (DATE '2026-04-15', 1, '1504img1.png', '../../images/imgAlgoritmos/1504img1.png'),
    (DATE '2026-04-15', 2, '1504img2.png', '../../images/imgAlgoritmos/1504img2.png'),
    (DATE '2026-04-15', 3, '1504img3.png', '../../images/imgAlgoritmos/1504img3.png'),
    (DATE '2026-04-15', 4, '1504img4.png', '../../images/imgAlgoritmos/1504img4.png'),
    (DATE '2026-04-15', 5, '1504img5.png', '../../images/imgAlgoritmos/1504img5.png'),
    (DATE '2026-04-15', 6, '1504img6.png', '../../images/imgAlgoritmos/1504img6.png'),
    (DATE '2026-04-15', 7, '1504img7.png', '../../images/imgAlgoritmos/1504img7.png'),
    (DATE '2026-04-15', 8, '1504img8.png', '../../images/imgAlgoritmos/1504img8.png'),
    (DATE '2026-04-15', 9, '1504img9.png', '../../images/imgAlgoritmos/1504img9.png'),
    (DATE '2026-04-15', 10, '1504img10.png', '../../images/imgAlgoritmos/1504img10.png'),
    (DATE '2026-04-15', 11, '1504img11.png', '../../images/imgAlgoritmos/1504img11.png'),
    (DATE '2026-04-15', 12, '1504img12.png', '../../images/imgAlgoritmos/1504img12.png')
) AS v(data_aula, ordem, titulo, url)
JOIN public.aulas a ON a.id_disciplina = 2 AND a.data_aula = v.data_aula;

-- Confere a quantidade e a sequência por aula antes de confirmar.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM (VALUES
            (DATE '2026-02-24', 3),
            (DATE '2026-02-25', 4),
            (DATE '2026-03-03', 3),
            (DATE '2026-03-04', 2),
            (DATE '2026-03-10', 2),
            (DATE '2026-03-11', 6),
            (DATE '2026-03-17', 10),
            (DATE '2026-03-24', 6),
            (DATE '2026-03-25', 10),
            (DATE '2026-03-31', 8),
            (DATE '2026-04-01', 8),
            (DATE '2026-04-07', 10),
            (DATE '2026-04-15', 12)
        ) AS esperado(data_aula, quantidade)
        JOIN public.aulas a ON a.id_disciplina = 2 AND a.data_aula = esperado.data_aula
        LEFT JOIN public.materiais m ON m.id_aula = a.id_aula
        GROUP BY a.id_aula, esperado.quantidade
        HAVING COUNT(m.id_material) <> esperado.quantidade
            OR COUNT(DISTINCT m.ordem) <> esperado.quantidade
            OR MIN(m.ordem) <> 1 OR MAX(m.ordem) <> esperado.quantidade
    ) OR (SELECT COUNT(*) FROM public.materiais m JOIN public.aulas a
          ON a.id_aula = m.id_aula WHERE a.id_disciplina = 2) <> 84 THEN
        RAISE EXCEPTION 'Falha na validação dos 84 materiais.';
    END IF;
END $$;
COMMIT;

-- Resultado esperado: 27 aulas, 84 materiais no total.
SELECT a.id_aula, a.data_aula, a.titulo, COUNT(m.id_material) AS total_materiais
FROM public.aulas a
LEFT JOIN public.materiais m ON m.id_aula = a.id_aula
WHERE a.id_disciplina = 2
GROUP BY a.id_aula, a.data_aula, a.titulo
ORDER BY a.data_aula, a.id_aula;
