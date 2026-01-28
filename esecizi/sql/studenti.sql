-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Creato il: Gen 24, 2026 alle 14:57
-- Versione del server: 10.4.17-MariaDB
-- Versione PHP: 7.4.15
DROP DATABASE IF EXISTS studenti;
CREATE DATABASE studenti;
USE studenti;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studenti`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `Classi`
--

CREATE TABLE `Classi` (
  `codice` varchar(10) NOT NULL,
  `nome_classe` varchar(50) NOT NULL,
  `indirizzo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Classi`
--

INSERT INTO `Classi` (`codice`, `nome_classe`, `indirizzo`) VALUES
('1A', 'Prima A', 'Biennio'),
('1B', 'Prima B', 'Biennio'),
('2A', 'Seconda A', 'Biennio'),
('3AINFO', 'Terza A Informatica', 'Informatica'),
('4AINFO', 'Quarta A Informatica', 'Informatica'),
('5AINFO', 'Quinta A Informatica', 'Informatica');

-- --------------------------------------------------------

--
-- Struttura della tabella `GitePagamenti`
--

CREATE TABLE `GitePagamenti` (
  `id_pagamento` int(11) NOT NULL,
  `descrizione_gita` varchar(100) NOT NULL,
  `quota_versata` decimal(10,2) NOT NULL CHECK (`quota_versata` > 0),
  `matricola_studente` varchar(10) NOT NULL,
  `data_pagamento` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `GitePagamenti`
--

INSERT INTO `GitePagamenti` (`id_pagamento`, `descrizione_gita`, `quota_versata`, `matricola_studente`, `data_pagamento`) VALUES
(1, 'Visita al Museo', '120.00', 'S00001', '2023-01-19 10:39:39'),
(2, 'Visita al Museo', '130.00', 'S00002', '2023-01-19 10:40:00'),
(3, 'Visita al Museo', '100.00', 'S00003', '2023-01-19 10:40:32'),
(4, 'Teatro', '90.00', 'S00004', '2023-02-10 10:40:55'),
(5, 'Teatro', '130.00', 'S00005', '2023-02-10 10:41:19'),
(6, 'Teatro', '130.00', 'S00006', '2023-02-11 10:41:36'),
(7, 'Settimana Verde', '230.00', 'S00007', '2023-03-15 10:42:01'),
(8, 'Visita al Museo', '30.00', 'S00001', '2023-01-20 11:00:00'),
(9, 'Teatro', '30.00', 'S00002', '2023-02-12 09:00:00'),
(10, 'Visita al Museo', '30.00', 'S00003', '2023-01-21 12:00:00'),
(11, 'Settimana Verde', '150.00', 'S00013', '2023-03-16 14:00:00'),
(12, 'Gita a Roma', '100.00', 'S00018', '2023-04-01 10:00:00'),
(13, 'Gita a Roma', '100.00', 'S00015', '2023-04-01 10:05:00');

-- --------------------------------------------------------

--
-- Struttura della tabella `Materie`
--

CREATE TABLE `Materie` (
  `codice` varchar(10) NOT NULL,
  `nome_materia` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Materie`
--

INSERT INTO `Materie` (`codice`, `nome_materia`) VALUES
('EDFIS', 'Educazione Fisica'),
('INF', 'Informatica Applicata'),
('ING', 'Inglese'),
('ITA', 'Italiano'),
('MAT', 'Matematica'),
('SISR', 'Sistemi e Reti'),
('STO', 'Storia'),
('TPSI', 'Tecnologie e Progettazione Sistemi Informatici');

-- --------------------------------------------------------

--
-- Struttura della tabella `Studenti`
--

CREATE TABLE `Studenti` (
  `matricola` varchar(10) NOT NULL,
  `cognome` varchar(50) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `data_nascita` date NOT NULL,
  `sesso` enum('M','F') NOT NULL,
  `residenza` varchar(50) NOT NULL,
  `codice_classe` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Studenti`
--

INSERT INTO `Studenti` (`matricola`, `cognome`, `nome`, `data_nascita`, `sesso`, `residenza`, `codice_classe`) VALUES
('S00001', 'Fantozzi', 'Ugo', '1997-12-01', 'M', 'Roma', '1A'),
('S00002', 'Filini', 'Mario', '1997-02-02', 'M', 'Roma', '1A'),
('S00003', 'Silvani', 'Anna', '1997-10-02', 'F', 'Roma', '1A'),
('S00004', 'Calboni', 'Angelo', '1997-11-10', 'M', 'Roma', '1A'),
('S00005', 'Rossi', 'Angelo', '1996-11-10', 'M', 'Napoli', '2A'),
('S00006', 'Bianchi', 'Angela', '1996-10-10', 'F', 'Milano', '2A'),
('S00007', 'Verdi', 'Alessandra', '1995-07-15', 'F', 'Milano', '3AINFO'),
('S00008', 'Fantozzi', 'Pina', '1998-10-10', 'F', 'Milano', '3AINFO'),
('S00009', 'Perozzi', 'Giorgio', '1994-02-02', 'M', 'Firenze', NULL),
('S00010', 'Melandri', 'Rambaldo', '1994-10-02', 'M', 'Firenze', NULL),
('S00011', 'Necchi', 'Guido', '1997-01-15', 'M', 'Firenze', '1A'),
('S00012', 'Sassaroli', 'Alfeo', '1994-11-01', 'M', 'Torino', NULL),
('S00013', 'Mascietti', 'Alice', '1995-10-10', 'F', 'Firenze', '3AINFO'),
('S00014', 'Esposito', 'Carmen', '1996-11-11', 'F', 'Napoli', '3AINFO'),
('S00015', 'Fantozzi', 'Maria Angela', '2000-10-10', 'F', 'Roma', '2A'),
('S00016', 'Mascetti', 'Raffaello', '1994-12-01', 'M', 'Firenze', NULL),
('S00017', 'Rossi', 'Laura', '1997-09-05', 'F', 'Roma', '1B'),
('S00018', 'Galli', 'Marco', '1996-05-20', 'M', 'Milano', '2A'),
('S00019', 'Ferrari', 'Giulia', '1995-03-12', 'F', 'Torino', '3AINFO');

-- --------------------------------------------------------

--
-- Struttura della tabella `Voti`
--

CREATE TABLE `Voti` (
  `id_voto` int(11) NOT NULL,
  `matricola_studente` varchar(10) NOT NULL,
  `codice_materia` varchar(10) NOT NULL,
  `data_voto` datetime NOT NULL,
  `valore_voto` tinyint(4) NOT NULL CHECK (`valore_voto` between 1 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Voti`
--

INSERT INTO `Voti` (`id_voto`, `matricola_studente`, `codice_materia`, `data_voto`, `valore_voto`) VALUES
(1, 'S00001', 'ITA', '2023-01-14 15:21:36', 5),
(2, 'S00001', 'STO', '2023-01-15 10:00:00', 6),
(3, 'S00001', 'MAT', '2023-01-16 11:00:00', 4),
(4, 'S00001', 'ING', '2023-01-17 09:30:00', 7),
(5, 'S00002', 'ITA', '2023-01-14 15:22:36', 6),
(6, 'S00002', 'STO', '2023-01-15 10:05:00', 7),
(7, 'S00002', 'MAT', '2023-01-16 11:05:00', 5),
(8, 'S00003', 'ITA', '2023-01-14 15:22:46', 8),
(9, 'S00003', 'STO', '2023-01-15 10:10:00', 7),
(10, 'S00003', 'MAT', '2023-01-16 11:10:00', 8),
(11, 'S00003', 'ING', '2023-01-17 09:35:00', 9),
(12, 'S00004', 'ITA', '2023-01-14 15:22:59', 5),
(13, 'S00004', 'MAT', '2023-01-16 11:15:00', 6),
(14, 'S00011', 'ITA', '2023-02-01 10:00:00', 7),
(15, 'S00011', 'MAT', '2023-02-02 11:00:00', 6),
(16, 'S00017', 'ITA', '2023-01-20 09:00:00', 7),
(17, 'S00017', 'STO', '2023-01-21 10:00:00', 8),
(18, 'S00017', 'MAT', '2023-01-22 11:00:00', 6),
(19, 'S00005', 'ITA', '2023-02-10 10:00:00', 6),
(20, 'S00005', 'MAT', '2023-02-11 11:00:00', 7),
(21, 'S00005', 'INF', '2023-02-12 09:00:00', 8),
(22, 'S00005', 'EDFIS', '2023-02-13 14:00:00', 9),
(23, 'S00006', 'ITA', '2023-02-10 10:05:00', 7),
(24, 'S00006', 'MAT', '2023-02-11 11:05:00', 6),
(25, 'S00006', 'INF', '2023-02-12 09:05:00', 7),
(26, 'S00015', 'ITA', '2023-02-10 10:10:00', 5),
(27, 'S00015', 'MAT', '2023-02-11 11:10:00', 4),
(28, 'S00015', 'INF', '2023-02-12 09:10:00', 6),
(29, 'S00018', 'ITA', '2023-02-10 10:15:00', 8),
(30, 'S00018', 'MAT', '2023-02-11 11:15:00', 9),
(31, 'S00018', 'INF', '2023-02-12 09:15:00', 7),
(32, 'S00007', 'ITA', '2023-03-01 09:00:00', 7),
(33, 'S00007', 'MAT', '2023-03-02 10:00:00', 6),
(34, 'S00007', 'SISR', '2023-03-03 11:00:00', 8),
(35, 'S00007', 'TPSI', '2023-03-04 12:00:00', 7),
(36, 'S00008', 'ITA', '2023-03-01 09:05:00', 6),
(37, 'S00008', 'MAT', '2023-03-02 10:05:00', 7),
(38, 'S00008', 'SISR', '2023-03-03 11:05:00', 7),
(39, 'S00008', 'TPSI', '2023-03-04 12:05:00', 8),
(40, 'S00013', 'ITA', '2023-03-01 09:10:00', 8),
(41, 'S00013', 'MAT', '2023-03-02 10:10:00', 9),
(42, 'S00013', 'SISR', '2023-03-03 11:10:00', 9),
(43, 'S00014', 'SISR', '2023-03-03 11:15:00', 6),
(44, 'S00014', 'TPSI', '2023-03-04 12:15:00', 7),
(45, 'S00019', 'ITA', '2023-03-01 09:20:00', 9),
(46, 'S00019', 'MAT', '2023-03-02 10:20:00', 8),
(47, 'S00019', 'SISR', '2023-03-03 11:20:00', 10),
(48, 'S00019', 'TPSI', '2023-03-04 12:20:00', 9),
(49, 'S00004', 'ITA', '2023-01-20 10:00:00', 3),
(50, 'S00018', 'MAT', '2023-02-15 11:00:00', 10),
(51, 'S00005', 'EDFIS', '2023-02-20 14:00:00', 8);

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `Classi`
--
ALTER TABLE `Classi`
  ADD PRIMARY KEY (`codice`);

--
-- Indici per le tabelle `GitePagamenti`
--
ALTER TABLE `GitePagamenti`
  ADD PRIMARY KEY (`id_pagamento`),
  ADD KEY `matricola_studente` (`matricola_studente`);

--
-- Indici per le tabelle `Materie`
--
ALTER TABLE `Materie`
  ADD PRIMARY KEY (`codice`),
  ADD UNIQUE KEY `nome_materia` (`nome_materia`);

--
-- Indici per le tabelle `Studenti`
--
ALTER TABLE `Studenti`
  ADD PRIMARY KEY (`matricola`),
  ADD KEY `codice_classe` (`codice_classe`);

--
-- Indici per le tabelle `Voti`
--
ALTER TABLE `Voti`
  ADD PRIMARY KEY (`id_voto`),
  ADD UNIQUE KEY `unique_voto` (`matricola_studente`,`codice_materia`,`data_voto`),
  ADD KEY `codice_materia` (`codice_materia`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `GitePagamenti`
--
ALTER TABLE `GitePagamenti`
  MODIFY `id_pagamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT per la tabella `Voti`
--
ALTER TABLE `Voti`
  MODIFY `id_voto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `GitePagamenti`
--
ALTER TABLE `GitePagamenti`
  ADD CONSTRAINT `gitepagamenti_ibfk_1` FOREIGN KEY (`matricola_studente`) REFERENCES `Studenti` (`matricola`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `Studenti`
--
ALTER TABLE `Studenti`
  ADD CONSTRAINT `studenti_ibfk_1` FOREIGN KEY (`codice_classe`) REFERENCES `Classi` (`codice`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limiti per la tabella `Voti`
--
ALTER TABLE `Voti`
  ADD CONSTRAINT `voti_ibfk_1` FOREIGN KEY (`matricola_studente`) REFERENCES `Studenti` (`matricola`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `voti_ibfk_2` FOREIGN KEY (`codice_materia`) REFERENCES `Materie` (`codice`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
