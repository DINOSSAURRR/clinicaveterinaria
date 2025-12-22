--
-- File generated with SQLiteStudio v3.4.17 on seg dez 22 12:54:09 2025
--
-- Text encoding used: UTF-8
--
PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

-- Table: cliente
CREATE TABLE IF NOT EXISTS cliente (
  id_cliente   INTEGER PRIMARY KEY,
  nome         TEXT NOT NULL,
  telefone     TEXT,
  CHECK (telefone IS NULL OR length(telefone) <= 15)
);

-- Table: consulta
CREATE TABLE IF NOT EXISTS consulta (
  id_consulta    INTEGER PRIMARY KEY,
  data           TEXT NOT NULL, -- 'YYYY-MM-DD' ou 'YYYY-MM-DD HH:MM:SS'
  id_pet         INTEGER NOT NULL,
  id_veterinario INTEGER NOT NULL,
  tipo_servico   TEXT NOT NULL,
  FOREIGN KEY (id_pet) REFERENCES pet(id_pet)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  FOREIGN KEY (id_veterinario) REFERENCES veterinario(id_veterinario)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

-- Table: medicamento
CREATE TABLE IF NOT EXISTS medicamento (
  id_medicamento INTEGER PRIMARY KEY,
  nome           TEXT NOT NULL,
  quantidade     INTEGER CHECK (quantidade IS NULL OR quantidade >= 0),
  data_validade  TEXT
);

-- Table: medicamento_consulta
CREATE TABLE IF NOT EXISTS medicamento_consulta (
  id_consulta    INTEGER NOT NULL,
  id_medicamento INTEGER NOT NULL,
  id_veterinario INTEGER,        -- opcional: quem aplicou
  dose_aplicada  TEXT,
  PRIMARY KEY (id_consulta, id_medicamento),
  FOREIGN KEY (id_consulta) REFERENCES consulta(id_consulta)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  FOREIGN KEY (id_medicamento) REFERENCES medicamento(id_medicamento)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  FOREIGN KEY (id_veterinario) REFERENCES veterinario(id_veterinario)
    ON UPDATE CASCADE
    ON DELETE SET NULL
);

-- Table: pet
CREATE TABLE IF NOT EXISTS pet (
  id_pet     INTEGER PRIMARY KEY,
  nome       TEXT NOT NULL,
  especie    TEXT NOT NULL,
  idade      INTEGER CHECK (idade IS NULL OR idade >= 0),
  id_cliente INTEGER NOT NULL,
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

-- Table: veterinario
CREATE TABLE IF NOT EXISTS veterinario (
  id_veterinario INTEGER PRIMARY KEY,
  nome           TEXT NOT NULL,
  crmv           TEXT NOT NULL UNIQUE
);

-- Index: idx_consulta_pet
CREATE INDEX IF NOT EXISTS idx_consulta_pet ON consulta(id_pet);

-- Index: idx_consulta_vet
CREATE INDEX IF NOT EXISTS idx_consulta_vet ON consulta(id_veterinario);

-- Index: idx_mc_medicamento
CREATE INDEX IF NOT EXISTS idx_mc_medicamento ON medicamento_consulta(id_medicamento);

-- Index: idx_mc_vet
CREATE INDEX IF NOT EXISTS idx_mc_vet ON medicamento_consulta(id_veterinario);

-- Index: idx_pet_cliente
CREATE INDEX IF NOT EXISTS idx_pet_cliente ON pet(id_cliente);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
