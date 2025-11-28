-- Cria o banco de dados e o seleciona para uso
CREATE DATABASE IF NOT EXISTS ONG_ESPERANCA;
USE ONG_ESPERANCA;

-- 1. Tabela CATEGORIA (Dependência zero)
CREATE TABLE CATEGORIA (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Tabela PROJETO (Depende de CATEGORIA)
CREATE TABLE PROJETO (
    id_projeto INT PRIMARY KEY AUTO_INCREMENT,
    id_categoria INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim_previsto DATE,
    orcamento DECIMAL(10, 2) NOT NULL,
    
    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
        ON DELETE RESTRICT -- Impede exclusão de categoria com projetos
);

-- 3. Tabela VOLUNTARIO
CREATE TABLE VOLUNTARIO (
    id_voluntario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Tabela TELEFONE\_VOL (Depende de VOLUNTARIO)
CREATE TABLE TELEFONE_VOL (
    id_telefone INT PRIMARY KEY AUTO_INCREMENT,
    id_voluntario INT NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    
    FOREIGN KEY (id_voluntario) REFERENCES VOLUNTARIO(id_voluntario)
        ON DELETE CASCADE 
);

-- 5. Tabela HABILIDADE (Depende de VOLUNTARIO)
CREATE TABLE HABILIDADE (
    id_habilidade INT PRIMARY KEY AUTO_INCREMENT,
    id_voluntario INT NOT NULL,
    nome_habilidade VARCHAR(50) NOT NULL,
    
    FOREIGN KEY (id_voluntario) REFERENCES VOLUNTARIO(id_voluntario)
        ON DELETE CASCADE,
    UNIQUE (id_voluntario, nome_habilidade) 
);

-- 6. Tabela DOADOR
CREATE TABLE DOADOR (
    id_doador INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tipo_pessoa CHAR(1) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE
);

-- 7. Tabela DOACAO (Depende de DOADOR e PROJETO)
CREATE TABLE DOACAO (
    id_doacao INT PRIMARY KEY AUTO_INCREMENT,
    id_doador INT NOT NULL,
    id_projeto INT NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    data_doacao DATE NOT NULL,
    
    FOREIGN KEY (id_doador) REFERENCES DOADOR(id_doador)
        ON DELETE RESTRICT,
    FOREIGN KEY (id_projeto) REFERENCES PROJETO(id_projeto)
        ON DELETE RESTRICT
);

-- 8. Tabela PARTICIPACAO\_VOLUNTARIO (Depende de VOLUNTARIO e PROJETO)
CREATE TABLE PARTICIPACAO_VOLUNTARIO (
    id_participacao INT PRIMARY KEY AUTO_INCREMENT,
    id_voluntario INT NOT NULL,
    id_projeto INT NOT NULL,
    carga_horaria INT NOT NULL,
    
    FOREIGN KEY (id_voluntario) REFERENCES VOLUNTARIO(id_voluntario)
        ON DELETE RESTRICT,
    FOREIGN KEY (id_projeto) REFERENCES PROJETO(id_projeto)
        ON DELETE RESTRICT,
    UNIQUE (id_voluntario, id_projeto)
);