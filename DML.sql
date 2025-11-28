-- Inserção em CATEGORIA
INSERT INTO CATEGORIA (id_categoria, nome) VALUES
(1, 'Educação Infantil'),
(2, 'Saúde e Bem-Estar'),
(3, 'Meio Ambiente');

-- Inserção em PROJETO (usando FK id\_categoria)
INSERT INTO PROJETO (id_projeto, id_categoria, nome, data_inicio, data_fim_previsto, orcamento) VALUES
(101, 1, 'Apoio Escolar Comunitário', '2025-01-10', '2025-12-31', 15000.00),
(102, 2, 'Campanha de Vacinação', '2025-03-01', '2025-04-15', 8000.00),
(103, 1, 'Oficina de Contação de Histórias', '2025-06-01', '2025-07-30', 4500.00);

-- Inserção em VOLUNTARIO
INSERT INTO VOLUNTARIO (id_voluntario, nome, data_nascimento, cpf, email) VALUES
(201, 'Ana Clara Silva', '1995-05-15', '11111111111', 'ana.clara@email.com'),
(202, 'Bruno Mendes', '1988-10-22', '22222222222', 'bruno.mendes@email.com'),
(203, 'Carla Oliveira', '2000-03-01', '33333333333', 'carla.oli@email.com');

-- Inserção em TELEFONE\_VOL (usando FK id\_voluntario)
INSERT INTO TELEFONE_VOL (id_voluntario, telefone) VALUES
(201, '5511987654321'),
(201, '551130001234'),
(202, '5521998877665');

-- Inserção em HABILIDADE (usando FK id_voluntario)
INSERT INTO HABILIDADE (id_voluntario, nome_habilidade) VALUES
(201, 'Marketing Digital'),
(202, 'Desenvolvimento Web'),
(203, 'Apoio Administrativo'),
(202, 'Design Gráfico');

-- Inserção em DOADOR
INSERT INTO DOADOR (id_doador, nome, tipo_pessoa, documento) VALUES
(301, 'Empresa Solidária LTDA', 'J', '12345678000190'),
(302, 'Fernando Rocha', 'F', '44444444444'),
(303, 'Gabriela Lima', 'F', '55555555555');

-- Inserção em DOACAO (usando FK id_doador e id_projeto)
INSERT INTO DOACAO (id_doacao, id_doador, id_projeto, valor, data_doacao) VALUES
(401, 301, 101, 5000.00, '2025-01-05'),
(402, 302, 101, 150.00, '2025-01-15'),
(403, 301, 102, 3000.00, '2025-02-20'),
(404, 303, 101, 50.00, '2025-03-10');

-- Inserção em PARTICIPACAO_VOLUNTARIO (usando FK id_voluntario e id_projeto)
INSERT INTO PARTICIPACAO_VOLUNTARIO (id_voluntario, id_projeto, carga_horaria) VALUES
(201, 101, 40),
(202, 101, 60),
(203, 102, 25);



-- 2. Script SQL com duas a cinco consultas usando SELECT (JOIN, etc.)


-- Consulta 1: Total Arrecadado por Projeto (Usando JOIN e GROUP BY)
SELECT
    P.nome AS Projeto,
    C.nome AS Categoria,
    SUM(D.valor) AS Total_Doado
FROM
    PROJETO P
INNER JOIN
    CATEGORIA C ON P.id_categoria = C.id_categoria
INNER JOIN
    DOACAO D ON P.id_projeto = D.id_projeto
GROUP BY
    P.nome, C.nome
ORDER BY
    Total_Doado DESC;

-- Consulta 2: Voluntários em Projeto Específico e suas Cargas Horárias (Usando JOIN e WHERE)
SELECT
    V.nome AS Voluntario,
    P.nome AS Projeto,
    PV.carga_horaria AS Carga_Horaria
FROM
    VOLUNTARIO V
INNER JOIN
    PARTICIPACAO_VOLUNTARIO PV ON V.id_voluntario = PV.id_voluntario
INNER JOIN
    PROJETO P ON PV.id_projeto = P.id_projeto
WHERE
    P.nome = 'Apoio Escolar Comunitário'
ORDER BY
    Carga_Horaria DESC;

-- Consulta 3: Os 2 Doadores com Maior Contribuição (Usando GROUP BY, ORDER BY e LIMIT)
SELECT
    DOR.nome AS Doador,
    SUM(DC.valor) AS Valor_Total_Doado
FROM
    DOADOR DOR
INNER JOIN
    DOACAO DC ON DOR.id_doador = DC.id_doador
GROUP BY
    DOR.nome
ORDER BY
    Valor_Total_Doado DESC
LIMIT 2;

-- Consulta 4: Voluntários e suas Habilidades (JOIN de 3 tabelas)
SELECT
    V.nome AS Voluntario,
    H.nome_habilidade AS Habilidade
FROM
    VOLUNTARIO V
INNER JOIN
    HABILIDADE H ON V.id_voluntario = H.id_voluntario
ORDER BY
    V.nome;

-- Consulta 5: Projetos com orçamento acima da média (Subconsulta)
SELECT
    nome,
    orcamento
FROM
    PROJETO
WHERE
    orcamento > (SELECT AVG(orcamento) FROM PROJETO);


-- 3. Script com ao menos três comandos de UPDATE e três de DELETE

-- COMANDOS UPDATE

-- U1: Aumentar o valor de todas as doações da 'Empresa Solidária LTDA' em 15%.
UPDATE DOACAO
SET valor = valor * 1.15
WHERE id_doador = (SELECT id_doador FROM DOADOR WHERE nome = 'Empresa Solidária LTDA');

-- U2: Atualizar o email de um voluntário (Bruno Mendes)
UPDATE VOLUNTARIO
SET email = 'bruno.mendes.ong@ong.org'
WHERE id_voluntario = 202;

-- U3: Corrigir a carga horária de participação de um voluntário em um projeto (Carla Oliveira no Campanha de Vacinação)
UPDATE PARTICIPACAO_VOLUNTARIO
SET carga_horaria = 35
WHERE id_voluntario = 203 AND id_projeto = 102;


-- COMANDOS DELETE

-- D1: Excluir um telefone específico de um voluntário (Telefone 551130001234 de Ana Clara Silva)
-- Assumindo que o AUTO_INCREMENT de TELEFONE_VOL começou em 1
DELETE FROM TELEFONE_VOL
WHERE id_voluntario = 201 AND telefone = '551130001234';

-- D2: Excluir participações voluntárias com baixa carga horária (menos de 30h)
DELETE FROM PARTICIPACAO_VOLUNTARIO
WHERE carga_horaria < 30; -- Isto removerá a participação da Carla Oliveira.

-- D3: Excluir um doador que fez a doação de menor valor (Doador 'Gabriela Lima', doação 404).
-- O ON DELETE RESTRICT garante que precisamos deletar a doação primeiro.
DELETE FROM DOACAO WHERE id_doacao = 404; 
DELETE FROM DOADOR WHERE id_doador = 303; 

SELECT
    V.nome AS Voluntario,
    H.habilidade AS Habilidade
FROM
    VOLUNTARIO V
INNER JOIN
    HABILIDADE H ON V.id_voluntario = H.id_voluntario
ORDER BY
    V.nome;
	
SELECT
    P.nome,
    P.orcamento
FROM
    PROJETO P
INNER JOIN
    CATEGORIA C ON P.id_categoria = C.id_categoria
WHERE
    C.nome = 'Educação Infantil'
AND
    P.orcamento > (SELECT AVG(orcamento) FROM PROJETO);
	
-- U1: Aumentar o valor de doações de um doador específico em 10%
UPDATE DOACAO
SET valor = valor * 1.10
WHERE id_doador = (SELECT id_doador FROM DOADOR WHERE nome = 'Empresa Solidária LTDA');

-- U2: Atualizar o email de um voluntário
UPDATE VOLUNTARIO
SET email = 'bruno.mendes.novo@ong.org'
WHERE cpf = '222.222.222-22';

-- U3: Corrigir o orçamento de um projeto específico
UPDATE PROJETO
SET orcamento = 20000.00
WHERE nome = 'Apoio Escolar Comunitário';

-- D1: Excluir um telefone específico (Chave Primária Composta)
DELETE FROM TELEFONE_VOL
WHERE id_voluntario = 101 AND telefone = '551130001234';

-- D2: Excluir o doador 'Gabriela Lima' (Assumindo que a FK na tabela DOACAO é ON DELETE CASCADE, caso contrário, deve-se deletar a doação 504 primeiro)
-- Se não for CASCADE, a remoção da doação deve vir primeiro:
-- DELETE FROM DOACAO WHERE id\_doador = 203;
DELETE FROM DOADOR
WHERE nome = 'Gabriela Lima' AND tipo_pessoa = 'F';

-- D3: Remover participações voluntárias com baixa carga horária
DELETE FROM PARTICIPACAO_VOLUNTARIO
WHERE carga_horaria < 30;