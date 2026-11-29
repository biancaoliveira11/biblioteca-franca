-- PROJETO: Sistema de Gerenciamento de Biblioteca Municipal
-- DISCIPLINA: Modelagem de Banco de Dados
-- ETAPA 6: Operacoes CRUD
-- Tabela utilizada: telefone_leitor

-- ==================================================
-- 1. CREATE - Insercao de um novo telefone
-- ==================================================

INSERT INTO public.telefone_leitor (
    id_leitor,
    telefone
)
VALUES (
    1,
    '(00) 00000-9999'
)
RETURNING *;


-- ==================================================
-- 2. READ - Consulta do telefone cadastrado
-- ==================================================

SELECT *
FROM public.telefone_leitor
WHERE id_telefone = 501;


-- ==================================================
-- 3. UPDATE - Atualizacao do telefone
-- ==================================================

UPDATE public.telefone_leitor
SET telefone = '(00) 00000-8888'
WHERE id_telefone = 501
RETURNING *;


-- ==================================================
-- 4. DELETE - Exclusao do telefone cadastrado
-- ==================================================

DELETE FROM public.telefone_leitor
WHERE id_telefone = 501
RETURNING *;


-- ==================================================
-- 5. VERIFICACAO APOS A EXCLUSAO
-- ==================================================

SELECT
    COUNT(*) AS total_telefones,
    COUNT(*) FILTER (
        WHERE id_telefone = 501
    ) AS registro_excluido
FROM public.telefone_leitor;

-- Resultado obtido:
-- total_telefones: 500
-- registro_excluido: 0

-- Observacao:
-- O ID 501 corresponde ao registro criado durante
-- o teste original. Em uma nova execucao, deve-se
-- utilizar o ID retornado pelo comando INSERT.
