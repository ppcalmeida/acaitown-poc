CREATE DATABASE AcaiTown_PoC;
USE AcaiTown_PoC;
CREATE TABLE categorias (
  id_categoria INT PRIMARY KEY AUTO_INCREMENT,
  nome_categoria VARCHAR(80) NOT NULL
);

CREATE TABLE produtos (
  id_produto INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(120) NOT NULL,
  descricao TEXT,
  id_categoria INT,
  preco_venda DECIMAL(10,2),
  status VARCHAR(20),
  FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE movimentacao_estoque (
  id_mov INT PRIMARY KEY AUTO_INCREMENT,
  id_produto INT,
  tipo_mov ENUM('ENTRADA','SAIDA'),
  quantidade INT NOT NULL,
  data_mov DATE NOT NULL,
  FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);
INSERT INTO categorias (nome_categoria)
VALUES ('Açaí'), ('Complementos'), ('Bebidas');

INSERT INTO produtos (nome, descricao, id_categoria, preco_venda, status)
VALUES
('Açaí 500ml', 'Pote Tradicional', 1, 18.00, 'ATIVO'),
('Morango', 'Complemento fresco', 2, 4.50, 'ATIVO'),
('Guaraná 350ml', 'Refrigerante lata', 3, 6.00, 'ATIVO');
