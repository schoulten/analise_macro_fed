-- Dimensão Indicador
CREATE TABLE IF NOT EXISTS dim_indicador (
    id_indicador INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    unidade TEXT,
    frequencia TEXT,
    descricao TEXT
);

-- Dimensão Fonte
CREATE TABLE IF NOT EXISTS dim_fonte (
    id_fonte INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    tipo TEXT,
    url TEXT
);

-- Tabela Fato
CREATE TABLE IF NOT EXISTS fact_valores (
    id_valor INTEGER PRIMARY KEY,
    id_indicador INTEGER NOT NULL,
    id_fonte INTEGER NOT NULL,
    data DATE NOT NULL,
    valor REAL NOT NULL,
    FOREIGN KEY (id_indicador) REFERENCES dim_indicador(id_indicador),
    FOREIGN KEY (id_fonte) REFERENCES dim_fonte(id_fonte)
);