CREATE DATABASE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    habilidade VARCHAR(2000)
);

CREATE TABLE tb_personagens(
    id_personagem BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque BIGINT NOT NULL,
    poder_defesa BIGINT NOT NULL,
    nivel BIGINT NOT NULL,
    id_classe BIGINT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome, habilidade) VALUES
('Guerreiro', 'Golpe de Espada'),
('Arqueiro', 'Chuva de Flechas'),
('Mago', 'Bola de Fogo'),
('Cavaleiro', 'Defesa de Escudo'),
('Assassino', 'Ataque Mortal');

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, id_classe) VALUES
('Arthur', 2500, 1500, 10, 1),
('Luna', 1800, 1200, 8, 2),
('Merlin', 3000, 800, 12, 3),
('Cassandra', 2200, 2000, 9, 4),
('Shadow', 2700, 1100, 11, 5),
('Draven', 1950, 950, 7, 1),
('Clara', 1600, 1300, 6, 2),
('Cedric', 2100, 1700, 8, 4);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- personagens com poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- cujo nome contém a letra "C"
SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

-- INNER JOIN de personagens com classes
SELECT tb_personagens.id_personagem, tb_personagens.nome, tb_personagens.poder_ataque,
       tb_personagens.poder_defesa, tb_personagens.nivel, tb_classes.nome, tb_classes.habilidade
FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.id_classe = tb_classes.id_classe;

-- INNER JOIN trazendo apenas personagens de uma classe específica 
SELECT tb_personagens.id_personagem, tb_personagens.nome, tb_personagens.poder_ataque,
       tb_personagens.poder_defesa, tb_personagens.nivel, tb_classes.nome, tb_classes.habilidade
FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.id_classe = tb_classes.id_classe
WHERE tb_classes.nome = 'Arqueiro';