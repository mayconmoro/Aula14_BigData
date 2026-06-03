-- Atividade 01:
-- 1. Mostrar todos os dados da tabela.
-- 2. Mostrar apenas produto e preço.

-- Atividade 02:
-- 1. Mostrar apenas produtos da categoria "cimento".
-- 2. Mostrar produtos com preço maior que 200.

-- Atividade 03:
-- 1. Produtos da categoria "agregado" com preço acima de 200.
-- 2. Produtos da categoria cimento com vendas maiores que 3000 unidades.
-- 3. Produtos do fornecedor "local" OU "votoran".
------------------------------------------------------------------------------------------

-- Atividade 01:

-- 1. Mostrar todas as informações da tabela
SELECT
	*
FROM 
	materiais_construcao;
    
-- 2. Mostrar apenas produtos e preços.
SELECT 
	produto, 
    preco 
FROM 
	materiais_construcao;

------------------------------------------------------------------------------------------
-- Atividade 02:

-- 1. Mostrar apenas produtos da categoria "cimento"
SELECT 
	* 
FROM 
	materiais_construcao
WHERE categoria = 'cimento';

-- 2. Mostrar produtos com preço maior que 200.
SELECT 
	* 
FROM 
	materiais_construcao
WHERE preco > 200;

-------------------------------------------------------------------------------------------
-- Atividade 03:

-- 1. Produtos da categoria "agregado" com preço acima de 200.
SELECT 
	* 
FROM 
	materiais_construcao
WHERE categoria = 'agregado'
AND preco > 200
ORDER BY preco ASC;

-- 2. Produtos da categoria cimento com vendas maiores que 3000 unidades.
SELECT 
	* 
FROM 
	materiais_construcao
WHERE categoria = 'cimento'
AND `quantidade_vendida` > 3000
ORDER BY `quantidade_vendida`ASC;

-- 3. Produtos do fornecedor "local" OU "votoran".
SELECT 
	* 
FROM 
	materiais_construcao
WHERE fornecedor = 'nacional'
OR fornecedor = 'votoran'
ORDER BY fornecedor ASC;