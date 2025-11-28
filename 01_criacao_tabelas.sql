CREATE DATABASE woodcraft_pro;
USE woodcraft_pro;

CREATE TABLE Cliente (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome_Completo VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    Rua VARCHAR(100),
    Bairro VARCHAR(50)
);

CREATE TABLE Projeto (
    ID_Projeto INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(200) NOT NULL,
    Valor DECIMAL(10,2),
    Data_Entrega DATE,
    ID_Cliente INT NOT NULL, 
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente)
);

CREATE TABLE Material (
    Nome_Material VARCHAR(50) PRIMARY KEY, 
    Qtd_Estoque INT NOT NULL,
    Tipo VARCHAR(30),
    Preco_Custo DECIMAL(10,2)
);

CREATE TABLE Utiliza (
    ID_Projeto INT,
    Nome_Material VARCHAR(50),
    Qtd_Consumida INT NOT NULL,
    PRIMARY KEY (ID_Projeto, Nome_Material),
    FOREIGN KEY (ID_Projeto) REFERENCES Projeto(ID_Projeto),
    FOREIGN KEY (Nome_Material) REFERENCES Material(Nome_Material)
);