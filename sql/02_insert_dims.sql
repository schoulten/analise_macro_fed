-- Indicadores
INSERT INTO dim_indicador VALUES
(1, 'IPCA', 'Var. %', 'mensal', 'Índice de Preços ao Consumidor Amplo'),
(2, 'SELIC', '% a.a.', 'diária', 'Taxa básica de juros'),
(3, 'PIB', 'Var. % acum. em 4 períodos', 'trimestral', 'Produto Interno Bruto');

-- Fontes
INSERT INTO dim_fonte VALUES
(1, 'IBGE', 'API', 'https://sidra.ibge.gov.br/'),
(2, 'BCB', 'API', 'https://www3.bcb.gov.br/sgspub/');

-- Valores de exemplo
INSERT INTO fact_valores (id_indicador, id_fonte, data, valor) VALUES
(1, 1, '2023-01-01', 0.53),
(1, 1, '2023-02-01', 0.84),
(2, 2, '2023-01-01', 13.75),
(3, 1, '2022-10-01', 3.0);
