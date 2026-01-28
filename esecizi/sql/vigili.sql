DROP DATABASE IF EXISTS vigili;
CREATE DATABASE vigili;
USE vigili;

-- =========================
-- TABELLA INDIRIZZI
-- =========================
CREATE TABLE Indirizzi (
    idIndirizzo INT AUTO_INCREMENT PRIMARY KEY,
    via VARCHAR(50) NOT NULL,
    civico VARCHAR(5) NOT NULL,
    cap CHAR(5) NOT NULL,
    citta VARCHAR(30) NOT NULL
);

-- =========================
-- TABELLA AUTOMOBILISTI
-- =========================
CREATE TABLE Automobilisti (
    C_Fiscale CHAR(16) PRIMARY KEY,
    Cognome VARCHAR(30) NOT NULL,
    Nome VARCHAR(30) NOT NULL,
    idIndirizzo INT NOT NULL,
    FOREIGN KEY (idIndirizzo) REFERENCES Indirizzi(idIndirizzo)
);

-- =========================
-- TABELLA AUTO
-- =========================
CREATE TABLE Auto (
    Targa VARCHAR(10) PRIMARY KEY,
    Marca VARCHAR(25) NOT NULL,
    Modello VARCHAR(20) NOT NULL,
    C_Fiscale CHAR(16) NOT NULL,
    FOREIGN KEY (C_Fiscale) REFERENCES Automobilisti(C_Fiscale)
);

-- =========================
-- TABELLA AGENTI
-- =========================
CREATE TABLE Agenti (
    Matricola INT PRIMARY KEY,
    Cognome VARCHAR(50) NOT NULL,
    Nome VARCHAR(40) NOT NULL
);

-- =========================
-- TABELLA TIPI INFRAZIONE
-- =========================
CREATE TABLE TipiInfrazione (
    idTipo INT AUTO_INCREMENT PRIMARY KEY,
    descrizione VARCHAR(50) NOT NULL UNIQUE
);

-- =========================
-- TABELLA INFRAZIONI
-- =========================
CREATE TABLE Infrazioni (
    Id_Infrazione INT AUTO_INCREMENT PRIMARY KEY,
    Data DATE NOT NULL,
    Matricola INT NOT NULL,
    idTipo INT NOT NULL,
    Importo DECIMAL(8,2) NOT NULL CHECK (Importo > 0),
    Targa VARCHAR(10) NOT NULL,
    FOREIGN KEY (Matricola) REFERENCES Agenti(Matricola),
    FOREIGN KEY (idTipo) REFERENCES TipiInfrazione(idTipo),
    FOREIGN KEY (Targa) REFERENCES Auto(Targa)
);
-- =========================
-- INDIRIZZI
-- =========================
INSERT INTO Indirizzi (via, civico, cap, citta) VALUES
('Via Miss', '1', '00150', 'Roma'),
('Via Crucis', '8', '00123', 'Roma'),
('Via Bodoni', '2', '00100', 'Roma'),
('Via Mega Ditta', '2', '00156', 'Roma'),
('Via Appia', '120', '00179', 'Roma');

-- =========================
-- AUTOMOBILISTI
-- =========================
INSERT INTO Automobilisti VALUES
('FNTGUO31T31D969W','Fantozzi','Ugo',3),
('FLNGNN28C19F839P','Filini','Mario',2),
('SLVNNA49A41H501F','Silvani','Anna',1),
('CLBNGL40A03H501O','Calboni','Giulio',4),
('VRDLGI80A01H501Z','Verdi','Luigi',5);

-- =========================
-- AUTO
-- =========================
INSERT INTO Auto VALUES
('RM0001','Autobianchi','Bianchina','FNTGUO31T31D969W'),
('RM0002','Fiat','Multipla','FLNGNN28C19F839P'),
('RM0003','Fiat','600','FNTGUO31T31D969W'),
('RM0004','Alfa','Giulietta','SLVNNA49A41H501F'),
('RM0005','Lancia','Flavia','SLVNNA49A41H501F'),
('RM0006','Fiat','850','CLBNGL40A03H501O'),
('RM0007','Lancia','Fulvia','CLBNGL40A03H501O'),
('RM0008','Toyota','Yaris','VRDLGI80A01H501Z');

-- =========================
-- AGENTI
-- =========================
INSERT INTO Agenti VALUES
(1,'Serpico','Luigi'),
(2,'Lo Gatto','Andrea'),
(3,'Celletti','Otello'),
(4,'Lo Cascio','Francesco'),
(5,'Merendino','Ciccio'),
(6,'Giraldi','Nico'),
(7,'Rizzo','Antonio'),
(8,'Cotone','Vittorio'),
(9,'Capurro','Antonio');

-- =========================
-- TIPI INFRAZIONE
-- =========================
INSERT INTO TipiInfrazione (descrizione) VALUES
('Divieto di sosta'),
('Eccesso di velocità'),
('Mancata precedenza'),
('Doppia fila'),
('Guida pericolosa');

-- =========================
-- INFRAZIONI
-- =========================
INSERT INTO Infrazioni (Data, Matricola, idTipo, Importo, Targa) VALUES
('2000-12-01',1,1,100,'RM0001'),
('2000-12-01',1,1,100,'RM0002'),
('2000-12-02',2,2,200,'RM0005'),
('2001-01-02',3,1,120,'RM0002'),
('2001-03-12',7,4,120,'RM0001'),
('2001-05-12',8,4,120,'RM0006'),
('2001-09-12',9,5,300,'RM0005'),
('2002-01-10',2,2,180,'RM0008'),
('2002-02-15',4,3,150,'RM0007'),
('2002-03-20',6,1,90,'RM0003'),
('2002-04-18',5,5,350,'RM0006'),
('2002-05-22',1,2,220,'RM0004');

-- =========================
-- AUTOMOBILISTI AGGIUNTIVI (per auto non multate)
-- =========================
INSERT INTO Automobilisti (C_Fiscale, Cognome, Nome, idIndirizzo) VALUES
('RSSMRA85M01H501L', 'Rossi', 'Mario', 1),          -- Via Miss, 1
('BLCLRA90S45H501R', 'Bianchi', 'Laura', 2),        -- Via Crucis, 8
('MRNGVN75C23H501T', 'Moreno', 'Giovanni', 5);      -- Via Appia, 120

-- =========================
-- AUTO MAI MULTATE (non presenti in Infrazioni)
-- =========================
INSERT INTO Auto (Targa, Marca, Modello, C_Fiscale) VALUES
('RM0009', 'Volkswagen', 'Polo', 'RSSMRA85M01H501L'),     -- Rossi Mario
('RM0010', 'Renault', 'Clio', 'BLCLRA90S45H501R'),        -- Bianchi Laura
('RM0011', 'Ford', 'Focus', 'MRNGVN75C23H501T'),          -- Moreno Giovanni
('RM0012', 'Fiat', 'Panda', 'FNTGUO31T31D969W');          -- Fantozzi Ugo (ha già auto multate, ma questa no)
