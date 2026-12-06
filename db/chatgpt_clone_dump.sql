-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: chatgpt_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL DEFAULT 'New Chat',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES (1,'what is a guinea pig?','2026-12-06 12:55:15'),(2,'where is norway?','2026-12-06 13:00:07');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `conversation_id` int NOT NULL,
  `role` enum('user','model') NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `conversation_id` (`conversation_id`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,1,'user','what is a guinea pig?','2026-12-06 12:55:17'),(2,1,'model','A guinea pig is a small type of rodent that belongs to the cavy family. Despite their name, they are not pigs, and they do not come from Guinea. They originated in the Andes mountains of South America.\n\nGuinea pigs are popular household pets. They are known for being gentle, friendly, and social animals that usually live for four to eight years. They communicate with a variety of squeaks and purrs, especially when they are excited or hungry.\n\nAs herbivores, guinea pigs eat a diet mostly made of hay, fresh vegetables, and specialized pellets. They also need a daily source of vitamin C because, like humans, their bodies cannot produce it naturally.','2026-12-06 12:55:17'),(3,1,'user','what is the best type of hay for a guinea pig?','2026-12-06 12:58:22'),(4,1,'model','The best type of hay for an adult guinea pig is timothy hay. It provides the ideal balance of fiber, protein, and calcium to keep their digestive and dental systems healthy. \n\nOther types of grass hays like orchard grass, meadow hay, and brome hay are also excellent choices. They are especially good if you have multiple pets or if your guinea pig gets tired of eating the same thing every day. \n\nAlfalfa hay should be avoided for adult guinea pigs because it is too high in calcium and calories, which can lead to bladder stones and obesity. However, alfalfa hay is great for young guinea pigs under six months old and pregnant females because they need extra nutrients to grow.','2026-12-06 12:58:22'),(5,1,'user','i have two females','2026-12-06 12:58:48'),(6,1,'model','Having two female guinea pigs is a wonderful choice. Females are often very social and generally get along much better than males, making pairs of sows a great option for pet owners.\n\nSince they are adults, you will want to keep them on timothy hay or another grass hay as their main food source. You can feed them unlimited amounts of it because they need constant access to hay to keep their digestive systems working properly and to wear down their continuously growing teeth.\n\nMake sure your enclosure is large enough for two guinea pigs so they have plenty of space to run around and their own areas to rest. A cage that is at least ten square feet is usually recommended for a pair of happy guinea pigs.','2026-12-06 12:58:48'),(7,1,'user','they are 4.5 years old','2026-12-06 12:59:15'),(8,1,'model','At four and a half years old, your guinea pigs are considered seniors. While many live to be five to seven years old, some can live even longer with proper care.\n\nBecause of their age, you should keep a close eye on their overall health and behavior. Check them regularly for any sudden weight loss, changes in mobility, or dental issues, as older guinea pigs are more prone to arthritis and other age-related conditions.\n\nYou might also want to ensure their cage is easy for them to navigate. Avoid tall ramps or multi-level cages if they have trouble climbing, and make sure their bedding is soft and comfortable to cushion their joints.','2026-12-06 12:59:15'),(9,1,'user','how many guinea pigs do i have','2026-12-06 12:59:41'),(10,1,'model','You have two guinea pigs.','2026-12-06 12:59:41'),(11,2,'user','where is norway?','2026-12-06 13:00:08'),(12,2,'model','Norway is located in northern Europe. It occupies the western and northern part of the Scandinavian Peninsula. \n\nIt shares long land borders with Sweden to the east, and with Finland and Russia to the northeast. \n\nTo the west and south, Norway has an extensive coastline along the Atlantic Ocean, featuring its famous deep coastal fjords, and is bordered by the Norwegian Sea, the North Sea, and the Barents Sea.','2026-12-06 13:00:08'),(13,2,'user','what is their national food?','2026-12-06 13:00:29'),(14,2,'model','Norway does not have a single official national dish, but many consider Fårikål to be the national food. It is a hearty mutton and cabbage stew cooked with whole black peppercorns and potatoes.\n\nAnother strong contender is smoked or cured salmon, known locally as laks and rakfisk, which are popular staples of the Norwegian diet.\n\nOn special occasions like Christmas, traditional dishes such as ribbe, which is seasoned pork belly, and pinnekjøtt, which is cured and dried lamb ribs, take center stage.\n\nBrown cheese, called brunost, is also a uniquely Norwegian food that is eaten daily, famous for its sweet, caramel-like flavor.','2026-12-06 13:00:29'),(15,1,'user','what cage size is best for two guinea pigs','2026-12-06 14:00:21'),(16,1,'model','For two guinea pigs, the best cage size is a minimum of ten point five square feet. A cage measuring thirty inches by fifty inches is a popular and great choice.\n\nBigger is always better when it comes to guinea pig cages. More space gives them room to run, play, and escape each other if they need some personal time, which keeps them happier and healthier.\n\nMany owners use DIY grid cages, often called C and C cages, because they are easy to expand and provide much more floor space than standard pet store cages.','2026-12-06 14:00:21');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 14:49:11
