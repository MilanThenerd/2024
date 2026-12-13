-- MariaDB dump 10.19-11.3.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: u04948123_blockbuster
-- ------------------------------------------------------
-- Server version	11.3.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `first_name` varchar(20) NOT NULL,
  `last_name` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES
(1,500,'John','Smith'),
(2,501,'Maria','Johnson'),
(3,502,'Abigail','March'),
(4,503,'Declan','du Preez'),
(5,504,'Arnold','Williams'),
(6,505,'Richard','Brown'),
(8,506,'Jerry','Jones'),
(9,507,'Maria','Miller'),
(10,508,'David','Martinez'),
(11,509,'Jessica','Lopez'),
(12,510,'Oliver','Bennet'),
(13,511,'Ava','Jenkins'),
(14,512,'Mason','Parker'),
(15,513,'Isabella','Ramirez'),
(16,514,'Liam','Thompson'),
(17,515,'Daniel','Reed'),
(18,516,'Emily','Nelson'),
(19,517,'William','Murphy'),
(20,518,'Aria','Watson'),
(21,519,'Michael','Bennett');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies_and_series`
--

DROP TABLE IF EXISTS `movies_and_series`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `movies_and_series` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `movie_id` int(11) NOT NULL,
  `movie_name` varchar(50) NOT NULL,
  `rent_status` tinyint(1) NOT NULL,
  `release_date` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `movie_id` (`movie_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies_and_series`
--

LOCK TABLES `movies_and_series` WRITE;
/*!40000 ALTER TABLE `movies_and_series` DISABLE KEYS */;
INSERT INTO `movies_and_series` VALUES
(1,1000,'The Lord Of The Rings: The Fellowship Of The Ring',0,'2004-01-01'),
(2,1001,'Star Wars: The Empire Strikes Back',0,'2002-01-01'),
(3,1002,'The Godfather',0,'2011-01-01'),
(4,1003,'The Dark Knight',0,'2012-01-01'),
(5,1004,'The Shawshank Redemption',0,'2013-01-01'),
(6,1005,'Jaws',1,'2014-01-01'),
(7,1006,'Pulp Fiction',0,'2015-01-01'),
(8,1007,'Avengers: Infinity War',0,'2000-01-01'),
(9,1008,'Raiders Of The Lost Ark',0,'2020-01-01'),
(10,1009,'Goodfellas',0,'2021-01-01'),
(11,1010,'Star Wars',0,'2022-01-01'),
(12,1011,'Mad Max: Fury Road',0,'2009-01-01'),
(13,1012,'Back To The Future',1,'2008-01-01'),
(14,1013,'The Godfather Part II',0,'2007-01-01'),
(15,1014,'Jurassic Park',1,'2010-01-01'),
(16,1015,'Blade Runner',0,'2011-01-01'),
(17,1016,'Aliens',1,'2012-01-01'),
(18,1017,'Parasite',1,'2024-01-01'),
(19,1018,'Inception',0,'2001-01-01'),
(20,1019,'The Matrix',0,'2005-01-01');
/*!40000 ALTER TABLE `movies_and_series` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rented_movies`
--

DROP TABLE IF EXISTS `rented_movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rented_movies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `movie_id` (`movie_id`),
  KEY `fk_customer_id` (`customer_id`),
  KEY `fk_movie_id` (`movie_id`),
  CONSTRAINT `fk_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `fk_movie_id` FOREIGN KEY (`movie_id`) REFERENCES `movies_and_series` (`movie_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rented_movies`
--

LOCK TABLES `rented_movies` WRITE;
/*!40000 ALTER TABLE `rented_movies` DISABLE KEYS */;
INSERT INTO `rented_movies` VALUES
(1,505,1005),
(2,508,1012),
(3,505,1017),
(4,500,1016),
(5,501,1014),
(6,506,1019),
(7,502,1018),
(8,512,1015),
(9,516,1013),
(10,519,1011),
(11,500,1000),
(12,501,1001),
(13,505,1002),
(14,506,1006),
(15,513,1003),
(16,514,1007),
(17,517,1008),
(18,503,1009),
(19,503,1010),
(22,503,1004);
/*!40000 ALTER TABLE `rented_movies` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-05 21:55:21
