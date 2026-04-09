-- Lista de Exercícios SQL (JOINs)

-- 1. Pets com nome e telefone do dono (INNER JOIN)

SELECT 
    p.nome AS nome_pet,
    p.especie,
    p.raca,
    c.nome AS nome_dono,
    c.telefone
FROM pets p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente;


-- 2. Relatório completo de vendas (4 JOINs)

SELECT 
    c.nome AS cliente,
    v.data_venda,
    p.nome AS produto,
    iv.quantidade,
    p.preco AS preco_unitario,
    (iv.quantidade * p.preco) AS subtotal
FROM vendas v
JOIN clientes c ON v.id_cliente = c.id_cliente
JOIN itens_venda iv ON v.id_venda = iv.id_venda
JOIN produtos p ON iv.id_produto = p.id_produto
ORDER BY v.data_venda DESC;


-- 3. Clientes e quantidade de compras (LEFT JOIN)

SELECT 
    c.nome AS cliente,
    COALESCE(COUNT(v.id_venda), 0) AS total_compras
FROM clientes c
LEFT JOIN vendas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.nome;

-- 4. Produtos e total de unidades vendidas (LEFT JOIN)

SELECT 
    p.nome AS produto,
    COALESCE(SUM(iv.quantidade), 0) AS total_vendido
FROM produtos p
LEFT JOIN itens_venda iv ON p.id_produto = iv.id_produto
GROUP BY p.id_produto, p.nome
ORDER BY total_vendido DESC;
