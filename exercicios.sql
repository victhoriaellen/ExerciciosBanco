-- 1. Clientes que compraram produtos com 'ração'
SELECT DISTINCT c.*
FROM clientes c
WHERE c.id_cliente IN (
    SELECT v.id_cliente
    FROM vendas v
    JOIN itens_venda iv ON v.id_venda = iv.id_venda
    JOIN produtos p ON iv.id_produto = p.id_produto
    WHERE p.descricao LIKE '%ração%'
);

-- 2. Média de valor de compra por cliente (CTE)
WITH media_cliente AS (
    SELECT 
        v.id_cliente,
        AVG(v.valor_total) AS media_compra
    FROM vendas v
    GROUP BY v.id_cliente
)
SELECT c.*, mc.media_compra
FROM media_cliente mc
JOIN clientes c ON c.id_cliente = mc.id_cliente
WHERE mc.media_compra > 200;

-- 3. Produtos com mais de 2 unidades vendidas
SELECT p.*
FROM produtos p
WHERE p.id_produto IN (
    SELECT iv.id_produto
    FROM itens_venda iv
    GROUP BY iv.id_produto
    HAVING SUM(iv.quantidade) > 2
);

-- 4. Top 3 serviços com mais agendamentos (CTE)
WITH total_agendamentos AS (
    SELECT 
        a.id_servico,
        COUNT(*) AS total
    FROM agendamentos a
    GROUP BY a.id_servico
)
SELECT s.*, ta.total
FROM total_agendamentos ta
JOIN servicos s ON s.id_servico = ta.id_servico
ORDER BY ta.total DESC
LIMIT 3;

-- 5. Clientes que gastaram acima da média

WITH total_gasto_cliente AS (
    SELECT 
        v.id_cliente,
        SUM(v.valor_total) AS total_gasto
    FROM vendas v
    GROUP BY v.id_cliente
),
media_geral AS (
    SELECT AVG(total_gasto) AS media FROM total_gasto_cliente
),
clientes_com_pet AS (
    SELECT 
        p.id_cliente,
        COUNT(*) AS qtd_pets
    FROM pets p
    GROUP BY p.id_cliente
)
SELECT c.*, tgc.total_gasto
FROM clientes c
JOIN total_gasto_cliente tgc ON c.id_cliente = tgc.id_cliente
JOIN clientes_com_pet cp ON c.id_cliente = cp.id_cliente
JOIN media_geral mg ON 1=1
WHERE tgc.total_gasto > mg.media
AND cp.qtd_pets > 1;
