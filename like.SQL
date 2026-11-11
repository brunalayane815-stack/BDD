/*EXERCÍCIOS 1*/

1- SELECT * FROM CLIENTE WHERE nome_cliente LIKE "D%";

2-SELECT * FROM produto WHERE nome_produto LIKE "%E"  OR  marca LIKE "%E%" OR estoque LIKE "%E";

3-SELECT * FROM produto WHERE nome_produto LIKE "%gamer%" OR preco_unitario LIKE "%gamer%";


4-SELECT * FROM cliente WHERE nome_cliente LIKE "%Barbosa%";


5-SELECT cliente.nome_cliente, venda.data_venda, venda.preco_unitario_venda
FROM cliente
INNER JOIN venda
ON cliente.id_cliente = venda.id_cliente
WHERE nome_cliente LIKE "C%";


6-SELECT produto.nome_produto, produto.preco_unitario, venda.id_venda, venda.forma_pagamento 
FROM produto
INNER JOIN venda
ON produto.id_produto = venda.id_produto
WHERE venda.forma_pagamento IN ("Pix", "Boleto")
AND produto.nome_produto LIKE "%Polegada%";


7-SELECT produto.nome_produto, cliente.nome_cliente, venda.desconto_percentual, venda.forma_pagamento
FROM produto
INNER JOIN venda
ON produto.id_produto = venda.id_cliente 
INNER JOIN cliente
ON cliente.id_cliente = venda.id_cliente
WHERE produto.nome_produto LIKE "%placas%" AND produto.nome_produto LIKE "%notebook"
OR cliente.nome_cliente LIKE "%ana%"
ORDER BY venda.status_venda ASC;



-------------------------------------------------------------------------------------------------------------------------------------------------




/*EXERCÍCIOS 2*/

1-SELECT * FROM produto
WHERE data_cadastro 
BETWEEN "2024-03-01" AND "2024-03-31";




2-SELECT produto.nome_produto, produto.marca, produto.estoque, produto.data_cadastro
FROM produto
WHERE produto.data_cadastro BETWEEN "2024-01-01" AND "2024-03-31";



3-SELECT * FROM cliente
WHERE data_cadastro
BETWEEN "2024-01-01" AND "2024-01-31";


4-SELECT cliente.nome_cliente, cliente.email, cliente.cidade, cliente.estado, cliente.data_cadastro
FROM cliente
WHERE cliente.data_cadastro BETWEEN "2023-01-01" AND "2023-06-31";


5-SELECT * FROM venda
WHERE data_venda
BETWEEN "2025-05-01" AND "2025-05-31";

6-SELECT cliente.nome_cliente, venda.data_venda, venda.preco_unitario_venda, venda.forma_pagamento
FROM cliente
INNER JOIN venda
ON venda.id_cliente = cliente.id_cliente
WHERE venda.data_venda BETWEEN "2025-12-24" AND "2025-01-15"
ORDER BY venda.preco_unitario_venda DESC;




7-SELECT cliente.nome_cliente, cliente.email, produto.nome_produto, produto.marca, produto.categoria, venda.forma_pagamento, venda.data_venda, venda.status_venda
FROM cliente
INNER JOIN produto
ON produto.id_produto = cliente.id_cliente
INNER JOIN venda
on venda.id_produto = venda.id_cliente
WHERE venda.status_venda in ("cancelado, concluída") and venda.data_venda  BETWEEN "2025-12-01" and "2025-12-31"
ORDER BY venda.status_venda DESC;


