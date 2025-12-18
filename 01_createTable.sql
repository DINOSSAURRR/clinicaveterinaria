select * from veterinario;

select DISTINCT nome
FROM veterinario;

Delete FROM veterinario 
Where id_veterinario BETWEEN 5 AND 15;

-----------------QUANTAS CONSULTAS CADA VETERINÁRIO FEZ

Select
    v. nome AS veterinario,
    COUNT (c.id_consulta) AS Total_consultas
FROM consulta c
JOIN veterinario v ON v.id_veterinario = c.id_veterinario
Order by v.nome;



-------------QUANTAS CONSULTAS FORAM MAIS DE 2 (DUAS)

Select
    v. nome AS veterinario,
    COUNT (c.id_consulta) AS Total_consultas
FROM consulta c
JOIN veterinario v ON v.id_veterinario = c.id_veterinario
Group by v.nome
HAVING COUNT (c.id_consulta) >2;

