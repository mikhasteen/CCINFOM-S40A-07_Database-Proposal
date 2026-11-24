CREATE DATABASE  IF NOT EXISTS `CCINFOM-S40A-07` /*!40100*/;
USE `CCINFOM-S40A-07`;
-- MySQL dump 10.13  Distrib 5.7.17, for Win64 (x86_64)
--
-- Host: localhost    Database: CCINFOM-S40A-07
-- ------------------------------------------------------
-- Server version	8.0.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- done by Amanda Go
--
-- Table structure for table `CUSTOMER`
--

DROP TABLE IF EXISTS `CUSTOMER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CUSTOMER` (
  `customer_id` INT AUTO_INCREMENT NOT NULL,
  `first_name` VARCHAR(50) NOT NULL,
  `middle_name` VARCHAR(50) NULL,
  `last_name` VARCHAR(50) NOT NULL,
  `phone_number` VARCHAR(25) NOT NULL UNIQUE,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `passport_number` VARCHAR(50) NOT NULL UNIQUE,
  `nationality` VARCHAR(50) NOT NULL,
  `birthday` DATE NOT NULL,
  `membership_status` ENUM('Regular', 'Silver', 'Gold', 'Platinum') NOT NULL DEFAULT 'Regular'
  
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CUSTOMER`
--

LOCK TABLES `CUSTOMER` WRITE;
/*!40000 ALTER TABLE `CUSTOMER` DISABLE KEYS */;
INSERT INTO `CUSTOMER` VALUES 	(0001, 'Nathan', NULL, 'Martinez', '+632835558176', 'mart_tan01@gmail.com', 'P0123456A', 'Filipino', '2001-1-21', 'Platinum'),
								(0002, 'Mango', NULL, 'Steen', '+639075777313', 'angel.musix@gmail.com', '07777779', 'America', '2024-04-29', 'Gold'),
                                (0003, 'Dee', NULL, 'Shiloh', '+911123456789', 'shyDee@outlook.com', 'Q1234567', 'Indian', '2009-12-09', 'Regular'),
                                (0004, 'Nathan', 'Rodney', 'Tan', '+8610022339977', 'tanRod_tan@yahoo.com', 'EB1234567', 'Chinese', '1977-06-09', 'Platinum'),
                                (0005, 'Christine', 'Mendoza', 'Mayo', '+63956743810', 'mayoMESS@gmail.com', '90RF32518', 'French', '2004-06-11', 'Silver'),
                                (0006, 'Lana', 'Mikha' , 'Mangahas', '+63978945632', 'mikha_Lim@gmail.com', 'P0079845B', 'Filipino', '2006-08-27', 'Silver'),
                                (0007, 'Amanda', 'Marie', 'Go', '+1557793755', 'enigma.fun.77@gmail.com', '77777779', 'America', '1942-02-09', 'Regular'),
                                (0008, 'Ram', 'De Jesus', 'Racimo', '+447195553901', 'random@cessMemorry_@yahoo.com', '123456789', 'British', '2007-08-19', 'Silver'),
                                (0009, 'Bea', 'Meow', 'Quinn', '+46999999999', '1x_ni.nx@gmail.com', '09999990', 'Swedish', '1999-08-09', 'Gold'),
                                (0010, 'James', 'Mitch', 'Ongkingco', '+9295858543', '0KingKO@outlook.com', 'P0079845B', 'Filipino', '2006-10-4', 'Regular');
/*!40000 ALTER TABLE `CUSTOMER` ENABLE KEYS */;
UNLOCK TABLES;

-- done by Beatriz Quin
--
-- Table structure for table FLIGHT
--

DROP TABLE IF EXISTS FLIGHT;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE FLIGHT (
  flight_code VARCHAR(10) NOT NULL,
  airline_code VARCHAR(10) NOT NULL,
  origin CHAR(3) NOT NULL,
  destination CHAR(3) NOT NULL,
  departure DATETIME NOT NULL,
  arrival DATETIME NOT NULL,
  base_fare DECIMAL(10, 2) NOT NULL,
  status ENUM('Scheduled', 'Delayed', 'Cancelled', 'Completed') NOT NULL DEFAULT 'Scheduled',
  capacity INT NOT NULL DEFAULT 100,
  
  PRIMARY KEY (flight_code),
  
  KEY FK001_flight_idx (airline_code),
  CONSTRAINT FK001_flight_idx FOREIGN KEY (airline_code) REFERENCES airline (airline_code)
  
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table FLIGHT
--

LOCK TABLES FLIGHT WRITE;
/*!40000 ALTER TABLE FLIGHT DISABLE KEYS */;
INSERT INTO FLIGHT VALUES ('PR-8709', 'PR', 'MNL', 'DGT', '2026-12-10 8:30:00', '2026-12-10 10:00:00', 2100, 'Scheduled', DEFAULT),
							('5J-7150', '5J', 'BCD', 'PPS', '2026-12-12 9:30:00', '2026-12-12 12:30:00', 3800, 'Completed', DEFAULT),
                            ('Z2-2305', 'Z2', 'DVO', 'ZAM', '2026-12-14 10:30:00', '2026-12-14 11:40:00', 2600, 'Delayed', DEFAULT),
                            ('PR-9817', 'PR', 'MNL', 'CEB', '2026-12-15 11:45:00', '2026-12-15 12:05:00', 1900, 'Delayed', DEFAULT),
							('5J-1734', '5J', 'DRP', 'DVO', '2026-12-17 12:15:00', '2026-12-17 15:50:00', 4000, 'Completed', DEFAULT),
                            ('Z2-2271', 'Z2', 'DGT', 'CGY', '2026-12-20 13:30:00', '2026-12-20 16:20:00', 3800, 'Scheduled', DEFAULT),
                            ('Z2-5185', 'Z2', 'MNL', 'ILO', '2026-12-20 14:45:00', '2026-12-20 15:00:00', 2000, 'Cancelled', DEFAULT),
                            ('PR-3145', 'PR', 'MNL', 'DRP', '2026-12-27 15:00:00', '2026-12-27 16:10:00', 1800, 'Scheduled', DEFAULT),
							('5J-5072', '5J', 'ILO', 'TAC', '2027-01-11 16:30:00', '2027-01-11 17:55:00', 2500, 'Delayed', DEFAULT),
                            ('Z2-0208', 'Z2', 'MNL', 'BCD', '2027-01-13 17:15:00', '2027-01-13 18:30:00', 2400, 'Completed', DEFAULT);
/*!40000 ALTER TABLE FLIGHT ENABLE KEYS */;
UNLOCK TABLES;


-- done by Jesus Racimo
--
-- Table structure for table RESERVATION
--
CREATE TABLE reservation (
    booking_number INT AUTO_INCREMENT PRIMARY KEY,
    customer_id    INT NOT NULL,
    flight_code    VARCHAR(10) NOT NULL,
    booking_date   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    seat_code      VARCHAR(3) NOT NULL,
    travel_class   ENUM('Economy','Business','First') NOT NULL,
    cost           DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Paid','Pending','Refunded') NOT NULL DEFAULT 'Pending',
    booking_status ENUM('Confirmed','Cancelled') NOT NULL DEFAULT 'Confirmed',
    FOREIGN KEY (customer_id) REFERENCES customer_records(customer_id),
    FOREIGN KEY (flight_code) REFERENCES flight_records(flight_code)
);

