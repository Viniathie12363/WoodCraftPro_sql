USE woodcraft_pro; -- Garante que estamos mexendo no banco certo

-- 1. Inserindo CLIENTES
INSERT INTO Cliente (Nome_Completo, CPF, Rua, Bairro) VALUES 
('João da Silva', '111.222.333-44', 'Rua das Acácias, 10', 'Centro'),
('Maria Oliveira', '555.666.777-88', 'Av. Brasil, 500', 'Jardim América'),
('Carlos Souza', '999.888.777-66', 'Rua 7, 40', 'Vila Nova');

-- 2. Inserindo MATERIAIS
INSERT INTO Material (Nome_Material, Qtd_Estoque, Tipo, Preco_Custo) VALUES 
('MDF Branco 15mm', 50, 'Madeira', 180.00),
('Puxador Inox', 100, 'Ferragem', 15.50),
('Cola de Contato', 20, 'Químico', 35.00),
('Dobradiça Curva', 200, 'Ferragem', 8.00);

-- 3. Inserindo PROJETOS
-- Perceba que usamos os IDs 1 e 2 (João e Maria) que acabamos de criar acima
INSERT INTO Projeto (Descricao, Valor, Data_Entrega, ID_Cliente) VALUES 
('Cozinha Planejada em L', 5500.00, '2025-12-20', 1), 
('Roupeiro Casal', 3200.00, '2025-11-30', 2), 
('Painel de TV', 1200.00, '2025-12-05', 1);

-- 4. Inserindo na tabela UTILIZA (A Mágica do N:N)
-- Aqui dizemos QUANTO de cada material cada projeto gastou
INSERT INTO Utiliza (ID_Projeto, Nome_Material, Qtd_Consumida) VALUES 
(1, 'MDF Branco 15mm', 10), -- A Cozinha (ID 1) gastou 10 chapas
(1, 'Puxador Inox', 15),    -- A Cozinha (ID 1) gastou 15 puxadores
(2, 'MDF Branco 15mm', 6),  -- O Roupeiro (ID 2) gastou 6 chapas
(3, 'Cola de Contato', 1);  -- O Painel (ID 3) gastou 1 cola