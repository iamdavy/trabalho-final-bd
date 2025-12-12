SELECT 
    v.CRMV,
    v.Nome AS Nome_Veterinario,
    COUNT(c.Data_hora) AS Total_Consultas
FROM VETERINARIO v
INNER JOIN CONSULTA c ON v.CRMV = c.CRMV_veterinario
GROUP BY v.CRMV, v.Nome
HAVING COUNT(c.Data_hora) > 10
ORDER BY Total_Consultas DESC;

SELECT 
    a1.Codigo,
    a1.Nome AS Nome_Animal,
    a1.Raca,
    COUNT(c1.Data_hora) AS Total_Consultas
FROM ANIMAL a1
INNER JOIN CONSULTA c1 ON a1.Codigo = c1.Codigo_animal
GROUP BY a1.Codigo, a1.Nome, a1.Raca
HAVING COUNT(c1.Data_hora) >= ALL (
    SELECT COUNT(c2.Data_hora)
    FROM ANIMAL a2
    INNER JOIN CONSULTA c2 ON a2.Codigo = c2.Codigo_animal
    WHERE a2.Raca = a1.Raca
    GROUP BY a2.Codigo
)
ORDER BY a1.Raca, Total_Consultas DESC;

SELECT 
    a.Codigo,
    a.Nome AS Nome_Animal,
    a.Raca,
    COUNT(c.Data_hora) AS Total_Consultas
FROM ANIMAL a
INNER JOIN CONSULTA c ON a.Codigo = c.Codigo_animal
WHERE EXISTS (
    SELECT 1 
    FROM CONSULTA c2 
    WHERE c2.Codigo_animal = a.Codigo
)
AND NOT EXISTS (
    SELECT 1 
    FROM VACINA v 
    WHERE v.Codigo_animal = a.Codigo
)
GROUP BY a.Codigo, a.Nome, a.Raca
ORDER BY Total_Consultas DESC;

SELECT 
    a.Codigo,
    a.Nome,
    a.Raca,
    c.Nome AS Nome_Dono
FROM ANIMAL a
INNER JOIN CLIENTE c ON a.CPF_dono = c.CPF
WHERE NOT EXISTS (
    SELECT 1 
    FROM VACINA v 
    WHERE v.Codigo_animal = a.Codigo
)
ORDER BY a.Nome;

SELECT 
    v.CRMV,
    v.Nome AS Nome_Veterinario,
    COUNT(c.Data_hora) AS Total_Consultas,
    CURRENT_DATE - v.Data_admissao AS Dias_Trabalhados
FROM VETERINARIO v
LEFT JOIN CONSULTA c ON v.CRMV = c.CRMV_veterinario
GROUP BY v.CRMV, v.Nome, v.Data_admissao
ORDER BY Total_Consultas DESC

SELECT DISTINCT
    c.CPF,
    c.Nome AS Nome_Cliente,
    c.Cidade,
    a.Raca
FROM CLIENTE c
INNER JOIN ANIMAL a ON c.CPF = a.CPF_dono
WHERE a.Raca IN ('Labrador', 'Golden Retriever', 'Bulldog', 'Pastor Alemão', 'Yorkshire')
ORDER BY c.Nome, a.Raca;

SELECT 
    c.CPF,
    c.Nome AS Nome_Cliente,
    STRING_AGG(DISTINCT t.Numero_telefone, ', ') AS Telefones,
    COUNT(DISTINCT a.Codigo) AS Total_Animais
FROM CLIENTE c
LEFT JOIN TEL_CLIENTE t ON c.CPF = t.CPF_cliente
LEFT JOIN ANIMAL a ON c.CPF = a.CPF_dono
GROUP BY c.CPF, c.Nome
ORDER BY c.Nome

SELECT DISTINCT
    v.CRMV,
    v.Nome AS Nome_Veterinario,
    a.Raca,
    COUNT(c.Data_hora) AS Consultas_Nesta_Raca
FROM VETERINARIO v
INNER JOIN CONSULTA c ON v.CRMV = c.CRMV_veterinario
INNER JOIN ANIMAL a ON c.Codigo_animal = a.Codigo
WHERE a.Raca IN ('Labrador', 'Golden Retriever', 'Bulldog')
GROUP BY v.CRMV, v.Nome, a.Raca
ORDER BY v.Nome, a.Raca;

SELECT 
    c.CPF,
    c.Nome AS Nome_Cliente,
    c.Cidade,
    a.Codigo AS Codigo_Animal,
    a.Nome AS Nome_Animal,
    a.Raca,
    a.Tamanho
FROM CLIENTE c
INNER JOIN ANIMAL a ON c.CPF = a.CPF_dono
ORDER BY c.Nome, a.Nome;

SELECT 
    c.CPF,
    c.Nome AS Nome_Cliente,
    COUNT(a.Codigo) AS Total_Animais
FROM CLIENTE c
LEFT JOIN ANIMAL a ON c.CPF = a.CPF_dono
GROUP BY c.CPF, c.Nome
ORDER BY Total_Animais DESC, c.Nome;

SELECT 
    a.Codigo AS Codigo_Animal,
    a.Nome AS Nome_Animal,
    a.Raca,
    v.Nome_imunizante AS Vacina,
    v.Data_aplicacao
FROM ANIMAL a
LEFT JOIN VACINA v ON a.Codigo = v.Codigo_animal
ORDER BY a.Nome, v.Data_aplicacao DESC;

SELECT 
    c.Data_hora,
    a.Nome AS Nome_Animal,
    a.Raca,
    cl.Nome AS Nome_Dono,
    v.Nome AS Nome_Veterinario,
    c.Diagnostico,
    c.Tratamento
FROM CONSULTA c
INNER JOIN ANIMAL a ON c.Codigo_animal = a.Codigo
INNER JOIN CLIENTE cl ON a.CPF_dono = cl.CPF
INNER JOIN VETERINARIO v ON c.CRMV_veterinario = v.CRMV
WHERE c.Data_hora >= CURRENT_DATE - INTERVAL '5 year'
ORDER BY c.Data_hora DESC

SELECT 
    a.Codigo,
    a.Nome AS Nome_Animal,
    a.Raca,
    COUNT(DISTINCT v.Nome_imunizante) AS Tipos_Vacina_Aplicados
FROM ANIMAL a
INNER JOIN VACINA v ON a.Codigo = v.Codigo_animal
WHERE v.Nome_imunizante = 'V8' OR v.Nome_imunizante = 'Antirrábica'
GROUP BY a.Codigo, a.Nome, a.Raca
HAVING COUNT(DISTINCT v.Nome_imunizante) >= 2
ORDER BY a.Nome;

SELECT 
    a.Codigo,
    a.Nome AS Nome_Animal,
    a.Raca,
    cl.Nome AS Nome_Dono,
    COUNT(c.Data_hora) AS Total_Consultas
FROM ANIMAL a
INNER JOIN CLIENTE cl ON a.CPF_dono = cl.CPF
LEFT JOIN CONSULTA c ON a.Codigo = c.Codigo_animal
GROUP BY a.Codigo, a.Nome, a.Raca, cl.Nome
ORDER BY Total_Consultas DESC
LIMIT 10;

SELECT 
    TO_CHAR(v.data_aplicacao, 'YYYY-MM') AS Mes_Ano,
    v.nome_imunizante AS Tipo_Vacina,
    COUNT(*) AS Total_Aplicacoes
FROM vacina v
GROUP BY TO_CHAR(v.data_aplicacao, 'YYYY-MM'), v.nome_imunizante
ORDER BY Mes_Ano DESC, Total_Aplicacoes DESC

SELECT 
    v.CRMV,
    v.Nome AS Nome_Veterinario,
    v.Data_admissao,
    CURRENT_DATE - v.Data_admissao AS Dias_Experiencia,
    COUNT(c.Data_hora) AS Total_Consultas
FROM VETERINARIO v
LEFT JOIN CONSULTA c ON v.CRMV = c.CRMV_veterinario
GROUP BY v.CRMV, v.Nome, v.Data_admissao
ORDER BY Dias_Experiencia DESC, Total_Consultas DESC
