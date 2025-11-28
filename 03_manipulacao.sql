SELECT * FROM Material 
ORDER BY Preco_Custo DESC;

SELECT * FROM Material 
WHERE Nome_Material LIKE '%Branco%';

SELECT * FROM Projeto 
ORDER BY Data_Entrega DESC 
LIMIT 3;

SELECT 
    c.Nome_Completo AS Cliente, 
    p.Descricao AS Projeto, 
    m.Nome_Material AS Material, 
    u.Qtd_Consumida
FROM Cliente c
JOIN Projeto p ON c.ID_Cliente = p.ID_Cliente
JOIN Utiliza u ON p.ID_Projeto = u.ID_Projeto
JOIN Material m ON u.Nome_Material = m.Nome_Material;


-- ===================================================
-- B. ATUALIZAÇÕES (UPDATE)
-- ===================================================

UPDATE Cliente 
SET Rua = 'Rua Nova, 100' 
WHERE ID_Cliente = 1;

UPDATE Material 
SET Preco_Custo = 210.50 
WHERE Nome_Material = 'MDF Branco 15mm';

UPDATE Projeto 
SET Valor = 3000.00 
WHERE ID_Projeto = 2;


-- ===================================================
-- C. EXCLUSÕES (DELETE) - Requisito: 3 comandos
-- ===================================================


DELETE FROM Utiliza 
WHERE ID_Projeto = 3 AND Nome_Material = 'Cola de Contato';


DELETE FROM Material 
WHERE Nome_Material = 'Dobradiça Curva';

DELETE FROM Utiliza WHERE ID_Projeto = 3;

DELETE FROM Projeto WHERE ID_Projeto = 3;