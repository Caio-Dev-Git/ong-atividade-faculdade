# ong-atividade-faculdade
atividade da faculdade aula modelagem banco de dados
# Atividade 4: Implementação SQL - ONG Esperança

Este repositório contém os scripts SQL para a implementação física e manipulação de dados do modelo de banco de dados relacional da **ONG Esperança**, desenvolvido na disciplina [Nome da Disciplina].

O projeto lógico original foi normalizado até a 3ª Forma Normal (3FN).

# Modelo do Projeto (Mini-Mundo)

O banco de dados é composto pelas seguintes 8 tabelas:

- CATEGORIA
- PROJETO
- VOLUNTARIO
- TELEFONE_VOL
- HABILIDADE
- DOADOR
- DOACAO
- PARTICIPACAO_VOLUNTARIO

Instruções de Execução

Os scripts foram desenvolvidos e testados no **MySQL 8.0**. Para executar o projeto, o usuário deve ter privilégios para criar um novo banco de dados.

1. Criação do Banco de Dados e Estrutura (DDL)

Este script cria o banco de dados `ONG_ESPERANCA` e todas as tabelas, definindo chaves primárias e estrangeiras.

bash
# Executar este arquivo usando o cliente MySQL (Command Line ou Workbench)
SOURCE 01_ddl_create_tables.sql;

2. Carga e Manipulação de Dados (DML)
Este script insere os dados iniciais e executa os comandos de manipulação (SELECT, UPDATE, DELETE) exigidos pela atividade.

# Executar a inserção de dados e os comandos de manipulação
SOURCE 02_dml_manipulation.sql;

# Conteúdo dos Scripts
O arquivo 02_dml_manipulation.sql inclui as seguintes seções obrigatórias:

A. Comandos SELECT (5 Consultas Complexas)
Foram elaboradas 5 consultas que demonstram a integração dos dados através de JOINs, subconsultas e funções de agregação, incluindo:

Total Arrecadado por Projeto (JOIN e GROUP BY).

Voluntários em Projeto Específico.

Os 2 Doadores com Maior Contribuição (LIMIT).

Voluntários e suas Habilidades.

Projetos com orçamento acima da média (Subconsulta).

B. Comandos UPDATE e DELETE
Foram implementados 3 comandos UPDATE e 3 comandos DELETE com condições, garantindo a integridade referencial dos dados.

Ação,Descrição
UPDATE 1,Aumentar o valor de doações de um doador específico.
UPDATE 2,Atualizar o e-mail de um voluntário.
UPDATE 3,Corrigir a carga horária de participação de um voluntário.
DELETE 1,Excluir um telefone específico de um voluntário.
DELETE 2,Excluir participações de baixa carga horária.
DELETE 3,Excluir um doador de baixo valor (com remoção prévia da doação).

Desenvolvido por: Caio Rodrigues