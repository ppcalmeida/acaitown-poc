
CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(80)
);

CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    id_categoria INT REFERENCES categorias(id_categoria),
    preco_venda DECIMAL(10,2),
    status VARCHAR(20)
);

CREATE TABLE movimentacao_estoque (
    id_mov SERIAL PRIMARY KEY,
    id_produto INT REFERENCES produtos(id_produto),
    tipo_mov VARCHAR(10),
    quantidade INT,
    data_mov DATE
);

INSERT INTO categorias (nome_categoria)
VALUES ('Açaí'), ('Complementos'), ('Bebidas');

INSERT INTO produtos (nome,descricao,id_categoria,preco_venda,status) VALUES
('Açaí 500ml', 'Pote Tradicional', 1, 18.00, 'ATIVO'),
('Morango', 'Cobertura', 2, 4.50, 'ATIVO'),
('Guaraná 350ml', 'Bebida lata', 3, 6.00, 'ATIVO');
