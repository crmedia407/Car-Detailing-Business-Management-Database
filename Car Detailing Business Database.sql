-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: mydb
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `Client ID` int NOT NULL AUTO_INCREMENT,
  `First Name` varchar(50) DEFAULT NULL,
  `Last Name` varchar(50) DEFAULT NULL,
  `Phone Number` varchar(30) DEFAULT NULL,
  `Email Address` varchar(50) DEFAULT NULL,
  `Membership Type` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`Client ID`),
  KEY `FK_MembershipType_idx` (`Membership Type`),
  CONSTRAINT `FK_MembershipType` FOREIGN KEY (`Membership Type`) REFERENCES `membership information` (`Membership Type`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Carlos','Rosario','3213251895','carlosrosario@live.ssc.com','Gold'),(2,'Michael','Lord','4921670198','michaellord@ssc.edu','Bronze'),(3,'Josh','Rick','1670194328','joshrick@ssc.edu','Silver'),(4,'Thomas','Fink','3180194763','Thomasfink@ssc.edu',NULL),(5,'Rachel','Boss','3215490000','rachelboss@ssc.edu','Gold'),(6,'Robert','Bosh','6750184201','Robetbosh@ssc.edu',NULL),(7,'Chris','Stein','6402862447','chrisstein@ssc.edu','Gold'),(8,'Frank','Lowe','5792186289','franklowe@ssc.edu','Gold'),(9,'Bob','Door','4822681687','bobdoor@ssc.edu',NULL),(10,'Ashe','Bell','8219348655','ashebell@ssc.edu',NULL),(11,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer feedback`
--

DROP TABLE IF EXISTS `customer feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer feedback` (
  `Transaction ID` int NOT NULL AUTO_INCREMENT,
  `Review Rating 0-5 Stars` float DEFAULT NULL,
  `Review Text` text,
  `Employee ID` int DEFAULT NULL,
  `Client ID` int DEFAULT NULL,
  PRIMARY KEY (`Transaction ID`),
  KEY `FK_Employee ID_idx` (`Employee ID`),
  KEY `FK_ClientID_idx` (`Client ID`),
  CONSTRAINT `FK_ClientID` FOREIGN KEY (`Client ID`) REFERENCES `clients` (`Client ID`),
  CONSTRAINT `FK_Employee ID` FOREIGN KEY (`Employee ID`) REFERENCES `employees` (`Employee ID`),
  CONSTRAINT `FK_Transcation ID` FOREIGN KEY (`Transaction ID`) REFERENCES `transaction data` (`Transaction ID`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer feedback`
--

LOCK TABLES `customer feedback` WRITE;
/*!40000 ALTER TABLE `customer feedback` DISABLE KEYS */;
INSERT INTO `customer feedback` VALUES (1,4,'It was a great experience and I would defenitely do it again. Thanks to Noah it was easy.',7,1),(2,4,'Was so simple and easy thank you.',NULL,2),(3,4.5,'Go and get your car detailed by this company they are the best. Thanks Noah!',7,3),(4,5,'All because of Olivia this was the best car detail experience I have had.',10,4),(5,3.5,'Other then missing the inside of one of my tires it was good. ',NULL,5),(9,3,'Not as good as my last time but I got a good deal.',NULL,3);
/*!40000 ALTER TABLE `customer feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts/coupons`
--

DROP TABLE IF EXISTS `discounts/coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts/coupons` (
  `DiscountID` int NOT NULL AUTO_INCREMENT,
  `Description/Name` varchar(300) DEFAULT NULL,
  `Start Date` date DEFAULT NULL,
  `End Date` date DEFAULT NULL,
  `How many times used` bigint DEFAULT NULL,
  PRIMARY KEY (`DiscountID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts/coupons`
--

LOCK TABLES `discounts/coupons` WRITE;
/*!40000 ALTER TABLE `discounts/coupons` DISABLE KEYS */;
INSERT INTO `discounts/coupons` VALUES (1,'20% Off','2020-01-01','2020-01-31',150),(2,'2024 Black Friday 35% Sale','2024-11-26','2024-11-30',72),(3,'2020 Black Friday 40% Sale','2020-11-29','2020-11-30',31),(4,'2021 Black Friday 40% Sale','2021-11-29','2021-11-30',59),(5,'2022 Black Friday 35% Sale','2022-11-29','2022-11-30',62),(6,'2023 Black Friday 35% Sale','2023-11-29','2023-11-30',67),(7,'Free Shampoo Seats and Carpet Service','2023-01-01','2023-01-31',101),(8,'35% Off','2021-01-01','2021-01-31',122),(9,'35% Off','2022-01-01','2022-01-31',130),(10,'15% Off','2024-01-01','2024-01-31',144);
/*!40000 ALTER TABLE `discounts/coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `Employee ID` int NOT NULL AUTO_INCREMENT,
  `First Name` varchar(50) DEFAULT NULL,
  `Last Name` varchar(50) DEFAULT NULL,
  `Yearly Labor Cost` decimal(10,2) DEFAULT NULL,
  `Job Title` varchar(100) DEFAULT NULL,
  `Availability` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Employee ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Oliver','Bennett',150000.00,'CEO','Open'),(2,'Sophia','Carter',80000.00,'GM','M-S'),(3,'Ethan','Harrison',55000.00,'Team Lead','Open'),(4,'Ava','Thompson',45000.00,'Customer Service','M-F'),(5,'Liam','Brooks',45000.00,'Customer Service','M-F'),(6,'Isabella','Morgan',45000.00,'Customer Service','Sat-Th'),(7,'Noah','Sullivan',45000.00,'Customer Service','Sat-Th'),(8,'Charlotte','Reed',45000.00,'Customer Service','Sat-Th'),(9,'Alexander','Hayes',45000.00,'Customer Service','Sun-Th'),(10,'Olivia','Dawson',45000.00,'Customer Service','Sun- Fri');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materials`
--

DROP TABLE IF EXISTS `materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materials` (
  `Material ID` int NOT NULL AUTO_INCREMENT,
  `Material Name` varchar(50) DEFAULT NULL,
  `Quantity` decimal(4,1) DEFAULT NULL,
  `Purchase Cost per Unit` decimal(4,2) DEFAULT NULL,
  `Supplier ID` int DEFAULT NULL,
  PRIMARY KEY (`Material ID`),
  KEY `Supplier ID_idx` (`Supplier ID`),
  CONSTRAINT `Supplier ID` FOREIGN KEY (`Supplier ID`) REFERENCES `suppliers` (`Supplier ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materials`
--

LOCK TABLES `materials` WRITE;
/*!40000 ALTER TABLE `materials` DISABLE KEYS */;
INSERT INTO `materials` VALUES (1,'Shampoo',10.0,7.00,1),(2,'Extra Strong Shampoo',4.0,10.00,1),(3,'2Yr Ceramic',7.0,45.00,2),(4,'5Yr Ceramic',3.5,65.00,2),(5,'Microfiber Rags',35.0,2.50,3),(6,'Sponge',15.0,3.50,3),(7,'Wash Mitts',15.0,3.50,3),(8,'Leather Cleaner',20.0,5.00,1),(9,'Glass Cleaner',20.0,5.00,1),(10,'Clay Bar',20.0,8.00,2);
/*!40000 ALTER TABLE `materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership information`
--

DROP TABLE IF EXISTS `membership information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership information` (
  `Client ID` int NOT NULL AUTO_INCREMENT,
  `End Date` date DEFAULT NULL,
  `Membership Type` varchar(25) DEFAULT NULL,
  `Billing Cycle (Monthly, Yearly)` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`Client ID`),
  KEY `Type` (`Membership Type`),
  CONSTRAINT `Client ID` FOREIGN KEY (`Client ID`) REFERENCES `clients` (`Client ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership information`
--

LOCK TABLES `membership information` WRITE;
/*!40000 ALTER TABLE `membership information` DISABLE KEYS */;
INSERT INTO `membership information` VALUES (1,'2025-01-04','Gold','Monthly'),(2,'2025-12-04','Bronze','Yearly'),(3,'2024-12-23','Silver','Monthly'),(4,NULL,NULL,NULL),(5,NULL,'Gold',NULL),(6,NULL,NULL,NULL),(7,'2025-04-12','Gold','Yearly'),(8,'2025-09-02','Gold','Yearly'),(9,NULL,NULL,NULL),(10,NULL,NULL,NULL);
/*!40000 ALTER TABLE `membership information` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `Supplier ID` int NOT NULL AUTO_INCREMENT,
  `Supplier Name` varchar(50) DEFAULT NULL,
  `Supplier Phone Number` varchar(30) DEFAULT NULL,
  `Supplier Email` varchar(100) DEFAULT NULL,
  `Description` tinytext,
  PRIMARY KEY (`Supplier ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Car Supplies Warehouse','123-159-7834','carsupplieswarehouse@gmail.com','Provides us with liquid clearning supplies.'),(2,'Torque Detail','456-782-1976','TorqueDetail@yahoo.com','Provides us with all materials related to ceramic jobs.'),(3,'Car and Driver ','789-456-1278','John@caranddriver.com','Provides us with physical tools like sponges and rags.');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaction data`
--

DROP TABLE IF EXISTS `transaction data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction data` (
  `Transaction ID` int NOT NULL AUTO_INCREMENT,
  `Payment Method` varchar(50) DEFAULT NULL,
  `Transaction Data/Time` timestamp NULL DEFAULT NULL,
  `Sub Total` decimal(6,2) DEFAULT NULL,
  `Tax Applied` decimal(6,2) DEFAULT NULL,
  `Grand Total` decimal(6,2) DEFAULT NULL,
  `Discount ID` int DEFAULT NULL,
  `Client ID` int DEFAULT NULL,
  PRIMARY KEY (`Transaction ID`),
  KEY `FK_DiscountID_idx` (`Discount ID`),
  KEY `FK_Client ID_idx` (`Client ID`),
  CONSTRAINT `FK_Client ID` FOREIGN KEY (`Client ID`) REFERENCES `clients` (`Client ID`),
  CONSTRAINT `FK_DiscountID` FOREIGN KEY (`Discount ID`) REFERENCES `discounts/coupons` (`DiscountID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaction data`
--

LOCK TABLES `transaction data` WRITE;
/*!40000 ALTER TABLE `transaction data` DISABLE KEYS */;
INSERT INTO `transaction data` VALUES (1,'Debit Card','2020-01-24 17:23:04',240.00,0.00,240.00,1,1),(2,'Credit Card','2020-01-27 17:02:44',310.00,10.00,320.00,1,2),(3,'Credit Card','2020-01-29 20:54:26',320.00,12.00,332.00,1,3),(4,'Cash','2020-02-12 13:50:42',180.00,0.00,180.00,NULL,4),(5,'Cash','2020-02-24 19:42:54',160.00,0.00,160.00,NULL,5),(6,'Debit Card','2020-01-28 17:23:04',250.00,0.00,250.00,NULL,6),(7,'Cash','2020-11-29 14:32:02',270.00,0.00,270.00,2,7),(8,'Credit Card','2020-11-29 15:42:32',290.00,0.00,290.00,2,8),(9,'Cash','2020-11-29 18:21:59',170.00,0.00,170.00,2,3),(10,'Debit Card','2020-12-02 19:37:48',220.00,0.00,220.00,NULL,9);
/*!40000 ALTER TABLE `transaction data` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-12 18:46:43
