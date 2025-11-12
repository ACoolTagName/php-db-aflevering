-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Vært: localhost:3306
-- Genereringstid: 12. 11 2025 kl. 08:21:39
-- Serverversion: 5.7.24
-- PHP-version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `aflevering_php_db`
--

-- --------------------------------------------------------

--
-- Struktur-dump for tabellen `primarchs`
--

CREATE TABLE `primarchs` (
  `id` int(11) NOT NULL,
  `number` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `title` varchar(50) NOT NULL,
  `height_in_cm` int(11) NOT NULL,
  `legion` varchar(50) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Data dump for tabellen `primarchs`
--

INSERT INTO `primarchs` (`id`, `number`, `name`, `title`, `height_in_cm`, `legion`, `description`) VALUES
(1, 1, 'Lion ElJonson', 'The First', 305, 'The Dark Angels', 'The fist son'),
(2, 2, 'refdacted', 'refdacted', 0, 'refdacted', 'refdacted'),
(3, 3, 'Fulgrim', 'The Phoenician', 305, 'The Emperor\'s Children', 'The embodiment of perfection'),
(4, 4, 'Perturabo', 'The Lord of Iron', 305, 'The Iron Warrios', 'A rightfull manchild'),
(5, 5, 'Jaghatai Khan', 'The Great Khan', 305, 'The White Scars', 'Gonna go fast'),
(6, 6, 'Leman Russ', 'The Wolf King', 305, 'The Space Wolves', 'Wolf, wolf, wolf, wolf, wolf, wolf, wolf, wolf'),
(7, 7, 'Rogal Dorn', 'The Vigilant', 305, 'The Imperial Fists', 'A brick in mind and body'),
(8, 8, 'Konrad Curze', 'The Night Haunter', 305, 'The Night Lords', 'Cencoring at all cost'),
(9, 9, 'Sanguinius', 'The Angel', 305, 'The Blood Angels', 'Vampire angel'),
(10, 10, 'Ferrus Manus', 'The Angel', 305, 'Iron Hands', 'He has iron hands, headless and a master of the forge'),
(11, 11, 'redacted', 'redacted', 0, 'redacted', 'redacted'),
(12, 12, 'Angron', 'The Red Angel', 305, 'The World Eaters', 'So angry and justifid'),
(13, 13, 'Roboute Guilliman', 'The Avenging Son', 305, 'The Ultramarins', 'Exel spreadsheets'),
(14, 14, 'Mortarian', 'The Pale King', 305, 'The Death Gurad', 'Moody and justified'),
(15, 15, 'Magnus The Red', 'The Crimsom Mking', 305, 'The Thousand Sons', 'An abselut nerd'),
(16, 16, 'Horus', 'The warmaster', 305, 'The Luna Wolves', 'The favoured son of the Emporer of Mankind'),
(17, 17, 'Logar', 'The Urizen', 305, 'The Word Beares', 'An annoying shit'),
(18, 18, 'Vulkan', 'The Dragon', 349, 'The Salamanders', 'A huge kind guy that cant be killed'),
(19, 19, 'Corvus Corax', 'The Raven Lord', 305, 'The Raven Gurad', 'Stealth with big knives'),
(20, 20, 'Alpharius and Omegon', 'The Hydra', 300, 'Tha Alpha Legion', 'I am a liar and that is a lia');

-- --------------------------------------------------------

--
-- Struktur-dump for tabellen `soroitas`
--

CREATE TABLE `soroitas` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `order` varchar(50) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Data dump for tabellen `soroitas`
--

INSERT INTO `soroitas` (`id`, `name`, `order`, `description`) VALUES
(1, 'Saint Mina', 'The Bloody Rose', 'The Order of the Bloody Rose is one of the major Orders Militant of the Adepta Sororitas, or the Sisters of Battle, founded in honour of Saint Mina by the Ecclesiarch Deacis VI in the middle of the 38th Millennium. They are based on the Cardinal World of Ophelia VII within the Convent Sanctorum. '),
(2, 'Saint Katherine', 'Our Martyred Lady', 'The Order of Our Martyred Lady is one of the major Orders Militant of the Adepta Sororitas, or the Sisters of Battle, founded in honour of Saint Katherine by the Ecclesiarch Alexis XXII (the long-lived successor of the great reformer, Sebastian Thor) in the 36th Millennium when the location of the Adepta Sororitas\' primary convent was split between Terra and Ophelia VII, creating, among others, the Order of Our Martyred Lady. '),
(3, 'Saint Lucia', 'The Valorous Heart', 'The Order of the Valorous Heart is one of the major Orders Militant of the Adepta Sororitas. The Order of the Valorous Heart was founded in honour of Saint Lucia by the Ecclesiarch Alexis XXII, the long-lived successor of the great reformer, Sebastian Thor, in the 36th Millennium. '),
(4, 'Saint Arabella', 'The Sacred Rose', 'The Order of the Sacred Rose is one of the major Orders Militant of the Adepta Sororitas, or the Sisters of Battle, founded in honour of Saint Arabella by the Ecclesiarch Deacis VI in the middle of the 38th Millennium at the same time as the Order of the Bloody Rose was founded. The order is based on Terra in the Convent Prioris. '),
(5, 'Alicia Dominica', 'The Ebon Chalice', 'The Order of the Ebon Chalice is one of the major Orders Militant of the Adepta Sororitas, or the Sisters of Battle. The order was founded in honour of Saint Alicia Dominica by the Ecclesiarch Alexis XXII in the 36th Millennium when the Convent Sanctorum was split between the convents on Ophelia VII and Terra, founding the Orders of the Ebon Chalice, the Valorous Heart, the Fiery Heart and the Argent Shroud. '),
(6, 'Saint Silvana', 'The Argent Shroud', 'The Order of the Argent Shroud is one of the major Orders Militant of the Adepta Sororitas, or the Sisters of Battle, founded in honour of Saint Silvana by the Ecclesiarch Alexis XXII (the long-lived successor of the great reformer, Sebastian Thor) in the 36th Millennium. ');

--
-- Begrænsninger for dumpede tabeller
--

--
-- Indeks for tabel `primarchs`
--
ALTER TABLE `primarchs`
  ADD PRIMARY KEY (`id`);

--
-- Indeks for tabel `soroitas`
--
ALTER TABLE `soroitas`
  ADD PRIMARY KEY (`id`);

--
-- Brug ikke AUTO_INCREMENT for slettede tabeller
--

--
-- Tilføj AUTO_INCREMENT i tabel `primarchs`
--
ALTER TABLE `primarchs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Tilføj AUTO_INCREMENT i tabel `soroitas`
--
ALTER TABLE `soroitas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
