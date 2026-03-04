-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 04-03-2026 a las 01:39:25
-- Versión del servidor: 10.4.20-MariaDB
-- Versión de PHP: 8.0.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_main`
--
CREATE DATABASE IF NOT EXISTS `db_main` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_main`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `feriados`
--

CREATE TABLE `feriados` (
  `id` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `motivo` varchar(250) NOT NULL,
  `tipo` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `feriados`
--

INSERT INTO `feriados` (`id`, `fecha`, `motivo`, `tipo`) VALUES
(1, '2026-01-01 00:00:00', 'Ano Nuevo', 'Inamovible'),
(2, '2026-02-16 00:00:00', 'Carnaval', 'Inamovible'),
(3, '2026-02-17 00:00:00', 'Carnaval', 'Inamovible'),
(4, '2026-03-24 00:00:00', 'Dia Nacional de la Memoria por la Verdad y la Justicia', 'Inamovible'),
(5, '2026-04-02 00:00:00', 'Dia del Veterano y de los caidos en la Guerra de Malvinas y Jueves Santo', 'Inamovible'),
(6, '2026-05-01 00:00:00', 'Dia del Trabajador', 'Inamovible'),
(7, '2026-05-25 00:00:00', 'Dia de la Revoluci?n de Mayo', 'Inamovible'),
(8, '2026-06-20 00:00:00', 'Paso a la Inmortalidad del Gral. Manuel Belgrano', 'Inamovible'),
(9, '2026-07-09 00:00:00', 'Dia de la Independencia', 'Inamovible'),
(10, '2026-12-08 00:00:00', 'Dia de la Inmaculada Concepci?n de Maria', 'Inamovible'),
(11, '2026-12-25 00:00:00', 'Navidad', 'Inamovible'),
(12, '2026-06-15 00:00:00', 'Paso a la Inmortalidad del Gral. Guemes.', 'Trasladable'),
(13, '2026-08-17 00:00:00', 'Paso a la Inmortalidad del Gral. Jose de San Martin.', 'Trasladable'),
(14, '2026-10-12 00:00:00', 'Dia del Respeto a la Diversidad Cultural.', 'Trasladable'),
(15, '2026-11-23 00:00:00', 'Dia de la Soberania Nacional', 'Trasladable'),
(16, '2026-04-03 00:00:00', 'Viernes Santo', 'Inamovible'),
(17, '2026-10-12 00:00:00', 'Dia del Respeto a la Diversidad Cultural.', 'Trasladado'),
(18, '2026-06-20 00:00:00', 'Paso a la Inmortalidad del Gral. Manuel Belgrano', 'Inamovible'),
(19, '2026-03-23 00:00:00', 'Dia Nacional de la Memoria por la Verdad y la Justicia', 'Inamovible'),
(20, '2026-04-03 00:00:00', 'Viernes Santo', 'Inamovible'),
(21, '2026-07-10 00:00:00', 'Dia de la Independencia', 'Inamovible'),
(22, '2026-12-07 00:00:00', 'Dia de la Inmaculada Concepci?n de Maria', 'Inamovible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(16) NOT NULL,
  `password` varchar(60) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `nombre` varchar(250) NOT NULL,
  `admin` tinyint(1) DEFAULT NULL,
  `db_name` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `nombre`, `admin`, `db_name`) VALUES
(2, 'CLARISA', '$2a$10$AUAwEMNGxzreV4rPPDyPIucMfwZTN0QRswRujWWeqXGMTFtjSsquC', 'Taller General', 'Clarisa', NULL, 'taller_general'),
(5, 'JULIETA', '$2a$10$XO.bpoGU31WpTT0We/l6uOD3SjfQvy2xwG21ofK2R5HhHhlqax4Zu', 'julieta', '', NULL, 'taller_abril'),
(6, 'HELENA', '$2a$10$hRoMSGHwiiAs7dqpsOUtg.bGFCZLAcwu1Zj6HbDCvJUKbd7nM.Xtu', 'dellago', '', NULL, 'taller_dellago'),
(7, 'kcdetailing', '$2a$10$6zfNIe7xtvzYiCRt/AHr8eQIs9xTAan6jzqGib3retV9.B3X348bG', 'kc detailing', '', NULL, 'taller_kcdetailing'),
(8, 'NICOLAS', '$2a$10$xbGd7Bk1fv34kkW3yxdTre5EIizYNMDJ.SwJ9vIyUk50Sdus9k0vS', 'taller general', '', 1, 'taller_general');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `feriados`
--
ALTER TABLE `feriados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `feriados`
--
ALTER TABLE `feriados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
