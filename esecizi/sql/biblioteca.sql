-- Crea database
CREATE DATABASE IF NOT EXISTS biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE biblioteca;

-- Tabella Autori
CREATE TABLE Autori (
    id_autore INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL
);

-- Tabella Libri
CREATE TABLE Libri (
    isbn VARCHAR(20) PRIMARY KEY,
    titolo VARCHAR(100) NOT NULL,
    id_autore INT NOT NULL,
    anno_pubblicazione SMALLINT NOT NULL,
    FOREIGN KEY (id_autore) REFERENCES Autori(id_autore)
);

-- Tabella Lettori
CREATE TABLE Lettori (
    id_lettore INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Tabella Prestiti
CREATE TABLE Prestiti (
    id_prestito INT AUTO_INCREMENT PRIMARY KEY,
    id_lettore INT NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    data_prestito DATE NOT NULL,
    data_restituzione DATE NULL,
    FOREIGN KEY (id_lettore) REFERENCES Lettori(id_lettore) ON DELETE CASCADE,
    FOREIGN KEY (isbn) REFERENCES Libri(isbn) ON DELETE CASCADE
);

-- Inserimento Autori
INSERT INTO Autori (nome, cognome) VALUES
('Italo', 'Calvino'),
('Umberto', 'Eco'),
('Gabriel García', 'Márquez'),
('Jane', 'Austen'),
('George', 'Orwell');

-- Inserimento Libri
INSERT INTO Libri (isbn, titolo, id_autore, anno_pubblicazione) VALUES
('978-0-394-50000-1', 'Le città invisibili', 1, 1972),
('978-0-15-603466-5', 'Il nome della rosa', 2, 1980),
('978-0-06-088356-7', 'Cent\'anni di solitudine', 3, 1967),
('978-0-14-143951-8', 'Orgoglio e pregiudizio', 4, 1813),
('978-0-452-28423-4', '1984', 5, 1949),
('978-0-547-24776-2', 'La tregua', 1, 1953);

-- Inserimento Lettori
INSERT INTO Lettori (nome, cognome, email) VALUES
('Marco', 'Rossi', 'marco.rossi@email.com'),
('Laura', 'Bianchi', 'laura.bianchi@email.com'),
('Giovanni', 'Verdi', 'giovanni.verdi@email.com'),
('Elena', 'Romano', 'elena.romano@email.com'),
('Paolo', 'Ferrari', 'paolo.ferrari@email.com');

-- Inserimento Prestiti (dati bilanciati per mostrare differenze)
INSERT INTO Prestiti (id_lettore, isbn, data_prestito, data_restituzione) VALUES
-- Marco Rossi: 4 prestiti
(1, '978-0-394-50000-1', '2025-01-10', '2025-02-01'),
(1, '978-0-15-603466-5', '2025-01-15', NULL),
(1, '978-0-06-088356-7', '2025-02-01', NULL),
(1, '978-0-452-28423-4', '2025-02-10', NULL),
-- Laura Bianchi: 1 prestito
(2, '978-0-14-143951-8', '2025-01-20', '2025-02-05'),
-- Giovanni Verdi: 3 prestiti
(3, '978-0-394-50000-1', '2025-01-05', NULL),
(3, '978-0-547-24776-2', '2025-01-25', NULL),
(3, '978-0-452-28423-4', '2025-02-05', NULL),
-- Elena Romano: 2 prestiti
(4, '978-0-15-603466-5', '2025-01-12', '2025-01-30'),
(4, '978-0-06-088356-7', '2025-02-02', NULL),
-- Paolo Ferrari: 1 prestito
(5, '978-0-14-143951-8', '2025-02-01', NULL);
-- Aggiungi un libro recente MAI prestato
INSERT INTO Libri (isbn, titolo, id_autore, anno_pubblicazione) VALUES
('978-0-12345678-9', 'La città dei sogni', 1, 2023);

-- Aggiungi un prestito con ritardo (simulato)
UPDATE Prestiti
SET data_restituzione = '2025-03-15'
WHERE id_prestito = 1;  -- Marco Rossi aveva preso in prestito il 2025-01-10 → 64 giorni!
