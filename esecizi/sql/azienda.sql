CREATE DATABASE IF NOT EXISTS azienda;
USE azienda;

-- Tabella 1: Dipartimenti (La tabella "Padre")
CREATE TABLE dipartimenti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_dipartimento VARCHAR(50) NOT NULL,
    sede VARCHAR(50)
);

-- Tabella 2: Dipendenti (La tabella "Figlio" che punta ai dipartimenti)
CREATE TABLE dipendenti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    cognome VARCHAR(50),
    stipendio DECIMAL(10, 2),
    data_assunzione DATE,
    id_dipartimento INT,
    FOREIGN KEY (id_dipartimento) REFERENCES dipartimenti(id)
);

-- Popolamento Dipartimenti
INSERT INTO dipartimenti (nome_dipartimento, sede) VALUES
('IT & Sviluppo', 'Milano'),
('Risorse Umane', 'Roma'),
('Vendite', 'Milano'),
('Marketing', 'Torino');

-- Popolamento Dipendenti
INSERT INTO dipendenti (nome, cognome, stipendio, data_assunzione, id_dipartimento) VALUES
('Mario', 'Rossi', 2500.00, '2020-01-15', 1), -- IT
('Luca', 'Bianchi', 1800.00, '2021-03-10', 3), -- Vendite
('Giulia', 'Verdi', 3200.00, '2019-05-20', 1), -- IT
('Anna', 'Neri', 2100.00, '2022-07-01', 2), -- HR
('Paolo', 'Gialli', 1900.00, '2021-11-15', 3), -- Vendite
('Sofia', 'Viola', 2800.00, '2020-09-10', 4), -- Marketing
('Marco', 'Azzurri', 1700.00, '2023-02-01', 3), -- Vendite
('Elena', 'Marroni', 4000.00, '2018-12-01', 1); -- IT
