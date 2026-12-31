-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: norma_travel_db
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `bookingID` int NOT NULL AUTO_INCREMENT,
  `bookingRef` varchar(20) NOT NULL,
  `bookingType` varchar(20) NOT NULL,
  `itemID` int NOT NULL,
  `itemName` varchar(150) NOT NULL,
  `plateOrDest` varchar(100) NOT NULL,
  `customerName` varchar(100) NOT NULL DEFAULT 'Alya Rahman',
  `pickupLocation` varchar(150) DEFAULT NULL,
  `pickupDate` varchar(50) DEFAULT NULL,
  `returnLocation` varchar(150) DEFAULT NULL,
  `returnDate` varchar(50) DEFAULT NULL,
  `pax` int DEFAULT '1',
  `totalAmount` decimal(10,2) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Pending',
  `drivingLicence` varchar(50) DEFAULT NULL,
  `signatureName` varchar(100) DEFAULT NULL,
  `fpxRefID` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`bookingID`),
  UNIQUE KEY `bookingRef` (`bookingRef`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (1,'NR-2048','Vehicle',1,'Perodua Alza','TBA 1234','Alya Rahman','Kuala Terengganu Airport','2026-12-31 09:00','KT City Office','2027-01-02 09:00',1,440.00,'Pending',NULL,NULL,NULL),(2,'NR-2047','Tour',1,'Redang Island Escape','Pulau Redang','Alya Rahman','Merang Jetty','2027-01-07','Pulau Redang (3D2N)','2027-01-09',2,978.00,'Confirmed',NULL,NULL,NULL),(3,'NR-7490','Vehicle',3,'Perodua Bezza','TCC 9012','Alya Rahman','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,130.00,'Pending',NULL,NULL,NULL),(4,'NR-4404','Vehicle',2,'Toyota Hiace','TDB 5678','Alya Rahman','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,450.00,'Pending',NULL,NULL,NULL),(5,'NR-3504','Vehicle',2,'Toyota Hiace','TDB 5678','Alya Rahman','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,450.00,'Pending',NULL,NULL,NULL),(6,'NR-7879','Vehicle',2,'Toyota Hiace','TDB 5678','Alya Rahman','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,450.00,'Pending',NULL,NULL,NULL),(7,'NR-8302','Vehicle',5,'Honda','ABC1234','Alya Rahman','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,180.00,'Pending',NULL,NULL,NULL),(8,'NR-6384','Vehicle',1,'Perodua Alza','TBA 1234','Shafiqah','KLIA','2027-01-01','KLCC','2027-01-02',2,440.00,'Confirmed','D-123456','Syafiqah','FPX-5507'),(9,'NR-2313','Vehicle',1,'Perodua Alza','TBA 1234','Shafiqah','Kuala Terengganu Airport','2026-12-31','KT City Office','2027-01-02',1,220.00,'Confirmed','D-123456','Syafiqah','FPX-9983');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tour_package`
--

DROP TABLE IF EXISTS `tour_package`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tour_package` (
  `packageID` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `destination` varchar(100) NOT NULL,
  `duration` varchar(20) NOT NULL,
  `pricePerPax` decimal(10,2) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`packageID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tour_package`
--

LOCK TABLES `tour_package` WRITE;
/*!40000 ALTER TABLE `tour_package` DISABLE KEYS */;
INSERT INTO `tour_package` VALUES (1,'Redang Island Escape','Pulau Redang','3D2N',489.00,'Available'),(2,'Perhentian Reef Retreat','Pulau Perhentian','4D3N',645.00,'Available'),(3,'Kuala Lumpur City Discovery','Kuala Lumpur','2D1N',280.00,'Available');
/*!40000 ALTER TABLE `tour_package` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `userID` int NOT NULL AUTO_INCREMENT,
  `fullName` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  PRIMARY KEY (`userID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Alya Rahman','alya@gmail.com','1234','012-3456789','customer'),(2,'Farid Ismail','staff@norma.com','1234','013-9876543','staff'),(3,'Admin Norma','admin@norma.com','admin','019-1122334','admin'),(4,'Shafiqah','ika@gmail.com','1234','012-3456789','customer');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicle`
--

DROP TABLE IF EXISTS `vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicle` (
  `vehicleID` int NOT NULL AUTO_INCREMENT,
  `plateNumber` varchar(20) NOT NULL,
  `model` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `capacity` int NOT NULL,
  `dailyRate` decimal(10,2) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`vehicleID`),
  UNIQUE KEY `plateNumber` (`plateNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicle`
--

LOCK TABLES `vehicle` WRITE;
/*!40000 ALTER TABLE `vehicle` DISABLE KEYS */;
INSERT INTO `vehicle` VALUES (1,'TBA 1234','Perodua Alza','MPV',7,220.00,'Available'),(3,'TCC 9012','Perodua Bezza','Sedan',5,130.00,'Maintenance'),(5,'ABC1234','Honda','Sedan',5,180.00,'Rented');
/*!40000 ALTER TABLE `vehicle` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-31 22:29:08
