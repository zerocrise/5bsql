-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Creato il: Gen 24, 2026 alle 16:43
-- Versione del server: 10.4.17-MariaDB
-- Versione PHP: 7.4.15
DROP DATABASE IF EXISTS scuola_base;
CREATE DATABASE scuola_base;
USE scuola_base;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `scuola_base`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `Classi`
--

CREATE TABLE `Classi` (
  `id_classe` int(11) NOT NULL,
  `nome` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `Classi`
--

INSERT INTO `Classi` (`id_classe`, `nome`) VALUES
(1, '1A'),
(2, '1B'),
(3, '2A'),
(4, '2B');

-- --------------------------------------------------------

--
-- Struttura della tabella `Materie`
--

CREATE TABLE `Materie` (
  `id_materia` int(11) NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `Materie`
--

INSERT INTO `Materie` (`id_materia`, `nome`) VALUES
(4, 'Inglese'),
(1, 'Italiano'),
(2, 'Matematica'),
(5, 'Scienze'),
(3, 'Storia');

-- --------------------------------------------------------

--
-- Struttura della tabella `Studenti`
--

CREATE TABLE `Studenti` (
  `id_studente` int(11) NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cognome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_nascita` date NOT NULL,
  `id_classe` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `Studenti`
--

INSERT INTO `Studenti` (`id_studente`, `nome`, `cognome`, `data_nascita`, `id_classe`) VALUES
(1, 'Mario', 'Rossi', '2008-05-12', 1),
(2, 'Luca', 'Bianchi', '2008-08-23', 1),
(3, 'Giulia', 'Verdi', '2008-03-10', 1),
(4, 'Sofia', 'Romano', '2008-11-05', 2),
(5, 'Alessio', 'Ferrari', '2007-06-18', 3),
(6, 'Martina', 'Esposito', '2007-09-30', 3),
(7, 'Lorenzo', 'Ricci', '2007-12-14', 4),
(8, 'Chiara', 'Marino', '2008-01-22', 2);

-- --------------------------------------------------------

--
-- Struttura della tabella `Voti`
--

CREATE TABLE `Voti` (
  `id_voto` int(11) NOT NULL,
  `id_studente` int(11) NOT NULL,
  `id_materia` int(11) NOT NULL,
  `voto` decimal(3,1) NOT NULL CHECK (`voto` between 1 and 10),
  `data_voto` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `Voti`
--

INSERT INTO `Voti` (`id_voto`, `id_studente`, `id_materia`, `voto`, `data_voto`) VALUES
(1, 1, 1, '7.5', '2024-03-10'),
(2, 1, 2, '6.0', '2024-03-11'),
(3, 2, 1, '8.0', '2024-03-10'),
(4, 2, 2, '7.0', '2024-03-11'),
(5, 3, 1, '9.0', '2024-03-10'),
(6, 3, 2, '8.5', '2024-03-11'),
(7, 4, 1, '6.5', '2024-03-10'),
(8, 4, 3, '7.0', '2024-03-12'),
(9, 8, 1, '8.0', '2024-03-10'),
(10, 8, 4, '7.5', '2024-03-13'),
(11, 5, 2, '9.0', '2024-03-11'),
(12, 5, 5, '8.0', '2024-03-14'),
(13, 6, 2, '7.5', '2024-03-11'),
(14, 6, 5, '8.5', '2024-03-14'),
(15, 7, 3, '6.0', '2024-03-12'),
(16, 7, 4, '7.0', '2024-03-13');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `Classi`
--
ALTER TABLE `Classi`
  ADD PRIMARY KEY (`id_classe`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indici per le tabelle `Materie`
--
ALTER TABLE `Materie`
  ADD PRIMARY KEY (`id_materia`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indici per le tabelle `Studenti`
--
ALTER TABLE `Studenti`
  ADD PRIMARY KEY (`id_studente`),
  ADD KEY `id_classe` (`id_classe`);

--
-- Indici per le tabelle `Voti`
--
ALTER TABLE `Voti`
  ADD PRIMARY KEY (`id_voto`),
  ADD KEY `id_studente` (`id_studente`),
  ADD KEY `id_materia` (`id_materia`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `Classi`
--
ALTER TABLE `Classi`
  MODIFY `id_classe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT per la tabella `Materie`
--
ALTER TABLE `Materie`
  MODIFY `id_materia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `Studenti`
--
ALTER TABLE `Studenti`
  MODIFY `id_studente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT per la tabella `Voti`
--
ALTER TABLE `Voti`
  MODIFY `id_voto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `Studenti`
--
ALTER TABLE `Studenti`
  ADD CONSTRAINT `studenti_ibfk_1` FOREIGN KEY (`id_classe`) REFERENCES `Classi` (`id_classe`);

--
-- Limiti per la tabella `Voti`
--
ALTER TABLE `Voti`
  ADD CONSTRAINT `voti_ibfk_1` FOREIGN KEY (`id_studente`) REFERENCES `Studenti` (`id_studente`) ON DELETE CASCADE,
  ADD CONSTRAINT `voti_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `Materie` (`id_materia`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
