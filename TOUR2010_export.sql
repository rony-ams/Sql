-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: tour2010
-- ------------------------------------------------------
-- Server version	8.4.9

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `coureur`
--

DROP TABLE IF EXISTS `coureur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coureur` (
  `NumeroCoureur` int NOT NULL,
  `NomCoureur` varchar(50) NOT NULL,
  `CodeEquipe` varchar(3) DEFAULT NULL,
  `CodePays` varchar(3) DEFAULT NULL,
  `DateNaissance` date DEFAULT NULL,
  PRIMARY KEY (`NumeroCoureur`),
  KEY `CodeEquipe` (`CodeEquipe`),
  KEY `CodePays` (`CodePays`),
  CONSTRAINT `coureur_ibfk_1` FOREIGN KEY (`CodeEquipe`) REFERENCES `equipe` (`CodeEquipe`),
  CONSTRAINT `coureur_ibfk_2` FOREIGN KEY (`CodePays`) REFERENCES `pays` (`CodePays`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coureur`
--

LOCK TABLES `coureur` WRITE;
/*!40000 ALTER TABLE `coureur` DISABLE KEYS */;
INSERT INTO `coureur` VALUES (1,'Chris Boardman','LIQ','GBR',NULL),(3,'Erik Zabel','LIQ','ALL',NULL),(4,'Nicola Minali','LIQ','ITA',NULL),(5,'Cédric Vasseur','CA','FRA',NULL),(6,'Jeroen Blijlevens','LIQ','ESP',NULL),(7,'Laurent Brochard','CA','FRA',NULL),(8,'Jan Ullrich','CGE','ALL',NULL);
/*!40000 ALTER TABLE `coureur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipe`
--

DROP TABLE IF EXISTS `equipe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipe` (
  `CodeEquipe` varchar(3) NOT NULL,
  `NomEquipe` varchar(50) NOT NULL,
  `Dir_SP` varchar(50) DEFAULT NULL,
  `SiteWeb` varchar(100) DEFAULT NULL,
  `DateCreation` date DEFAULT NULL,
  PRIMARY KEY (`CodeEquipe`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipe`
--

LOCK TABLES `equipe` WRITE;
/*!40000 ALTER TABLE `equipe` DISABLE KEYS */;
INSERT INTO `equipe` VALUES ('CA','Crédit Agricole','Roger LEGEAY','www.au-veloclubdeparis.fr','2026-07-07'),('CGE','Caisse d\'épargne','José Miguel CHAVARRI','www.cyclisme-caisseepargne.fr','2026-07-07'),('FES','Festina','Stéphane AUGÉ','http://festina.ifrance.com','2026-07-07'),('LIQ','Liquigas','Roberto AMADIO','www.teamliquigas.com','2026-07-07');
/*!40000 ALTER TABLE `equipe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `etape`
--

DROP TABLE IF EXISTS `etape`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `etape` (
  `NumeroEtape` int NOT NULL,
  `DateEtape` date NOT NULL,
  `VilleDep` varchar(50) NOT NULL,
  `VilleArr` varchar(50) NOT NULL,
  `NbKm` decimal(5,1) NOT NULL,
  `CodeType` varchar(2) DEFAULT NULL,
  PRIMARY KEY (`NumeroEtape`),
  KEY `CodeType` (`CodeType`),
  CONSTRAINT `etape_ibfk_1` FOREIGN KEY (`CodeType`) REFERENCES `type_etape` (`CodeType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `etape`
--

LOCK TABLES `etape` WRITE;
/*!40000 ALTER TABLE `etape` DISABLE KEYS */;
INSERT INTO `etape` VALUES (1,'2010-07-05','Rouen','Forges-les-Eaux',192.0,'PL'),(2,'2010-07-06','St-Valéry-en-Caux','Vire',262.0,'PL'),(3,'2010-07-07','Vire','Plumelec',224.0,'PL'),(4,'2010-07-08','Plumelec','Le Puy du Fou',223.0,'CM'),(5,'2010-07-09','Chantonnay','La Châtre',187.0,'PL'),(6,'2010-07-10','Le Blanc','Marennes',217.5,'MM'),(7,'2010-07-11','Marennes','Bordeaux',194.0,'MM'),(8,'2010-07-12','Sauternes','Pau',161.5,'PL'),(9,'2010-07-13','Pau','Loudenville-Vallée du Louron',182.0,'HM'),(10,'2010-07-14','Luchon','Andorre-Arcalis',252.5,'HM'),(11,'2010-07-16','Andorre','Perpignan',192.0,'MM'),(12,'2010-07-17','Saint-Etienne','Saint-Etienne',55.5,'PL'),(13,'2010-07-18','Saint-Etienne','L\'Alpe d\'Huez',203.5,'PL'),(14,'2010-07-19','Le Bourg-d\'Oisans','Courchevel',148.0,'PL'),(15,'2010-07-20','Courchevel','Morzine',208.5,'HM'),(16,'2010-07-22','Morzine','Fribourg',181.0,'HM'),(17,'2010-07-23','Fribourg','Colmar',218.5,'HM'),(18,'2010-07-24','Colmar','Montbéliard',175.5,'MM'),(19,'2010-07-25','Montbéliard','Dijon',172.0,'PL'),(20,'2010-07-26','Disneyland Paris','Disneyland Paris',63.0,'CM'),(21,'2010-07-27','Paris','Disneyland Paris',149.5,'PL');
/*!40000 ALTER TABLE `etape` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participer`
--

DROP TABLE IF EXISTS `participer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participer` (
  `NumeroCoureur` int NOT NULL,
  `NumeroEtape` int NOT NULL,
  `TempsRealise` int DEFAULT NULL,
  PRIMARY KEY (`NumeroCoureur`,`NumeroEtape`),
  KEY `NumeroEtape` (`NumeroEtape`),
  CONSTRAINT `participer_ibfk_1` FOREIGN KEY (`NumeroCoureur`) REFERENCES `coureur` (`NumeroCoureur`),
  CONSTRAINT `participer_ibfk_2` FOREIGN KEY (`NumeroEtape`) REFERENCES `etape` (`NumeroEtape`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participer`
--

LOCK TABLES `participer` WRITE;
/*!40000 ALTER TABLE `participer` DISABLE KEYS */;
INSERT INTO `participer` VALUES (1,1,14293),(1,2,11534),(3,1,15774),(3,4,14434),(4,4,15536),(4,14,17072),(5,13,13803),(8,15,17945),(8,16,11522);
/*!40000 ALTER TABLE `participer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pays`
--

DROP TABLE IF EXISTS `pays`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pays` (
  `CodePays` varchar(3) NOT NULL,
  `NomPays` varchar(50) NOT NULL,
  PRIMARY KEY (`CodePays`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pays`
--

LOCK TABLES `pays` WRITE;
/*!40000 ALTER TABLE `pays` DISABLE KEYS */;
INSERT INTO `pays` VALUES ('ALL','Allemagne'),('ESP','Espagne'),('FRA','France'),('GBR','Grande Bretagne'),('ITA','Italie');
/*!40000 ALTER TABLE `pays` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `type_etape`
--

DROP TABLE IF EXISTS `type_etape`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `type_etape` (
  `CodeType` varchar(2) NOT NULL,
  `LibelleType` varchar(50) NOT NULL,
  PRIMARY KEY (`CodeType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type_etape`
--

LOCK TABLES `type_etape` WRITE;
/*!40000 ALTER TABLE `type_etape` DISABLE KEYS */;
INSERT INTO `type_etape` VALUES ('CM','Contre-la-montre individuel'),('HM','Haute montagne'),('MM','Moyenne montagne'),('PL','Plaine');
/*!40000 ALTER TABLE `type_etape` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-07 20:51:58
