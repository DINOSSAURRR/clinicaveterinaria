select * from medicamento


----update---

UPDATE medicamento
    set nome='dipirona'
    where id_medicamento=2
     
select * from medicamento


UPDATE medicamento
    set data_validade= '2035-11-10'
    where id_medicamento=1
    
select * from medicamento


select
    co.id_consulta,
    co.data,
    v.nome AS veterinario,
    v.crmv
From consulta co
JOIN veterinario v ON v.id_veterinario = co.id_veterinario;