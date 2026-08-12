-- MySQL dump 10.13  Distrib 8.4.11, for Linux (x86_64)
--
-- Host: localhost    Database: fooddelivery
-- ------------------------------------------------------
-- Server version	8.4.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `restaurant_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (1,1,'Butter Chicken','Creamy Indian chicken curry',250.00),(2,1,'Paneer Tikka','Grilled cottage cheese',200.00),(3,1,'Veg Biryani','Fragrant vegetable rice',180.00),(4,2,'Margherita Pizza','Classic cheese pizza',299.00),(5,2,'Farmhouse Pizza','Fresh vegetable pizza',399.00),(6,2,'Garlic Bread','Crispy garlic bread',149.00),(7,3,'Classic Burger','Beef burger with cheese',199.00),(8,3,'Cheese Burger','Burger with extra cheese',249.00),(9,3,'French Fries','Crispy golden fries',99.00),(10,1,'Chicken Tikka','Tender grilled chicken pieces',280.00),(11,1,'Dal Tadka','Yellow lentils with Indian spices',150.00),(12,1,'Butter Naan','Soft naan with butter',60.00),(13,1,'Chicken Biryani','Aromatic basmati rice with chicken',300.00),(14,1,'Masala Dosa','Crispy dosa with potato filling',160.00),(15,1,'Gulab Jamun','Soft sweet dumplings in syrup',90.00),(16,2,'Pepperoni Pizza','Classic pepperoni and cheese',449.00),(17,2,'Paneer Pizza','Indian-style paneer pizza',399.00),(18,2,'Veggie Supreme','Loaded vegetable pizza',429.00),(19,2,'Chicken Pizza','Chicken with mozzarella cheese',499.00),(20,2,'Pasta Alfredo','Creamy white sauce pasta',299.00),(21,2,'Chocolate Brownie','Warm chocolate brownie',149.00),(22,3,'Chicken Burger','Grilled chicken burger',249.00),(23,3,'Double Cheese Burger','Double patty with extra cheese',349.00),(24,3,'Veggie Burger','Crispy vegetable patty',179.00),(25,3,'Chicken Nuggets','Crispy chicken nuggets',199.00),(26,3,'Loaded Fries','Fries with cheese and sauce',179.00),(27,3,'Chocolate Shake','Thick chocolate milkshake',159.00);
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `menu_item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `menu_item_id` (`menu_item_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,2,1,200.00),(2,1,3,1,180.00),(3,5,14,1,160.00),(4,4,14,1,160.00),(5,2,14,1,160.00),(6,5,12,1,60.00),(7,3,14,1,160.00),(8,5,11,1,150.00),(9,3,12,1,60.00),(10,3,11,1,150.00),(11,6,15,1,90.00),(12,9,15,1,90.00),(13,8,15,1,90.00),(14,7,15,1,90.00),(15,10,15,1,90.00),(16,9,14,1,160.00),(17,7,14,1,160.00),(18,6,14,1,160.00),(19,8,14,1,160.00),(20,10,14,1,160.00),(21,9,13,1,300.00),(22,10,13,1,300.00),(23,8,13,1,300.00),(24,7,13,1,300.00),(25,6,13,1,300.00),(26,9,3,1,180.00),(27,10,3,1,180.00),(28,6,3,1,180.00),(29,7,3,1,180.00),(30,8,3,1,180.00),(31,11,3,1,180.00),(32,12,24,1,179.00),(33,12,25,1,199.00),(34,13,24,1,179.00),(35,14,24,1,179.00),(36,13,25,1,199.00),(37,14,25,1,199.00),(38,15,24,1,179.00),(39,15,25,1,199.00),(40,16,1,1,250.00),(41,16,14,1,160.00),(42,17,20,1,299.00),(43,18,20,1,299.00),(44,18,19,1,499.00),(45,17,19,1,499.00),(46,19,1,1,250.00),(47,20,20,1,299.00),(48,22,20,1,299.00),(49,21,20,1,299.00),(50,23,20,1,299.00),(51,23,21,1,149.00),(52,22,21,1,149.00),(53,21,21,1,149.00),(54,20,21,1,149.00),(55,25,20,1,299.00),(56,24,20,1,299.00),(57,25,21,1,149.00),(58,24,21,1,149.00),(59,26,3,1,180.00),(60,26,15,1,90.00),(61,28,1,1,250.00),(62,27,1,1,250.00),(63,28,2,1,200.00),(64,27,2,1,200.00),(65,29,1,1,250.00),(66,29,2,1,200.00),(67,30,1,1,250.00),(68,30,2,1,200.00),(69,31,4,1,299.00),(70,31,6,1,149.00),(71,32,4,1,299.00),(72,32,5,1,399.00),(73,33,4,1,299.00),(74,33,5,1,399.00),(75,34,7,1,199.00),(76,35,7,1,199.00),(77,35,8,1,249.00),(78,36,7,1,199.00),(79,36,8,1,249.00),(80,37,9,1,99.00),(81,37,22,1,249.00),(82,38,27,1,159.00),(83,38,26,1,179.00),(84,38,25,1,199.00),(85,38,24,1,179.00),(86,38,23,1,349.00),(87,38,22,1,249.00),(88,39,26,1,179.00),(89,39,27,1,159.00),(90,40,23,1,349.00),(91,41,14,1,160.00),(92,42,1,2,250.00),(93,43,13,1,300.00),(94,44,26,1,179.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'PLACED',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,NULL,380.00,'PLACED','2026-08-07 12:38:54'),(2,NULL,160.00,'PLACED','2026-08-07 12:49:17'),(3,NULL,370.00,'PLACED','2026-08-07 12:49:17'),(4,NULL,160.00,'PLACED','2026-08-07 12:49:17'),(5,NULL,370.00,'PLACED','2026-08-07 12:49:17'),(6,NULL,730.00,'PLACED','2026-08-07 12:51:56'),(7,NULL,730.00,'PLACED','2026-08-07 12:51:56'),(8,NULL,730.00,'PLACED','2026-08-07 12:51:56'),(9,NULL,730.00,'PLACED','2026-08-07 12:51:56'),(10,NULL,730.00,'PLACED','2026-08-07 12:52:13'),(11,NULL,180.00,'PLACED','2026-08-08 07:16:59'),(12,NULL,378.00,'PLACED','2026-08-08 07:18:26'),(13,NULL,378.00,'PLACED','2026-08-08 07:18:46'),(14,NULL,378.00,'PLACED','2026-08-08 07:18:46'),(15,NULL,378.00,'PLACED','2026-08-08 07:19:18'),(16,NULL,410.00,'PLACED','2026-08-08 07:20:13'),(17,NULL,798.00,'PLACED','2026-08-08 07:23:39'),(18,NULL,798.00,'PLACED','2026-08-08 07:23:44'),(19,NULL,250.00,'PLACED','2026-08-08 07:25:29'),(20,NULL,448.00,'PLACED','2026-08-08 07:26:35'),(21,NULL,448.00,'PLACED','2026-08-08 07:26:35'),(22,NULL,448.00,'PLACED','2026-08-08 07:26:35'),(23,NULL,448.00,'PLACED','2026-08-08 07:26:41'),(24,NULL,448.00,'PLACED','2026-08-08 07:26:47'),(25,NULL,448.00,'PLACED','2026-08-08 07:26:47'),(26,NULL,270.00,'PLACED','2026-08-08 07:26:57'),(27,NULL,450.00,'PLACED','2026-08-08 07:27:12'),(28,NULL,450.00,'PLACED','2026-08-08 07:27:12'),(29,NULL,450.00,'PLACED','2026-08-08 07:28:34'),(30,NULL,450.00,'PLACED','2026-08-08 07:28:51'),(31,NULL,448.00,'PLACED','2026-08-08 07:28:56'),(32,NULL,698.00,'PLACED','2026-08-08 07:30:29'),(33,NULL,698.00,'PLACED','2026-08-08 07:32:00'),(34,NULL,199.00,'PLACED','2026-08-08 08:39:48'),(35,NULL,448.00,'PLACED','2026-08-08 08:40:17'),(36,NULL,448.00,'PLACED','2026-08-08 08:40:54'),(37,NULL,348.00,'PLACED','2026-08-08 08:53:43'),(38,NULL,1314.00,'PLACED','2026-08-08 09:15:24'),(39,NULL,338.00,'PLACED','2026-08-08 09:15:30'),(40,NULL,349.00,'PLACED','2026-08-08 10:19:38'),(41,NULL,160.00,'PLACED','2026-08-08 11:29:08'),(42,NULL,500.00,'PLACED','2026-08-08 12:15:33'),(43,NULL,300.00,'PLACED','2026-08-08 12:45:04'),(44,NULL,179.00,'PLACED','2026-08-08 14:18:31');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurants`
--

DROP TABLE IF EXISTS `restaurants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `cuisine` varchar(100) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `delivery_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurants`
--

LOCK TABLES `restaurants` WRITE;
/*!40000 ALTER TABLE `restaurants` DISABLE KEYS */;
INSERT INTO `restaurants` VALUES (1,'Spice Kitchen','Indian',4.5,'30-40 min'),(2,'Pizza Hub','Italian',4.3,'25-35 min'),(3,'Burger House','Fast Food',4.2,'20-30 min');
/*!40000 ALTER TABLE `restaurants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-08 15:14:34
