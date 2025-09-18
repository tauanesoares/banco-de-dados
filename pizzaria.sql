CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;


CREATE TABLE tb_categorias (
    id_categoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(2000)
);

CREATE TABLE tb_pizzas(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	quantidade BIGINT,
    datavalidade DATE,
	preco DECIMAL NOT NULL
    
);

ALTER TABLE tb_pizzas
ADD COLUMN id_categoria BIGINT;


ALTER TABLE tb_pizzas
ADD CONSTRAINT fk_categoria
FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria);

SELECT * FROM tb_pizzas;

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Pizzas salgadas clássicas'),
('Especial', 'Receitas exclusivas da casa'),
('Premium', 'Ingredientes selecionados e importados'),
('Doce', 'Pizzas doces e sobremesas'),
('Vegetariana', 'Opções sem carne');

INSERT INTO tb_pizzas (nome, quantidade, datavalidade, preco, id_categoria) VALUES
('Mussarela', 10, '2025-12-31', 40.00, 1),
('Calabresa', 8, '2025-12-31', 42.00, 1),
('Frango com Catupiry', 12, '2025-12-31', 48.00, 2),
('Portuguesa', 9, '2025-12-31', 50.00, 2),
('Quatro Queijos', 7, '2025-12-31', 55.00, 3),
('Chocolate com Morango', 6, '2025-12-31', 60.00, 4),
('Brigadeiro', 5, '2025-12-31', 45.00, 4),
('Vegetariana Especial', 11, '2025-12-31', 52.00, 5);

-- consultas
-- pizzas com valor maior que 45
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- pizzas com valor entre 50 e 100
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- pizzas que o nome contem a letra "M"
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- INNER JOIN de pizzas com categorias
SELECT nome, quantidade, datavalidade, preco, tb_categorias.descricao
FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.id_categoria = tb_categorias.id_categoria;

-- INNER JOIN trazendo apenas pizzas de uma categoria específica
SELECT tb_pizzas.nome, tb_pizzas.preco, tb_pizzas.datavalidade, tb_categorias.nome
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.id_categoria = tb_categorias.id_categoria
WHERE tb_categorias.nome = 'Doce';



