/*
SELECT 
	* 
FROM 
	cadastro_produtos;
    */
-------------------------------------
/*
SELECT
	Produto,
    `Preço Unitario`
FROM
	cadastro_produtos;
    */
-------------------------------------
/*
SELECT
	*
FROM
	cadastro_produtos
WHERE `Preço Unitario` > 20
ORDER BY `Preço Unitario` ASC;
*/
-------------------------------------
/*
SELECT
	*
FROM
	cadastro_produtos
WHERE Marca = 'logitech';
*/
-------------------------------------
/*
SELECT
	*
FROM
	cadastro_produtos
 WHERE marca = 'hashtag'
 AND `Preço Unitario` >25;
 */
 ------------------------------------
SELECT
*
FROM
cadastro_produtos
WHERE `Tipo do Produto` = 'Mouse'
AND (
Marca = 'logitech' 
OR 
Marca = 'multilaser'
)
ORDER BY `Preço Unitario`ASC;
