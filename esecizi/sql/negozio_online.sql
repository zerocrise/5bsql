-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Creato il: Gen 24, 2026 alle 16:51
-- Versione del server: 10.4.17-MariaDB
-- Versione PHP: 7.4.15

DROP DATABASE IF EXISTS negozio_online;
CREATE DATABASE negozio_online;
USE negozio_online;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `negozio_online`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `prodotti`
--

CREATE TABLE `prodotti` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `prezzo` decimal(10,2) DEFAULT NULL,
  `quantita_stock` int(11) DEFAULT NULL,
  `citta_magazzino` varchar(50) DEFAULT NULL,
  `data_inserimento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dump dei dati per la tabella `prodotti`
--

INSERT INTO `prodotti` (`id`, `nome`, `categoria`, `prezzo`, `quantita_stock`, `citta_magazzino`, `data_inserimento`) VALUES
(1, 'iPhone 13', 'Smartphone', '799.00', 10, 'Milano', '2023-01-10'),
(2, 'Samsung Galaxy S22', 'Smartphone', '750.50', 5, 'Roma', '2023-01-15'),
(3, 'MacBook Air M1', 'Laptop', '999.00', 2, 'Milano', '2023-02-01'),
(4, 'Mouse Logitech', 'Accessori', '29.99', 50, 'Torino', '2023-02-10'),
(5, 'Tastiera Meccanica', 'Accessori', '85.00', 15, 'Roma', '2023-03-05'),
(6, 'Monitor Dell 24\"', 'Monitor', '150.00', 8, 'Milano', '2023-03-12'),
(7, 'Cavo HDMI', 'Accessori', '9.99', 100, 'Napoli', '2023-03-20'),
(8, 'iPad Pro', 'Tablet', '1200.00', 3, 'Roma', '2023-04-01'),
(9, 'Auricolari Sony', 'Audio', '45.00', 20, 'Torino', '2023-04-05'),
(10, 'Stampante HP', 'Ufficio', '89.99', 0, 'Napoli', '2023-04-10'),
(11, 'Webcam 1080p', 'Accessori', '35.50', 12, 'Milano', '2023-05-01'),
(12, 'Lenovo ThinkPad', 'Laptop', '1100.00', 4, 'Roma', '2023-05-15'),
(13, 'Cassa Bluetooth', 'Audio', '25.00', 30, 'Napoli', '2023-06-01'),
(14, 'Hard Disk Esterno', 'Archiviazione', '60.00', 10, 'Torino', '2023-06-10'),
(15, 'Chiavetta USB 64GB', 'Archiviazione', '12.00', 200, 'Milano', '2023-06-20');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `prodotti`
--
ALTER TABLE `prodotti`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `prodotti`
--
ALTER TABLE `prodotti`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
