SELECT
    i.nome AS indicador,
    f.nome AS fonte,
    v.data,
    v.valor
FROM fact_valores v
JOIN dim_indicador i ON v.id_indicador = i.id_indicador
JOIN dim_fonte f ON v.id_fonte = f.id_fonte
ORDER BY v.data;
