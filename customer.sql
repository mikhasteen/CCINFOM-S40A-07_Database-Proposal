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
                                (0010, 'James', 'Mitch', 'Ongkingco', '+9295858543', '0KingKO@outlook.com', 'P0079845B', 'Filipino', '2006-10-4', 'Regular')
/*!40000 ALTER TABLE `CUSTOMER` ENABLE KEYS */;
UNLOCK TABLES;

