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

DROP TABLE IF EXISTS AIRLINE;
CREATE TABLE AIRLINE (
  airline_code  VARCHAR(10)  NOT NULL,
  airline_name  VARCHAR(100) NOT NULL,
  continent     VARCHAR(50)  NOT NULL,
  contact_no    VARCHAR(20)  NOT NULL,
  support_email VARCHAR(100) NOT NULL,
  fleet_size    INT          NULL,
  status        ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',

  PRIMARY KEY (airline_code)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

LOCK TABLES `AIRLINE` WRITE;
INSERT INTO AIRLINE
  (airline_code, airline_name, continent, contact_no, support_email, fleet_size, status)
VALUES
  ('PR', 'Philippine Airlines',  'Asia',          '+63285550101',  'support@pr.example.com', 70,   'Active'),
  ('5J', 'Cebu Pacific',         'Asia',          '+63285550102',  'support@5j.example.com', 90,   'Active'),
  ('Z2', 'AirAsia Philippines',  'Asia',          '+63285550103',  'support@z2.example.com', 25,   'Active'),
  ('SQ', 'Singapore Airlines',   'Asia',          '+6565550104',   'support@sq.example.com', 140,  'Active'),
  ('AA', 'American Airlines',    'North America', '+12125550105',  'support@aa.example.com', 950,  'Active'),
  ('QF', 'Qantas',               'Oceania',       '+61255550106',  'support@qf.example.com', NULL, 'Inactive'),
  ('CX', 'Cathay Pacific',       'Asia',          '+85227473333',  'support@cx.example.com', 180,  'Active'),
  ('JL', 'Japan Airlines',       'Asia',          '+81354603121',  'support@jl.example.com', 155,  'Active'),
  ('NH', 'All Nippon Airways',   'Asia',          '+81367013200',  'support@nh.example.com', 210,  'Active'),
  ('EK', 'Emirates',             'Asia',          '+971600555555', 'support@ek.example.com', 260,  'Active');
UNLOCK TABLES;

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
  `phone_number` VARCHAR(15) NOT NULL UNIQUE,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `passport_number` VARCHAR(9) NOT NULL UNIQUE,
  `nationality` VARCHAR(50) NOT NULL,
  `birthday` DATE NOT NULL,
  `membership_status` ENUM('Regular', 'Silver', 'Gold', 'Platinum') NOT NULL DEFAULT 'Regular',
  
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
                                (0005, 'Christine', 'Mendoza', 'Mayo', '+33956743810', 'mayoMESS@gmail.com', '90RF32518', 'French', '2004-06-11', 'Silver'),
                                (0006, 'Lana', 'Mikha' , 'Mangahas', '+63978945632', 'mikha_Lim@gmail.com', 'P0879845B', 'Filipino', '2006-08-27', 'Silver'),
                                (0007, 'Amanda', 'Marie', 'Go', '+1557793755', 'enigma.fun.77@gmail.com', '77777779', 'America', '1942-02-09', 'Regular'),
                                (0008, 'Ram', 'De Jesus', 'Racimo', '+447195553901', 'RandomAcessMemorry_@yahoo.com', '123456789', 'British', '2007-08-19', 'Silver'),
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
  flight_code 	VARCHAR(10) NOT NULL,
  airline_code 	VARCHAR(10) NOT NULL,
  origin 		    CHAR(3) NOT NULL,
  destination 	CHAR(3) NOT NULL,
  departure 	  DATETIME NOT NULL,
  arrival 		  DATETIME NOT NULL,
  base_fare 	  DECIMAL(10, 2) NOT NULL,
  status 		    ENUM('Scheduled', 'Delayed', 'Cancelled', 'Completed') NOT NULL DEFAULT 'Scheduled',
  capacity 		  INT NOT NULL DEFAULT 100,
  
  PRIMARY KEY (flight_code),
  
  -- KEY FK001_flight_idx (airline_code),
  -- CONSTRAINT FK001_flight_idx 
  FOREIGN KEY (airline_code) REFERENCES AIRLINE (airline_code)
  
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
                          ('Z2-0208', 'Z2', 'MNL', 'BCD', '2027-01-13 17:15:00', '2027-01-13 18:30:00', 2400, 'Completed', DEFAULT),
                          ('PR-9818', 'PR', 'MNL', 'CEB', '2026-12-22 11:45:00', '2026-12-22 12:05:00', 1900, 'Scheduled', 10);
/*!40000 ALTER TABLE FLIGHT ENABLE KEYS */;
UNLOCK TABLES;

-- done by Jesus Racimo
--
-- Table structure for table RESERVATION
--
DROP TABLE IF EXISTS RESERVATION;
CREATE TABLE RESERVATION (
  booking_number INT AUTO_INCREMENT PRIMARY KEY,
  customer_id    INT NOT NULL,
  flight_code    VARCHAR(10) NOT NULL,
  booking_date   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  seat_code      VARCHAR(3) NOT NULL,
  travel_class   ENUM('Economy', 'Business', 'First') NOT NULL,
  cost           DECIMAL(10,2) NOT NULL,
  payment_status ENUM('Paid', 'Pending', 'Refunded') NOT NULL DEFAULT 'Pending',
  booking_status ENUM('Confirmed', 'Cancelled') NOT NULL DEFAULT 'Confirmed',

  FOREIGN KEY (customer_id) REFERENCES CUSTOMER (customer_id),
  FOREIGN KEY (flight_code) REFERENCES FLIGHT (flight_code)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- cost = FLIGHT.base_fare x class multiplier (Economy 1.0, Business 1.5, First 2.0)
-- Every booking_date is before that flight's departure.
INSERT INTO RESERVATION
  (customer_id, flight_code, booking_date, seat_code, travel_class, cost, payment_status, booking_status)
VALUES
  -- PR-8709 (base 2100)
  (1,  'PR-8709', '2026-10-05 09:15:00', '12A', 'Business', 3150.00, 'Paid',     'Confirmed'),
  (6,  'PR-8709', '2026-10-18 14:30:00', '14C', 'Economy',  2100.00, 'Paid',     'Confirmed'),
  (9,  'PR-8709', '2026-11-02 10:05:00', '3A',  'First',    4200.00, 'Pending',  'Confirmed'),

  -- 5J-7150 (base 3800) - seat 22A was cancelled, then rebooked by another customer
  (4,  '5J-7150', '2026-10-01 11:20:00', '21B', 'Economy',  3800.00, 'Paid',     'Confirmed'),
  (8,  '5J-7150', '2026-10-09 16:45:00', '8D',  'Business', 5700.00, 'Paid',     'Confirmed'),
  (5,  '5J-7150', '2026-10-12 08:00:00', '22A', 'Economy',  3800.00, 'Refunded', 'Cancelled'),
  (3,  '5J-7150', '2026-10-14 12:00:00', '22A', 'Economy',  3800.00, 'Paid',     'Confirmed'),

  -- Z2-2305 (base 2600)
  (3,  'Z2-2305', '2026-10-20 13:10:00', '15F', 'Economy',  2600.00, 'Paid',     'Confirmed'),
  (7,  'Z2-2305', '2026-11-05 09:40:00', '5C',  'First',    5200.00, 'Paid',     'Confirmed'),
  (1,  'Z2-2305', '2026-11-10 17:25:00', '16A', 'Economy',  2600.00, 'Pending',  'Confirmed'),

  -- PR-9817 (base 1900)
  (1,  'PR-9817', '2026-10-25 10:00:00', '10A', 'Economy',  1900.00, 'Paid',     'Confirmed'),
  (10, 'PR-9817', '2026-11-03 12:30:00', '10B', 'Economy',  1900.00, 'Paid',     'Confirmed'),
  (6,  'PR-9817', '2026-11-07 15:15:00', '2D',  'Business', 2850.00, 'Paid',     'Confirmed'),

  -- 5J-1734 (base 4000)
  (4,  '5J-1734', '2026-10-15 09:50:00', '19C', 'Economy',  4000.00, 'Paid',     'Confirmed'),
  (9,  '5J-1734', '2026-10-22 18:00:00', '7A',  'Business', 6000.00, 'Paid',     'Confirmed'),

  -- Z2-2271 (base 3800)
  (7,  'Z2-2271', '2026-11-08 10:20:00', '11A', 'Economy',  3800.00, 'Paid',     'Confirmed'),
  (3,  'Z2-2271', '2026-11-12 14:05:00', '11B', 'Business', 5700.00, 'Pending',  'Confirmed'),
  (5,  'Z2-2271', '2026-11-14 11:40:00', '12C', 'Economy',  3800.00, 'Paid',     'Confirmed'),

  -- Z2-5185 (base 2000) - flight is Cancelled, so bookings are cancelled + refunded
  (5,  'Z2-5185', '2026-10-28 09:00:00', '9A',  'Economy',  2000.00, 'Refunded', 'Cancelled'),
  (10, 'Z2-5185', '2026-11-01 16:20:00', '9B',  'Business', 3000.00, 'Refunded', 'Cancelled'),

  -- PR-3145 (base 1800)
  (1,  'PR-3145', '2026-11-15 08:30:00', '4A',  'First',    3600.00, 'Paid',     'Confirmed'),
  (8,  'PR-3145', '2026-11-20 19:45:00', '18E', 'Economy',  1800.00, 'Pending',  'Confirmed'),
  (5,  'PR-3145', '2026-12-02 13:00:00', '18F', 'Economy',  1800.00, 'Pending',  'Confirmed'),

  -- 5J-5072 (base 2500) - includes a 2027 booking date for the "per year" report
  (4,  '5J-5072', '2026-11-18 10:10:00', '13A', 'Economy',  2500.00, 'Paid',     'Confirmed'),
  (9,  '5J-5072', '2026-12-05 15:30:00', '13B', 'Business', 3750.00, 'Pending',  'Confirmed'),
  (3,  '5J-5072', '2027-01-03 11:00:00', '6C',  'Economy',  2500.00, 'Paid',     'Confirmed'),

  -- Z2-0208 (base 2400)
  (7,  'Z2-0208', '2026-12-10 09:00:00', '17A', 'Economy',  2400.00, 'Paid',     'Confirmed'),
  (8,  'Z2-0208', '2027-01-05 14:20:00', '1A',  'First',    4800.00, 'Paid',     'Confirmed'),
  (10, 'Z2-0208', '2027-01-08 20:00:00', '17B', 'Economy',  2400.00, 'Refunded', 'Cancelled'),
  
   -- PR-9818 (base 1900, capacity 10) - same route to use for the occupancy report
  (3, 'PR-9818', '2026-11-10 10:00:00', '1A', 'Economy',  1900.00, 'Paid',     'Confirmed'),  
  (4, 'PR-9818', '2026-11-12 11:30:00', '1B', 'Business', 2850.00, 'Paid',     'Confirmed'),
  (5, 'PR-9818', '2026-11-15 09:45:00', '1C', 'Economy',  1900.00, 'Pending',  'Confirmed'), 
  (6, 'PR-9818', '2026-11-20 16:20:00', '1D', 'First',    3800.00, 'Paid',     'Confirmed'), 
  (8, 'PR-9818', '2026-11-22 13:00:00', '2A', 'Economy',  1900.00, 'Refunded', 'Cancelled');
