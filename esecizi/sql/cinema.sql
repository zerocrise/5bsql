-- Crea database
DROP DATABASE IF EXISTS cinema;
CREATE DATABASE cinema CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cinema;

-- Tabelle
CREATE TABLE Generi (
    id_genere INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Film (
    id_film INT AUTO_INCREMENT PRIMARY KEY,
    titolo VARCHAR(100) NOT NULL,
    trama TEXT,
    durata_min INT NOT NULL CHECK (durata_min > 0),
    data_uscita DATE NOT NULL
);

CREATE TABLE Film_Generi (
    id_film INT,
    id_genere INT,
    PRIMARY KEY (id_film, id_genere),
    FOREIGN KEY (id_film) REFERENCES Film(id_film) ON DELETE CASCADE,
    FOREIGN KEY (id_genere) REFERENCES Generi(id_genere) ON DELETE CASCADE
);

CREATE TABLE Attori (
    id_attore INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    data_nascita DATE NOT NULL
);

CREATE TABLE Ruoli (
    id_ruolo INT AUTO_INCREMENT PRIMARY KEY,
    descrizione VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Recitazioni (
    id_film INT,
    id_attore INT,
    id_ruolo INT NOT NULL,
    PRIMARY KEY (id_film, id_attore),
    FOREIGN KEY (id_film) REFERENCES Film(id_film) ON DELETE CASCADE,
    FOREIGN KEY (id_attore) REFERENCES Attori(id_attore) ON DELETE CASCADE,
    FOREIGN KEY (id_ruolo) REFERENCES Ruoli(id_ruolo)
);

-- Inserimento dati: Generi
INSERT INTO Generi (nome) VALUES
('Azione'), ('Romantico'), ('Drammatico'), ('Fantascienza'), ('Commedia');

-- Inserimento dati: Ruoli
INSERT INTO Ruoli (descrizione) VALUES
('Protagonista'), ('Non protagonista');

-- Inserimento dati: Film
INSERT INTO Film (titolo, trama, durata_min, data_uscita) VALUES
('Interstellar', 'Un gruppo di esploratori...', 169, '2014-11-07'),
('Titanic', 'Storia d\'amore su una nave...', 194, '1997-12-19'),
('Titanic', 'Storia d\'amore su una nave...', 194, '1998-01-16'), -- Versione specifica per la query
('Forrest Gump', 'La vita di un uomo...', 142, '1994-07-06'),
('La La Land', 'Storia d\'amore tra musicista e attrice', 128, '2016-12-09'),
('Inception', 'Ladro di segreti...', 148, '2010-07-16'),
('Notting Hill', 'Libraio incontra attrice...', 124, '1999-05-21'),
('Il Padrino', 'Storia della famiglia Corleone', 175, '1972-03-24'),
('Matrix', 'Programmatore scopre realtà virtuale', 136, '1999-03-31'),
('Amélie', 'Giovane donna parigina...', 122, '2001-04-25'),
('Shrek', 'Orco solitario...', 90, '2001-05-18'),
('Blade Runner 2049', 'Cacciatore di replicanti...', 164, '2017-10-06'),
('Casablanca', 'Storia d\'amore durante la guerra', 102, '1942-11-26'),
('Pulp Fiction', 'Storie intrecciate...', 154, '1994-10-14'),
('The Notebook', 'Amore durante la guerra', 123, '2004-06-25');

-- Inserimento dati: Film_Generi
INSERT INTO Film_Generi VALUES
(1, 4), -- Interstellar → Fantascienza
(2, 2), (2, 3), -- Titanic (1997) → Romantico, Drammatico
(3, 2), (3, 3), -- Titanic (1998) → Romantico, Drammatico
(4, 2), (4, 3), -- Forrest Gump → Romantico, Drammatico
(5, 2), (5, 5), -- La La Land → Romantico, Commedia
(6, 1), (6, 4), -- Inception → Azione, Fantascienza
(7, 2), -- Notting Hill → Romantico
(8, 1), (8, 3), -- Il Padrino → Azione, Drammatico
(9, 1), (9, 4), -- Matrix → Azione, Fantascienza
(10, 2), (10, 5), -- Amélie → Romantico, Commedia
(11, 1), (11, 5), -- Shrek → Azione, Commedia
(12, 4), -- Blade Runner 2049 → Fantascienza
(13, 2), (13, 3), -- Casablanca → Romantico, Drammatico
(14, 1), (14, 3), -- Pulp Fiction → Azione, Drammatico
(15, 2); -- The Notebook → Romantico

-- Inserimento dati: Attori
INSERT INTO Attori (nome, cognome, data_nascita) VALUES
('Matthew', 'McConaughey', '1969-11-04'),
('Anne', 'Hathaway', '1982-11-12'),
('Leonardo', 'DiCaprio', '1974-11-11'),
('Kate', 'Winslet', '1975-10-05'),
('Tom', 'Hanks', '1956-07-09'),
('Emma', 'Stone', '1988-11-06'),
('Ryan', 'Gosling', '1980-11-12'),
('Marlon', 'Brando', '1924-04-03'),
('Al', 'Pacino', '1940-04-25'),
('Keanu', 'Reeves', '1964-09-02'),
('Audrey', 'Tautou', '1976-08-09'),
('Mike', 'Myers', '1963-05-23'),
('Ryan', 'Gosling', '1980-11-12'),
('Humphrey', 'Bogart', '1899-12-25'),
('Uma', 'Thurman', '1970-04-29'),
('Rachel', 'McAdams', '1978-11-17');

-- Inserimento dati: Recitazioni
-- Interstellar
INSERT INTO Recitazioni VALUES
(1, 1, 1), -- McConaughey → Protagonista
(1, 2, 1); -- Hathaway → Protagonista

-- Titanic (1998)
INSERT INTO Recitazioni VALUES
(3, 3, 1), -- DiCaprio → Protagonista
(3, 4, 1); -- Winslet → Protagonista

-- Forrest Gump
INSERT INTO Recitazioni VALUES
(4, 5, 1); -- Hanks → Protagonista

-- La La Land
INSERT INTO Recitazioni VALUES
(5, 6, 1), -- Stone → Protagonista
(5, 7, 1); -- Gosling → Protagonista

-- Notting Hill
INSERT INTO Recitazioni VALUES
(7, 15, 1), -- Uma Thurman → Protagonista
(7, 16, 1); -- Rachel McAdams → Protagonista

-- Il Padrino
INSERT INTO Recitazioni VALUES
(8, 8, 1), -- Brando → Protagonista
(8, 9, 2); -- Pacino → Non protagonista

-- Matrix
INSERT INTO Recitazioni VALUES
(9, 10, 1); -- Reeves → Protagonista

-- Amélie
INSERT INTO Recitazioni VALUES
(10, 11, 1); -- Tautou → Protagonista

-- Shrek
INSERT INTO Recitazioni VALUES
(11, 12, 1); -- Myers → Protagonista

-- Blade Runner 2049
INSERT INTO Recitazioni VALUES
(12, 7, 1); -- Gosling → Protagonista

-- Casablanca
INSERT INTO Recitazioni VALUES
(13, 14, 1); -- Bogart → Protagonista

-- Pulp Fiction
INSERT INTO Recitazioni VALUES
(14, 15, 1), -- Thurman → Protagonista
(14, 9, 2); -- Pacino → Non protagonista

-- The Notebook
INSERT INTO Recitazioni VALUES
(15, 16, 1), -- McAdams → Protagonista
(15, 7, 1); -- Gosling → Protagonista

-- Aggiungi ruoli non protagonisti per attori nati dopo il 1970
INSERT INTO Recitazioni VALUES
(6, 1, 2), -- McConaughey in Inception → Non protagonista
(14, 3, 2); -- DiCaprio in Pulp Fiction → Non protagonista
