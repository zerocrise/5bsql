-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Creato il: Gen 24, 2026 alle 14:48
-- Versione del server: 10.4.17-MariaDB
-- Versione PHP: 7.4.15
DROP DATABASE IF EXISTS olimpiadi;
CREATE DATABASE olimpiadi;
USE olimpiadi;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Olimpiadi`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `Atleti`
--

CREATE TABLE `Atleti` (
  `idAtleta` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `cognome` varchar(50) NOT NULL,
  `id_nazione` int(11) NOT NULL,
  `sesso` enum('M','F') NOT NULL,
  `data_nascita` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Atleti`
--

INSERT INTO `Atleti` (`idAtleta`, `nome`, `cognome`, `id_nazione`, `sesso`, `data_nascita`) VALUES
(1, 'John', 'Smith', 1, 'M', '1990-03-12'),
(2, 'Michael', 'Brown', 1, 'M', '1988-07-22'),
(3, 'Emily', 'Clark', 1, 'F', '1994-11-03'),
(4, 'David', 'Wilson', 2, 'M', '1985-06-01'),
(5, 'Laura', 'Taylor', 2, 'F', '1992-09-15'),
(6, 'Marco', 'Rossi', 3, 'M', '1987-01-20'),
(7, 'Giulia', 'Bianchi', 3, 'F', '1993-05-30'),
(8, 'Francesco', 'Verdi', 3, 'M', '1982-02-18'),
(9, 'Pierre', 'Dupont', 4, 'M', '1986-10-10'),
(10, 'Anna', 'Kowalski', 5, 'F', '1991-08-08'),
(11, 'Alessia', 'Romano', 3, 'F', '1989-04-12'),
(12, 'Luca', 'Ferrari', 3, 'M', '1985-11-25');

-- --------------------------------------------------------

--
-- Struttura della tabella `Edizioni`
--

CREATE TABLE `Edizioni` (
  `id_edizione` int(11) NOT NULL,
  `anno` int(11) NOT NULL CHECK (`anno` between 1896 and 2100),
  `sede` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Edizioni`
--

INSERT INTO `Edizioni` (`id_edizione`, `anno`, `sede`) VALUES
(1, 2004, 'Atene'),
(2, 2008, 'Pechino'),
(3, 2012, 'Londra'),
(4, 2016, 'Rio'),
(5, 2020, 'Tokyo'),
(6, 2024, 'Parigi');

-- --------------------------------------------------------

--
-- Struttura della tabella `Gare`
--

CREATE TABLE `Gare` (
  `id_gara` int(11) NOT NULL,
  `id_specialita` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Gare`
--

INSERT INTO `Gare` (`id_gara`, `id_specialita`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

-- --------------------------------------------------------

--
-- Struttura della tabella `GareEdizione`
--

CREATE TABLE `GareEdizione` (
  `id_gara_edizione` int(11) NOT NULL,
  `id_gara` int(11) NOT NULL,
  `id_edizione` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `GareEdizione`
--

INSERT INTO `GareEdizione` (`id_gara_edizione`, `id_gara`, `id_edizione`) VALUES
(1, 1, 1),
(6, 1, 3),
(2, 2, 1),
(4, 2, 2),
(7, 2, 3),
(8, 3, 3),
(3, 4, 1),
(5, 4, 2),
(9, 4, 4),
(10, 4, 5),
(11, 4, 6);

-- --------------------------------------------------------

--
-- Struttura della tabella `Nazioni`
--

CREATE TABLE `Nazioni` (
  `id_nazione` int(11) NOT NULL,
  `codice` char(3) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Nazioni`
--

INSERT INTO `Nazioni` (`id_nazione`, `codice`, `nome`) VALUES
(1, 'USA', 'Stati Uniti'),
(2, 'UK', 'Regno Unito'),
(3, 'ITA', 'Italia'),
(4, 'FRA', 'Francia'),
(5, 'POL', 'Polonia');

-- --------------------------------------------------------

--
-- Struttura della tabella `Partecipazioni`
--

CREATE TABLE `Partecipazioni` (
  `idAtleta` int(11) NOT NULL,
  `id_gara_edizione` int(11) NOT NULL,
  `posizione` int(11) NOT NULL CHECK (`posizione` between 1 and 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Partecipazioni`
--

INSERT INTO `Partecipazioni` (`idAtleta`, `id_gara_edizione`, `posizione`) VALUES
(1, 2, 1),
(1, 4, 1),
(1, 6, 1),
(1, 8, 1),
(1, 10, 1),
(2, 4, 2),
(2, 7, 1),
(2, 8, 1),
(3, 8, 1),
(4, 5, 1),
(4, 7, 2),
(4, 9, 1),
(4, 11, 1),
(5, 5, 3),
(5, 7, 3),
(6, 1, 2),
(7, 1, 3),
(8, 3, 1),
(9, 3, 2),
(9, 9, 1),
(10, 7, 1),
(11, 1, 5),
(12, 2, 4);

-- --------------------------------------------------------

--
-- Struttura della tabella `Specialita`
--

CREATE TABLE `Specialita` (
  `id_specialita` int(11) NOT NULL,
  `descrizione` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `Specialita`
--

INSERT INTO `Specialita` (`id_specialita`, `descrizione`) VALUES
(1, '100m piani'),
(2, '200m piani'),
(3, 'Nuoto 100m stile libero'),
(4, 'Scherma individuale');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `Atleti`
--
ALTER TABLE `Atleti`
  ADD PRIMARY KEY (`idAtleta`),
  ADD UNIQUE KEY `unq_atleta` (`nome`,`cognome`,`data_nascita`),
  ADD KEY `fk_atleti_nazione` (`id_nazione`);

--
-- Indici per le tabelle `Edizioni`
--
ALTER TABLE `Edizioni`
  ADD PRIMARY KEY (`id_edizione`),
  ADD UNIQUE KEY `anno` (`anno`);

--
-- Indici per le tabelle `Gare`
--
ALTER TABLE `Gare`
  ADD PRIMARY KEY (`id_gara`),
  ADD UNIQUE KEY `unq_gara` (`id_specialita`);

--
-- Indici per le tabelle `GareEdizione`
--
ALTER TABLE `GareEdizione`
  ADD PRIMARY KEY (`id_gara_edizione`),
  ADD UNIQUE KEY `unq_gara_edizione` (`id_gara`,`id_edizione`),
  ADD KEY `fk_ge_edizione` (`id_edizione`);

--
-- Indici per le tabelle `Nazioni`
--
ALTER TABLE `Nazioni`
  ADD PRIMARY KEY (`id_nazione`),
  ADD UNIQUE KEY `codice` (`codice`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indici per le tabelle `Partecipazioni`
--
ALTER TABLE `Partecipazioni`
  ADD PRIMARY KEY (`idAtleta`,`id_gara_edizione`),
  ADD KEY `fk_part_gara_ed` (`id_gara_edizione`);

--
-- Indici per le tabelle `Specialita`
--
ALTER TABLE `Specialita`
  ADD PRIMARY KEY (`id_specialita`),
  ADD UNIQUE KEY `descrizione` (`descrizione`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `Atleti`
--
ALTER TABLE `Atleti`
  MODIFY `idAtleta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT per la tabella `Edizioni`
--
ALTER TABLE `Edizioni`
  MODIFY `id_edizione` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT per la tabella `Gare`
--
ALTER TABLE `Gare`
  MODIFY `id_gara` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT per la tabella `GareEdizione`
--
ALTER TABLE `GareEdizione`
  MODIFY `id_gara_edizione` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT per la tabella `Nazioni`
--
ALTER TABLE `Nazioni`
  MODIFY `id_nazione` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `Specialita`
--
ALTER TABLE `Specialita`
  MODIFY `id_specialita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `Atleti`
--
ALTER TABLE `Atleti`
  ADD CONSTRAINT `fk_atleti_nazione` FOREIGN KEY (`id_nazione`) REFERENCES `Nazioni` (`id_nazione`);

--
-- Limiti per la tabella `Gare`
--
ALTER TABLE `Gare`
  ADD CONSTRAINT `fk_gare_specialita` FOREIGN KEY (`id_specialita`) REFERENCES `Specialita` (`id_specialita`);

--
-- Limiti per la tabella `GareEdizione`
--
ALTER TABLE `GareEdizione`
  ADD CONSTRAINT `fk_ge_edizione` FOREIGN KEY (`id_edizione`) REFERENCES `Edizioni` (`id_edizione`),
  ADD CONSTRAINT `fk_ge_gara` FOREIGN KEY (`id_gara`) REFERENCES `Gare` (`id_gara`);

--
-- Limiti per la tabella `Partecipazioni`
--
ALTER TABLE `Partecipazioni`
  ADD CONSTRAINT `fk_part_atleta` FOREIGN KEY (`idAtleta`) REFERENCES `Atleti` (`idAtleta`),
  ADD CONSTRAINT `fk_part_gara_ed` FOREIGN KEY (`id_gara_edizione`) REFERENCES `GareEdizione` (`id_gara_edizione`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
