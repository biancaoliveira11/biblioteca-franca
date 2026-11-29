-- PROJETO: Sistema de Biblioteca Municipal de Franca
-- SGBD: PostgreSQL / Supabase
-- ETAPA: Insercao e verificacao dos dados
-- Dados ficticios para fins academicos
-- Executar uma unica vez, apos a modelagem fisica,
-- em um banco com as tabelas vazias.

BEGIN;

SET search_path TO public;


-- 1. INSERCAO DE 500 AUTORES

INSERT INTO public.autor (nome, nacionalidade)
SELECT
    'Autor Ficticio ' || g,
    CASE
        WHEN g % 2 = 0 THEN 'Nacional'
        ELSE 'Internacional'
    END
FROM generate_series(1, 500) AS g;


-- 2. INSERCAO DE 500 LIVROS

INSERT INTO public.livro (titulo, ano_publicacao, genero)
SELECT
    'Livro Ficticio ' || g,
    1980 + (g % 47),
    CASE
        WHEN g % 8 = 0 THEN 'Romance'
        WHEN g % 8 = 1 THEN 'Fantasia'
        WHEN g % 8 = 2 THEN 'Historia'
        WHEN g % 8 = 3 THEN 'Ciencia'
        WHEN g % 8 = 4 THEN 'Suspense'
        WHEN g % 8 = 5 THEN 'Infantil'
        WHEN g % 8 = 6 THEN 'Biografia'
        ELSE 'Tecnologia'
    END
FROM generate_series(1, 500) AS g;


-- 3. INSERCAO DE 500 LEITORES

INSERT INTO public.leitor (
    nome,
    cpf,
    data_nascimento,
    email,
    rua,
    numero,
    bairro,
    cidade,
    cep
)
SELECT
    'Leitor Ficticio ' || g,
    LPAD(g::TEXT, 11, '0'),
    DATE '1970-01-01' + (g * 35),
    'leitor' || g || '@example.com',
    'Rua Ficticia ' || (g % 30 + 1),
    (g * 3)::TEXT,
    CASE
        WHEN g % 5 = 0 THEN 'Centro'
        WHEN g % 5 = 1 THEN 'Jardim Brasil'
        WHEN g % 5 = 2 THEN 'Vila Industrial'
        WHEN g % 5 = 3 THEN 'Jardim Paulista'
        ELSE 'Vila Aparecida'
    END,
    'Franca',
    '00000000'
FROM generate_series(1, 500) AS g;


-- 4. INSERCAO DE 500 EXEMPLARES

INSERT INTO public.exemplar (
    numero_exemplar,
    edicao,
    estante,
    prateleira,
    data_aquisicao,
    situacao,
    estado_conservacao,
    id_livro
)
SELECT
    1,
    '1ª edicao',
    'Estante ' || (id_livro % 20 + 1),
    'Prateleira ' || (id_livro % 5 + 1),
    CURRENT_DATE - (id_livro % 365),
    'Disponivel',
    CASE
        WHEN id_livro % 3 = 0 THEN 'Novo'
        WHEN id_livro % 3 = 1 THEN 'Bom'
        ELSE 'Regular'
    END,
    id_livro
FROM public.livro;


-- 5. INSERCAO DE 500 CARTEIRINHAS

INSERT INTO public.carteirinha (
    data_emissao,
    data_validade,
    situacao,
    id_leitor
)
SELECT
    CURRENT_DATE - (id_leitor % 365),
    (
        CURRENT_DATE - (id_leitor % 365)
        + INTERVAL '2 years'
    )::DATE,
    'Ativa',
    id_leitor
FROM public.leitor;


-- 6. INSERCAO DE 500 EMPRESTIMOS

INSERT INTO public.emprestimo (
    data_emprestimo,
    data_prevista_devolucao,
    data_devolucao,
    quantidade_renovacoes,
    id_leitor,
    id_exemplar
)
SELECT
    CURRENT_DATE,
    CURRENT_DATE + 30,
    CASE
        WHEN l.id_leitor % 3 = 0 THEN NULL
        ELSE CURRENT_DATE
    END,
    0,
    l.id_leitor,
    e.id_exemplar
FROM public.leitor l
JOIN public.exemplar e
    ON e.id_livro = l.id_leitor;


-- 7. INSERCAO DE 500 RELACIONAMENTOS LIVRO-AUTOR

INSERT INTO public.livro_autor (
    id_livro,
    id_autor
)
SELECT
    l.id_livro,
    a.id_autor
FROM public.livro l
JOIN public.autor a
    ON l.id_livro = a.id_autor;


-- 8. INSERCAO DE 500 TELEFONES

INSERT INTO public.telefone_leitor (
    id_leitor,
    telefone
)
SELECT
    id_leitor,
    '(00) 00000-' || LPAD(id_leitor::TEXT, 4, '0')
FROM public.leitor;


-- 9. ATUALIZACAO DA SITUACAO DOS EXEMPLARES

UPDATE public.exemplar
SET situacao = 'Emprestado'
WHERE id_exemplar IN (
    SELECT id_exemplar
    FROM public.emprestimo
    WHERE data_devolucao IS NULL
);


-- 10. SIMULACAO DE EMPRESTIMOS ATRASADOS

UPDATE public.emprestimo
SET
    data_emprestimo = CURRENT_DATE - 40,
    data_prevista_devolucao = CURRENT_DATE - 10
WHERE data_devolucao IS NULL
AND id_leitor % 5 = 0
AND EXISTS (
    SELECT 1
    FROM public.exemplar ex, public.carteirinha c
    WHERE ex.id_exemplar = emprestimo.id_exemplar
    AND c.id_leitor = emprestimo.id_leitor
    AND ex.data_aquisicao <= CURRENT_DATE - 40
    AND c.data_emissao <= CURRENT_DATE - 40
);


-- 11. SIMULACAO DE EMPRESTIMOS RENOVADOS

UPDATE public.emprestimo
SET
    quantidade_renovacoes = 1,
    data_prevista_devolucao = data_emprestimo + 45
WHERE data_devolucao IS NULL
AND data_prevista_devolucao >= CURRENT_DATE
AND id_leitor % 7 = 0;


COMMIT;


-- 12. VERIFICACAO DA QUANTIDADE DE REGISTROS

SELECT 'autor' AS tabela, COUNT(*) AS quantidade FROM autor
UNION ALL
SELECT 'livro', COUNT(*) FROM livro
UNION ALL
SELECT 'leitor', COUNT(*) FROM leitor
UNION ALL
SELECT 'exemplar', COUNT(*) FROM exemplar
UNION ALL
SELECT 'carteirinha', COUNT(*) FROM carteirinha
UNION ALL
SELECT 'emprestimo', COUNT(*) FROM emprestimo
UNION ALL
SELECT 'livro_autor', COUNT(*) FROM livro_autor
UNION ALL
SELECT 'telefone_leitor', COUNT(*) FROM telefone_leitor;


-- 13. VERIFICACAO DA SITUACAO DOS EMPRESTIMOS

SELECT
    COUNT(*) AS total_emprestimos,

    COUNT(*) FILTER (
        WHERE data_devolucao IS NOT NULL
    ) AS devolvidos,

    COUNT(*) FILTER (
        WHERE data_devolucao IS NULL
        AND data_prevista_devolucao >= CURRENT_DATE
    ) AS dentro_do_prazo,

    COUNT(*) FILTER (
        WHERE data_devolucao IS NULL
        AND data_prevista_devolucao < CURRENT_DATE
    ) AS atrasados,

    COUNT(*) FILTER (
        WHERE quantidade_renovacoes = 1
    ) AS renovados

FROM public.emprestimo;
