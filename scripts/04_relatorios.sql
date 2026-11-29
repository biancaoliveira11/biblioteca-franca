-- =====================================================
-- SISTEMA DE GERENCIAMENTO DE BIBLIOTECA MUNICIPAL
-- Projeto Final - Modelagem de Banco de Dados
-- Banco de dados: PostgreSQL / Supabase
-- Arquivo: 04_relatorios.sql
-- =====================================================

-- =====================================================
-- RELATORIO 01 - CATALOGO DE LIVROS E AUTORES
-- Objetivo: apresentar os livros cadastrados, seus
-- autores, generos e anos de publicacao.
-- =====================================================

SELECT
    l.id_livro,
    l.titulo,
    a.nome AS autor,
    l.genero,
    l.ano_publicacao
FROM public.livro l
JOIN public.livro_autor la
    ON l.id_livro = la.id_livro
JOIN public.autor a
    ON la.id_autor = a.id_autor
WHERE l.ano_publicacao IS NOT NULL
ORDER BY l.titulo ASC;


-- =====================================================
-- RELATORIO 02 - LIVROS DISPONIVEIS
-- Objetivo: identificar os exemplares disponiveis
-- e suas localizacoes nas estantes e prateleiras.
-- =====================================================

SELECT
    l.id_livro,
    l.titulo,
    l.genero,
    e.id_exemplar,
    e.estante,
    e.prateleira,
    e.situacao
FROM public.livro l
JOIN public.exemplar e
    ON l.id_livro = e.id_livro
WHERE e.situacao = 'Disponivel'
ORDER BY l.titulo ASC;


-- =====================================================
-- RELATORIO 03 - EMPRESTIMOS ATRASADOS
-- Objetivo: identificar os leitores com devolucoes
-- pendentes e calcular os dias de atraso.
-- =====================================================

SELECT
    em.id_emprestimo,
    le.nome AS leitor,
    li.titulo AS livro,
    em.data_emprestimo,
    em.data_prevista_devolucao,
    CURRENT_DATE - em.data_prevista_devolucao AS dias_atraso
FROM public.emprestimo em
JOIN public.leitor le
    ON em.id_leitor = le.id_leitor
JOIN public.exemplar ex
    ON em.id_exemplar = ex.id_exemplar
JOIN public.livro li
    ON ex.id_livro = li.id_livro
WHERE em.data_devolucao IS NULL
    AND em.data_prevista_devolucao < CURRENT_DATE
ORDER BY dias_atraso DESC, le.nome ASC;


-- =====================================================
-- RELATORIO 04 - EMPRESTIMOS DENTRO DO PRAZO
-- Objetivo: acompanhar os emprestimos em aberto
-- que ainda estao dentro do prazo de devolucao.
-- =====================================================

SELECT
    em.id_emprestimo,
    le.nome AS leitor,
    li.titulo AS livro,
    em.data_emprestimo,
    em.data_prevista_devolucao,
    em.data_prevista_devolucao - CURRENT_DATE AS dias_restantes
FROM public.emprestimo em
JOIN public.leitor le
    ON em.id_leitor = le.id_leitor
JOIN public.exemplar ex
    ON em.id_exemplar = ex.id_exemplar
JOIN public.livro li
    ON ex.id_livro = li.id_livro
WHERE em.data_devolucao IS NULL
    AND em.data_prevista_devolucao >= CURRENT_DATE
ORDER BY dias_restantes ASC, le.nome ASC;


-- =====================================================
-- RELATORIO 05 - EMPRESTIMOS RENOVADOS
-- Objetivo: identificar os emprestimos renovados
-- e apresentar o prazo total de devolucao.
-- =====================================================

SELECT
    em.id_emprestimo,
    le.nome AS leitor,
    li.titulo AS livro,
    em.data_emprestimo,
    em.data_prevista_devolucao,
    em.quantidade_renovacoes,
    em.data_prevista_devolucao - em.data_emprestimo AS prazo_total_dias
FROM public.emprestimo em
JOIN public.leitor le
    ON em.id_leitor = le.id_leitor
JOIN public.exemplar ex
    ON em.id_exemplar = ex.id_exemplar
JOIN public.livro li
    ON ex.id_livro = li.id_livro
WHERE em.quantidade_renovacoes = 1
ORDER BY em.data_prevista_devolucao ASC, le.nome ASC;


-- =====================================================
-- RELATORIO 06 - EMPRESTIMOS DEVOLVIDOS
-- Objetivo: consultar o historico de devolucoes
-- e calcular o periodo de utilizacao dos livros.
-- =====================================================

SELECT
    em.id_emprestimo,
    le.nome AS leitor,
    li.titulo AS livro,
    em.data_emprestimo,
    em.data_prevista_devolucao,
    em.data_devolucao,
    em.data_devolucao - em.data_emprestimo AS dias_utilizados
FROM public.emprestimo em
JOIN public.leitor le
    ON em.id_leitor = le.id_leitor
JOIN public.exemplar ex
    ON em.id_exemplar = ex.id_exemplar
JOIN public.livro li
    ON ex.id_livro = li.id_livro
WHERE em.data_devolucao IS NOT NULL
ORDER BY em.data_devolucao DESC, le.nome ASC;


-- =====================================================
-- RELATORIO 07 - QUANTIDADE DE EXEMPLARES POR LIVRO
-- Objetivo: apresentar a quantidade total de exemplares
-- cadastrados e a quantidade disponivel por titulo.
-- =====================================================

SELECT
    l.id_livro,
    l.titulo,
    l.genero,
    COUNT(e.id_exemplar) AS total_exemplares,
    COUNT(e.id_exemplar) FILTER (
        WHERE e.situacao = 'Disponivel'
    ) AS exemplares_disponiveis
FROM public.livro l
JOIN public.exemplar e
    ON l.id_livro = e.id_livro
WHERE l.titulo IS NOT NULL
GROUP BY l.id_livro, l.titulo, l.genero
ORDER BY total_exemplares DESC, l.titulo ASC;


-- =====================================================
-- RELATORIO 08 - CARTEIRINHAS VALIDAS
-- Objetivo: acompanhar as carteirinhas nao vencidas
-- e a quantidade de dias restantes de validade.
-- =====================================================

SELECT
    le.id_leitor,
    le.nome AS leitor,
    c.id_carteirinha,
    c.data_emissao,
    c.data_validade,
    c.situacao,
    c.data_validade - CURRENT_DATE AS dias_restantes
FROM public.leitor le
JOIN public.carteirinha c
    ON le.id_leitor = c.id_leitor
WHERE c.data_validade >= CURRENT_DATE
ORDER BY c.data_validade ASC, le.nome ASC;


-- =====================================================
-- RELATORIO 09 - EMPRESTIMOS POR GENERO LITERARIO
-- Objetivo: contabilizar os emprestimos por genero
-- para auxiliar no planejamento do acervo.
-- =====================================================

SELECT
    li.genero,
    COUNT(em.id_emprestimo) AS total_emprestimos
FROM public.emprestimo em
JOIN public.exemplar ex
    ON em.id_exemplar = ex.id_exemplar
JOIN public.livro li
    ON ex.id_livro = li.id_livro
WHERE li.genero IS NOT NULL
GROUP BY li.genero
ORDER BY total_emprestimos DESC, li.genero ASC;


-- =====================================================
-- RELATORIO 10 - LEITORES COM EMPRESTIMOS ATIVOS
-- Objetivo: acompanhar a quantidade de emprestimos
-- em aberto e o limite de dois livros por leitor.
-- As vagas restantes nao garantem autorizacao para
-- novos emprestimos, pois existem outras restricoes.
-- =====================================================

SELECT
    le.id_leitor,
    le.nome AS leitor,
    le.email,
    COUNT(em.id_emprestimo) AS emprestimos_ativos,
    2 - COUNT(em.id_emprestimo) AS vagas_restantes
FROM public.leitor le
JOIN public.emprestimo em
    ON le.id_leitor = em.id_leitor
WHERE em.data_devolucao IS NULL
GROUP BY le.id_leitor, le.nome, le.email
ORDER BY emprestimos_ativos DESC, le.nome ASC;


-- =====================================================
-- FIM DO SCRIPT DE RELATORIOS
-- =====================================================
