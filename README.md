# WoodCraft Pro - Sistema de Gestão de Marcenaria 🪚

Projeto acadêmico de Modelagem de Banco de Dados (ADS - Cruzeiro do Sul).
O objetivo é criar um banco de dados relacional para gerenciar projetos, clientes e estoques de uma marcenaria.

## 🛠️ Tecnologias Utilizadas
* MySQL
* MySQL Workbench / VS Code

## 📂 Estrutura do Repositório
* `01_criacao_tabelas.sql`: Script DDL para criar as tabelas e relacionamentos.
* `02_povoamento.sql`: Script DML para popular o banco com dados fictícios.
* `03_manipulacao.sql`: Scripts de consultas avançadas (JOIN), Updates e Deletes.

## 📊 Modelo Lógico
O sistema conta com as entidades:
* **Cliente** (1:N com Projeto)
* **Projeto** (N:N com Material)
* **Material**
* **Utiliza** (Tabela associativa)

## 🚀 Como executar
1. Importe o arquivo 01 no seu SGBD.
2. Execute o arquivo 02 para carregar os dados.
3. Teste as queries do arquivo 03.
