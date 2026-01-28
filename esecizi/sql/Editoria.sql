DROP DATABASE IF EXISTS Editoria;
CREATE DATABASE Editoria;
USE Editoria;

CREATE TABLE Pubblicazioni (
    codice INT AUTO_INCREMENT PRIMARY KEY,
    titolo VARCHAR(15) NOT NULL UNIQUE,
    periodicita ENUM('Mensile','Annuale','Settimanale','Bimestrale') NOT NULL,
    tipo VARCHAR(10) NOT NULL
);

CREATE TABLE NumeroPubb (
    idNum INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL,
    data DATETIME NOT NULL,
    pubblicazione INT NOT NULL,
    FOREIGN KEY (pubblicazione) REFERENCES Pubblicazioni(codice),
    UNIQUE (numero, pubblicazione)
);

CREATE TABLE Articoli (
    idArticolo INT AUTO_INCREMENT PRIMARY KEY,
    titolo VARCHAR(50) NOT NULL,
    contenuto TEXT NOT NULL,
    numeroPubb INT NOT NULL,
    FOREIGN KEY (numeroPubb) REFERENCES NumeroPubb(idNum)
);

CREATE TABLE Abbonati (
    codiceFiscale CHAR(16) PRIMARY KEY,
    cognome VARCHAR(20) NOT NULL,
    nome VARCHAR(20) NOT NULL,
    telefono VARCHAR(15),
    via VARCHAR(15),
    citta VARCHAR(15),
    civico VARCHAR(6),
    cap CHAR(5)
);

CREATE TABLE Abbonamenti (
    idAbbonamenti INT AUTO_INCREMENT PRIMARY KEY,
    data DATETIME NOT NULL,
    validita VARCHAR(10) NOT NULL,
    abbonato CHAR(16) NOT NULL,
    pubblicazione INT NOT NULL,
    FOREIGN KEY (abbonato) REFERENCES Abbonati(codiceFiscale),
    FOREIGN KEY (pubblicazione) REFERENCES Pubblicazioni(codice)
);

CREATE TABLE Argomenti (
    idArgomento INT AUTO_INCREMENT PRIMARY KEY,
    descrizione TEXT NOT NULL UNIQUE
);

CREATE TABLE Tratta (
    argomento INT NOT NULL,
    pubblicazione INT NOT NULL,
    PRIMARY KEY (argomento, pubblicazione),
    FOREIGN KEY (argomento) REFERENCES Argomenti(idArgomento),
    FOREIGN KEY (pubblicazione) REFERENCES Pubblicazioni(codice)
);
-- Pubblicazioni
INSERT INTO Pubblicazioni (titolo, periodicita, tipo) VALUES
('Java','Mensile','Rivista'),
('SQL','Mensile','Rivista'),
('JavaScript','Settimanale','Rivista'),
('Python','Mensile','Rivista');

-- Numeri pubblicati
INSERT INTO NumeroPubb (numero, data, pubblicazione) VALUES
(1,'2015-02-10',1),
(2,'2015-06-15',1),
(1,'2015-03-05',2),
(1,'2014-11-20',3),
(2,'2015-09-01',3),
(1,'2015-01-10',4);

-- Articoli
INSERT INTO Articoli (titolo, contenuto, numeroPubb) VALUES
('Classi Java','Contenuto A',1),
('Stream Java','Contenuto B',2),
('Join SQL','Contenuto C',3),
('Funzioni JS','Contenuto D',5),
('Async JS','Contenuto E',5),
('Funzioni Python','Contenuto F',6);

-- Abbonati
INSERT INTO Abbonati VALUES
('FLNGGR70A01H501Z','Filini','Giorgio','333111222','Via Roma','Roma','10','00100'),
('RSSMRA80A01H501Z','Rossi','Maria','333222333','Via Milano','Milano','20','20100'),
('BNCLRA90A01H501Z','Bianchi','Laura','333444555','Via Napoli','Napoli','5','80100');

-- Abbonamenti
INSERT INTO Abbonamenti (data, validita, abbonato, pubblicazione) VALUES
('2015-01-01','Annuale','FLNGGR70A01H501Z',1),
('2015-01-01','Annuale','FLNGGR70A01H501Z',2),
('2015-01-01','Annuale','FLNGGR70A01H501Z',3),
('2015-01-01','Annuale','RSSMRA80A01H501Z',1),
('2015-01-01','Mensile','RSSMRA80A01H501Z',3),
('2015-01-01','Annuale','BNCLRA90A01H501Z',1),
('2015-01-01','Annuale','BNCLRA90A01H501Z',2);

-- Argomenti
INSERT INTO Argomenti (descrizione) VALUES
('funzioni'),
('classi'),
('database'),
('async');

-- Tratta (argomenti per pubblicazione)
INSERT INTO Tratta VALUES
(1,1),
(2,1),
(1,3),
(4,3),
(3,2),
(1,4);
-- =========================
-- NUOVE PUBBLICAZIONI
-- =========================
INSERT INTO Pubblicazioni (titolo, periodicita, tipo) VALUES
('C++', 'Mensile', 'Rivista'),
('Data Science', 'Bimestrale', 'Rivista');

-- =========================
-- NUOVI NUMERI PUBBLICATI (2014-2016)
-- =========================
INSERT INTO NumeroPubb (numero, data, pubblicazione) VALUES
(3, '2016-01-10', 1),   -- Java
(2, '2016-02-15', 2),   -- SQL
(3, '2016-03-01', 3),   -- JavaScript
(2, '2016-04-10', 4),   -- Python
(1, '2015-05-20', 5),   -- C++
(1, '2015-07-15', 6);   -- Data Science

-- =========================
-- NUOVI ARTICOLI
-- =========================
INSERT INTO Articoli (titolo, contenuto, numeroPubb) VALUES
('Template C++', 'Contenuto G', 7),
('STL C++', 'Contenuto H', 7),
('Big Data', 'Contenuto I', 8),
('Machine Learning', 'Contenuto L', 8),
('Database NoSQL', 'Contenuto M', 4),  -- SQL n.2
('Lambda JS', 'Contenuto N', 3);       -- JavaScript n.1

-- =========================
-- NUOVI ABBONATI
-- =========================
INSERT INTO Abbonati VALUES
('VRDLGI85A01H501Z', 'Verdi', 'Luigi', '333666777', 'Via Torino', 'Torino', '15', '10100'),
('RSSMRA85A01H501Z', 'Rossi', 'Marco', '333888999', 'Via Firenze', 'Firenze', '25', '50100'),
('BNCLRA85A01H501Z', 'Bianchi', 'Anna', '333111444', 'Via Bologna', 'Bologna', '30', '40100');

-- =========================
-- NUOVI ABBONAMENTI
-- =========================
-- Verdi Luigi: abbonato a JavaScript (annuale) e C++ (mensile)
INSERT INTO Abbonamenti (data, validita, abbonato, pubblicazione) VALUES
('2015-01-01', 'Annuale', 'VRDLGI85A01H501Z', 3),  -- JavaScript
('2015-01-01', 'Mensile', 'VRDLGI85A01H501Z', 5);  -- C++

-- Rossi Marco: abbonato a tutte le riviste (annuale)
INSERT INTO Abbonamenti (data, validita, abbonato, pubblicazione) VALUES
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 1),  -- Java
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 2),  -- SQL
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 3),  -- JavaScript
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 4),  -- Python
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 5),  -- C++
('2015-01-01', 'Annuale', 'RSSMRA85A01H501Z', 6);  -- Data Science

-- Bianchi Anna: solo Data Science (annuale)
INSERT INTO Abbonamenti (data, validita, abbonato, pubblicazione) VALUES
('2015-01-01', 'Annuale', 'BNCLRA85A01H501Z', 6);  -- Data Science

-- =========================
-- NUOVI ARGOMENTI
-- =========================
INSERT INTO Argomenti (descrizione) VALUES
('template'),
('big data');

-- =========================
-- NUOVE ASSOCIAZIONI TRATTA
-- =========================
-- C++ tratta: funzioni, classi, template
INSERT INTO Tratta VALUES
(1, 5),  -- funzioni → C++
(2, 5),  -- classi → C++
(5, 5);  -- template → C++

-- Data Science tratta: big data, database
INSERT INTO Tratta VALUES
(6, 6),  -- big data → Data Science
(3, 6);  -- database → Data Science

-- Python tratta anche: classi
INSERT INTO Tratta VALUES
(2, 4);  -- classi → Python
