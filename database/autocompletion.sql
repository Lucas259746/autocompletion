-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 13, 2026 at 12:48 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `autocompletion`
--

-- --------------------------------------------------------

--
-- Table structure for table `pokemon`
--

CREATE TABLE `pokemon` (
  `id` int NOT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `type1` varchar(50) DEFAULT NULL,
  `type2` varchar(50) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pokemon`
--

INSERT INTO `pokemon` (`id`, `nom`, `type1`, `type2`, `description`) VALUES
(1, 'Bulbizarre', 'Plante', 'Poison', 'Pokémon graine'),
(2, 'Herbizarre', 'Plante', 'Poison', 'Évolution de Bulbizarre'),
(3, 'Florizarre', 'Plante', 'Poison', 'Évolution finale'),
(4, 'Salamèche', 'Feu', NULL, 'Pokémon lézard'),
(5, 'Reptincel', 'Feu', NULL, 'Évolution de Salamèche'),
(6, 'Dracaufeu', 'Feu', 'Vol', 'Pokémon flamme'),
(7, 'Carapuce', 'Eau', NULL, 'Pokémon tortue'),
(8, 'Carabaffe', 'Eau', NULL, 'Évolution de Carapuce'),
(9, 'Tortank', 'Eau', NULL, 'Évolution finale'),
(10, 'Pikachu', 'Électrik', NULL, 'Mascotte Pokémon'),
(11, 'Raichu', 'Électrik', NULL, 'Évolution de Pikachu'),
(12, 'Roucool', 'Vol', 'Normal', 'Petit oiseau'),
(13, 'Roucoups', 'Vol', 'Normal', 'Évolution'),
(14, 'Roucarnage', 'Vol', 'Normal', 'Évolution finale'),
(15, 'Mew', 'Psy', NULL, 'Pokémon légendaire'),
(16, 'Mewtwo', 'Psy', NULL, 'Clone de Mew'),
(17, 'Evoli', 'Normal', NULL, 'Pokémon évolutif'),
(18, 'Aquali', 'Eau', NULL, 'Évolution d’Evoli'),
(19, 'Voltali', 'Électrik', NULL, 'Évolution d’Evoli'),
(20, 'Pyroli', 'Feu', NULL, 'Évolution d’Evoli'),
(21, 'Chenipan', 'Insecte', NULL, 'Pokémon ver'),
(22, 'Chrysacier', 'Insecte', NULL, 'Évolution de Chenipan'),
(23, 'Papilusion', 'Insecte', 'Vol', 'Papillon géant'),
(24, 'Aspicot', 'Insecte', 'Poison', 'Ver venimeux'),
(25, 'Coconfort', 'Insecte', 'Poison', 'Évolution d’Aspicot'),
(26, 'Dardargnan', 'Insecte', 'Poison', 'Guêpe géante'),
(27, 'Rattata', 'Normal', NULL, 'Petit rongeur'),
(28, 'Rattatac', 'Normal', NULL, 'Évolution de Rattata'),
(29, 'Piafabec', 'Normal', 'Vol', 'Oiseau agressif'),
(30, 'Rapasdepic', 'Normal', 'Vol', 'Évolution de Piafabec'),
(31, 'Abo', 'Poison', NULL, 'Serpent'),
(32, 'Arbok', 'Poison', NULL, 'Évolution d’Abo'),
(33, 'Sabelette', 'Sol', NULL, 'Pokémon souris'),
(34, 'Sablaireau', 'Sol', NULL, 'Évolution de Sabelette'),
(35, 'Nidoran♀', 'Poison', NULL, 'Pokémon poison'),
(36, 'Nidorina', 'Poison', NULL, 'Évolution de Nidoran♀'),
(37, 'Nidoqueen', 'Poison', 'Sol', 'Évolution finale'),
(38, 'Nidoran♂', 'Poison', NULL, 'Pokémon poison'),
(39, 'Nidorino', 'Poison', NULL, 'Évolution de Nidoran♂'),
(40, 'Nidoking', 'Poison', 'Sol', 'Évolution finale'),
(41, 'Mélofée', 'Fée', NULL, 'Pokémon lune'),
(42, 'Mélodelfe', 'Fée', NULL, 'Évolution de Mélofée'),
(43, 'Goupix', 'Feu', NULL, 'Renard de feu'),
(44, 'Feunard', 'Feu', NULL, 'Évolution de Goupix'),
(45, 'Rondoudou', 'Normal', 'Fée', 'Pokémon ballon'),
(46, 'Grodoudou', 'Normal', 'Fée', 'Évolution de Rondoudou'),
(47, 'Nosferapti', 'Poison', 'Vol', 'Chauve-souris'),
(48, 'Nosferalto', 'Poison', 'Vol', 'Évolution de Nosferapti'),
(49, 'Mystherbe', 'Plante', 'Poison', 'Herbe étrange'),
(50, 'Ortide', 'Plante', 'Poison', 'Évolution de Mystherbe'),
(51, 'Rafflesia', 'Plante', 'Poison', 'Évolution finale'),
(52, 'Paras', 'Insecte', 'Plante', 'Champignon'),
(53, 'Parasect', 'Insecte', 'Plante', 'Évolution de Paras'),
(54, 'Mimitoss', 'Insecte', 'Poison', 'Insecte dupliqué'),
(55, 'Aéromite', 'Insecte', 'Poison', 'Évolution de Mimitoss'),
(56, 'Taupiqueur', 'Sol', NULL, 'Taupe'),
(57, 'Triopikeur', 'Sol', NULL, 'Évolution de Taupiqueur'),
(58, 'Miaouss', 'Normal', NULL, 'Chat voleur'),
(59, 'Persian', 'Normal', NULL, 'Évolution de Miaouss');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pokemon`
--
ALTER TABLE `pokemon`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pokemon`
--
ALTER TABLE `pokemon`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
