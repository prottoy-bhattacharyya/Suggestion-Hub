-- MySQL dump 10.13  Distrib 9.7.4, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: suggestion_hub
-- ------------------------------------------------------
-- Server version	9.7.4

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '5a67b29d-da62-11f1-9c96-00155daf74c0:1-6660';

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add course',7,'add_course'),(26,'Can change course',7,'change_course'),(27,'Can delete course',7,'delete_course'),(28,'Can view course',7,'view_course'),(29,'Can add department',8,'add_department'),(30,'Can change department',8,'change_department'),(31,'Can delete department',8,'delete_department'),(32,'Can view department',8,'view_department'),(33,'Can add follow',9,'add_follow'),(34,'Can change follow',9,'change_follow'),(35,'Can delete follow',9,'delete_follow'),(36,'Can view follow',9,'view_follow'),(37,'Can add App user',10,'add_hubuser'),(38,'Can change App user',10,'change_hubuser'),(39,'Can delete App user',10,'delete_hubuser'),(40,'Can view App user',10,'view_hubuser'),(41,'Can add note',11,'add_note'),(42,'Can change note',11,'change_note'),(43,'Can delete note',11,'delete_note'),(44,'Can view note',11,'view_note'),(45,'Can add notification',12,'add_notification'),(46,'Can change notification',12,'change_notification'),(47,'Can delete notification',12,'delete_notification'),(48,'Can view notification',12,'view_notification'),(49,'Can add rating',13,'add_rating'),(50,'Can change rating',13,'change_rating'),(51,'Can delete rating',13,'delete_rating'),(52,'Can view rating',13,'view_rating'),(53,'Can add report',14,'add_report'),(54,'Can change report',14,'change_report'),(55,'Can delete report',14,'delete_report'),(56,'Can view report',14,'view_report'),(57,'Can add review',15,'add_review'),(58,'Can change review',15,'change_review'),(59,'Can delete review',15,'delete_review'),(60,'Can view review',15,'view_review'),(61,'Can add teacher course',16,'add_teachercourse'),(62,'Can change teacher course',16,'change_teachercourse'),(63,'Can delete teacher course',16,'delete_teachercourse'),(64,'Can view teacher course',16,'view_teachercourse'),(65,'Can add comment',17,'add_comment'),(66,'Can change comment',17,'change_comment'),(67,'Can delete comment',17,'delete_comment'),(68,'Can view comment',17,'view_comment'),(69,'Can add note daily view',20,'add_notedailyview'),(70,'Can change note daily view',20,'change_notedailyview'),(71,'Can delete note daily view',20,'delete_notedailyview'),(72,'Can view note daily view',20,'view_notedailyview'),(73,'Can add rank title',19,'add_ranktitle'),(74,'Can change rank title',19,'change_ranktitle'),(75,'Can delete rank title',19,'delete_ranktitle'),(76,'Can view rank title',19,'view_ranktitle'),(77,'Can add user ranking',18,'add_userranking'),(78,'Can change user ranking',18,'change_userranking'),(79,'Can delete user ranking',18,'delete_userranking'),(80,'Can view user ranking',18,'view_userranking'),(81,'Can add notes daily views',21,'add_notesdailyviews'),(82,'Can change notes daily views',21,'change_notesdailyviews'),(83,'Can delete notes daily views',21,'delete_notesdailyviews'),(84,'Can view notes daily views',21,'view_notesdailyviews');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1500000$7ebLjkN8gUlmaxKWJLGjyf$Ur64iuZps6fPTnFgOiZnFJK/09n0EZP9v47NUpsIZyc=','2026-11-25 05:00:47.819919',1,'admin','','','prottoy.bubt@gmail.com',1,1,'2026-11-07 04:52:44.780678'),(2,'pbkdf2_sha256$1500000$xrcdlWVTywNFDcgPDeKJzP$E66gREnNeJDvQLN6sbIEIuMdgDvxpkGhSSjv59QRYFc=','2026-11-07 17:03:55.200216',0,'prottoy','Prottoy','Vhattacharyya','prottoy379@gmail.com',1,1,'2026-11-07 16:56:12.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
INSERT INTO `auth_user_user_permissions` VALUES (1,2,41),(2,2,42),(3,2,43),(4,2,44),(5,2,49),(6,2,50),(7,2,51),(8,2,52),(9,2,53),(10,2,54),(11,2,55),(12,2,56),(13,2,57),(14,2,58),(15,2,59),(16,2,60);
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_comments_note` (`note_id`,`created_at`),
  KEY `fk_comments_user` (`user_id`),
  CONSTRAINT `fk_comments_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_comments_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,1,1,'Good pdf','2026-11-13 07:54:10'),(2,1,1,'line 3 equation is genius','2026-11-13 08:01:09'),(3,11,1,'good','2026-11-13 08:09:06'),(4,12,3,'good video','2026-11-13 08:44:54'),(5,12,1,'Nice','2026-11-13 09:39:33'),(6,12,7,'Got 5 stars','2026-11-13 09:40:43'),(8,5,7,'great helpe','2026-11-23 08:44:04');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `department_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_courses_code` (`code`),
  KEY `idx_courses_department` (`department_id`),
  CONSTRAINT `fk_courses_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'CSE-101','Basic Programing',1),(2,'CSE-102','Basic Programming Lab',1),(3,'EEE-101','Basic Electronics',2),(4,'EEE-102','Basic Electronics Lab',2),(26,'C081d2e8f67','Delete Test Course',64),(27,'C62fba88af2','Delete Test Course',65),(28,'Ca26171a607','Delete Test Course',66),(29,'C020882b333','Delete Test Course',67),(30,'Cb66f5609a8','Delete Test Course',68),(31,'C9aa4dca839','Delete Test Course',69),(32,'C175a76a03b','Delete Test Course',70),(33,'C9bf44b379d','Update Test Course',71),(34,'D9bf44b379d','Second Update Test Course',71),(55,'C111db7e483','Delete Test Course',82),(56,'Ca62958f69b','Delete Test Course',83),(57,'C39f4668937','Delete Test Course',84),(58,'C3b5120c4f3','Delete Test Course',85),(59,'C28266f0899','Delete Test Course',86),(60,'Cc8a00f649d','Delete Test Course',87),(61,'C1b2b6d261e','Delete Test Course',88),(62,'C49dadfb67a','Update Test Course',89),(63,'D49dadfb67a','Second Update Test Course',89),(64,'C9a6861df20','Update Test Course',90),(65,'D9a6861df20','Second Update Test Course',90),(66,'Cdd6c9b51e7','Update Test Course',91),(67,'Ddd6c9b51e7','Second Update Test Course',91),(68,'C9b72cc0b1a','Update Test Course',92),(69,'D9b72cc0b1a','Second Update Test Course',92),(70,'Cb42eb135e9','Update Test Course',93),(71,'Db42eb135e9','Second Update Test Course',93),(72,'C3e5ecae443','Update Test Course',94),(73,'D3e5ecae443','Second Update Test Course',94),(74,'Cb2bdb4a5be','Update Test Course',95),(75,'Db2bdb4a5be','Second Update Test Course',95),(76,'C84d555b7c5','Update Test Course',96),(77,'D84d555b7c5','Second Update Test Course',96),(78,'C10c29e5a34','Update Test Course',97),(79,'D10c29e5a34','Second Update Test Course',97),(80,'C5250079d30','Update Test Course',98),(81,'D5250079d30','Second Update Test Course',98),(82,'C434ad10797','Update Test Course',99),(83,'D434ad10797','Second Update Test Course',99),(84,'C6f5a6c72fb','Delete Test Course',100),(85,'C1c25922eb3','Delete Test Course',101),(86,'Cfa98427489','Delete Test Course',102),(87,'C6bad33c801','Delete Test Course',103),(88,'C15ffe3d7ec','Delete Test Course',104),(89,'C330752cc25','Delete Test Course',105),(90,'Ca4f9f70a75','Delete Test Course',106),(91,'C6badfc51b1','Update Test Course',107),(92,'D6badfc51b1','Second Update Test Course',107),(93,'C0918a02b09','Update Test Course',108),(94,'D0918a02b09','Second Update Test Course',108),(95,'Caff417d92f','Update Test Course',109),(96,'Daff417d92f','Second Update Test Course',109),(97,'C66e7cc7698','Update Test Course',110),(98,'D66e7cc7698','Second Update Test Course',110),(99,'C33f234ea4e','Update Test Course',111),(100,'D33f234ea4e','Second Update Test Course',111),(101,'Cfb5d953346','Update Test Course',112),(102,'Dfb5d953346','Second Update Test Course',112),(103,'Ce7ec8496c9','Update Test Course',113),(104,'De7ec8496c9','Second Update Test Course',113),(105,'Cf6ab7f6cbc','Update Test Course',114),(106,'Df6ab7f6cbc','Second Update Test Course',114),(107,'C3be78424c3','Update Test Course',115),(108,'D3be78424c3','Second Update Test Course',115),(109,'C9ecdd01035','Update Test Course',116),(110,'D9ecdd01035','Second Update Test Course',116),(111,'Cd3b7059f5e','Update Test Course',117),(112,'Dd3b7059f5e','Second Update Test Course',117),(113,'C8a9822c080','Delete Test Course',128),(114,'C94c6255452','Delete Test Course',129),(115,'C8cdcde9f88','Delete Test Course',130),(116,'C83ab1bed84','Delete Test Course',131),(117,'C159ab4125c','Delete Test Course',132),(118,'C7e4258b8ab','Delete Test Course',133),(119,'C0571b82d27','Delete Test Course',134),(120,'C1105653350','Update Test Course',135),(121,'D1105653350','Second Update Test Course',135),(122,'Cdd4695d518','Update Test Course',136),(123,'Ddd4695d518','Second Update Test Course',136),(124,'C5139e368b3','Update Test Course',137),(125,'D5139e368b3','Second Update Test Course',137),(126,'Cbc8cc50e3a','Update Test Course',138),(127,'Dbc8cc50e3a','Second Update Test Course',138),(128,'Cdb018967ef','Update Test Course',139),(129,'Ddb018967ef','Second Update Test Course',139),(130,'Cf99eefbb7f','Update Test Course',140),(131,'Df99eefbb7f','Second Update Test Course',140),(132,'C7eed35cce1','Update Test Course',141),(133,'D7eed35cce1','Second Update Test Course',141),(134,'C2f47fe046e','Update Test Course',142),(135,'D2f47fe046e','Second Update Test Course',142),(136,'Ccae9ef13c5','Update Test Course',143),(137,'Dcae9ef13c5','Second Update Test Course',143),(138,'Cc74173ba58','Update Test Course',144),(139,'Dc74173ba58','Second Update Test Course',144),(140,'C23738d92fb','Update Test Course',145),(141,'D23738d92fb','Second Update Test Course',145),(142,'C9e89b1c6a6','Delete Test Course',156),(143,'C097dd4822c','Delete Test Course',157),(144,'C108288afd3','Delete Test Course',158),(145,'C2bd15ac71f','Delete Test Course',159),(146,'Ccc1828dd5e','Delete Test Course',160),(147,'Cd26bfbc19c','Delete Test Course',161),(148,'C9d031c3aba','Delete Test Course',162),(149,'C148dc746ff','Update Test Course',163),(150,'D148dc746ff','Second Update Test Course',163),(151,'C0c4e92902e','Update Test Course',164),(152,'D0c4e92902e','Second Update Test Course',164),(153,'C665c80ac14','Update Test Course',165),(154,'D665c80ac14','Second Update Test Course',165),(155,'C1d02a5cb78','Update Test Course',166),(156,'D1d02a5cb78','Second Update Test Course',166),(157,'Ce51293eef3','Update Test Course',167),(158,'De51293eef3','Second Update Test Course',167),(159,'C5aa5c47697','Update Test Course',168),(160,'D5aa5c47697','Second Update Test Course',168),(161,'Cc6d57a500e','Update Test Course',169),(162,'Dc6d57a500e','Second Update Test Course',169),(163,'C0e4c3191d1','Update Test Course',170),(164,'D0e4c3191d1','Second Update Test Course',170),(165,'C48eceb228e','Update Test Course',171),(166,'D48eceb228e','Second Update Test Course',171),(167,'C980a05683a','Update Test Course',172),(168,'D980a05683a','Second Update Test Course',172),(169,'Cfd4f1bb884','Update Test Course',173),(170,'Dfd4f1bb884','Second Update Test Course',173),(171,'C26a1c3b358','Delete Test Course',184),(172,'C6ac17a7443','Delete Test Course',185),(173,'Cb474f3064c','Delete Test Course',186),(174,'Cce8ed33799','Delete Test Course',187),(175,'Cdb9940c468','Delete Test Course',188),(176,'Caab3b05485','Delete Test Course',189),(177,'C93008c1c85','Delete Test Course',190),(178,'C0802dc8c23','Update Test Course',191),(179,'D0802dc8c23','Second Update Test Course',191),(180,'Cc1e77fea69','Update Test Course',192),(181,'Dc1e77fea69','Second Update Test Course',192),(182,'C6bf647b44b','Update Test Course',193),(183,'D6bf647b44b','Second Update Test Course',193),(184,'Cb9d57b972a','Update Test Course',194),(185,'Db9d57b972a','Second Update Test Course',194),(186,'C2dd1f2f404','Update Test Course',195),(187,'D2dd1f2f404','Second Update Test Course',195),(188,'C91358edcb3','Update Test Course',196),(189,'D91358edcb3','Second Update Test Course',196),(190,'Ce0344a49a8','Update Test Course',197),(191,'De0344a49a8','Second Update Test Course',197),(192,'Cb5953d7cc2','Update Test Course',198),(193,'Db5953d7cc2','Second Update Test Course',198),(194,'C4a9775e382','Update Test Course',199),(195,'D4a9775e382','Second Update Test Course',199),(196,'C58e1407636','Update Test Course',200),(197,'D58e1407636','Second Update Test Course',200),(198,'Cc414ea97ce','Update Test Course',201),(199,'Dc414ea97ce','Second Update Test Course',201),(200,'Cea4413f115','Delete Test Course',212),(201,'C1dee4e1b65','Delete Test Course',213),(202,'Cc5242d41c8','Delete Test Course',214),(203,'C2264d4b4a6','Delete Test Course',215),(204,'C1465cba4d1','Delete Test Course',216),(205,'C8bf47f1918','Delete Test Course',217),(206,'Cd8f297faa0','Delete Test Course',218),(207,'C9d42811c26','Update Test Course',219),(208,'D9d42811c26','Second Update Test Course',219),(209,'C26cad54e38','Update Test Course',220),(210,'D26cad54e38','Second Update Test Course',220),(211,'C05e7d996f3','Update Test Course',221),(212,'D05e7d996f3','Second Update Test Course',221),(213,'C21eb3ba7a4','Update Test Course',222),(214,'D21eb3ba7a4','Second Update Test Course',222),(215,'C2158475edd','Update Test Course',223),(216,'D2158475edd','Second Update Test Course',223),(217,'C2e59e33734','Update Test Course',224),(218,'D2e59e33734','Second Update Test Course',224),(219,'C01c16a5ea5','Update Test Course',225),(220,'D01c16a5ea5','Second Update Test Course',225),(221,'C5fad2aa3b7','Update Test Course',226),(222,'D5fad2aa3b7','Second Update Test Course',226);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `code` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_departments_code` (`code`),
  UNIQUE KEY `uq_departments_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=227 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Computer Science and Engineering','CSE'),(2,'Electrical and Electronics Engineering','EEE'),(64,'Delete Dept 081d2e8f67','DD081d2e8f67'),(65,'Delete Dept 62fba88af2','DD62fba88af2'),(66,'Delete Dept a26171a607','DDa26171a607'),(67,'Delete Dept 020882b333','DD020882b333'),(68,'Delete Dept b66f5609a8','DDb66f5609a8'),(69,'Delete Dept 9aa4dca839','DD9aa4dca839'),(70,'Delete Dept 175a76a03b','DD175a76a03b'),(71,'Update Dept 9bf44b379d','UD9bf44b379d'),(82,'Delete Dept 111db7e483','DD111db7e483'),(83,'Delete Dept a62958f69b','DDa62958f69b'),(84,'Delete Dept 39f4668937','DD39f4668937'),(85,'Delete Dept 3b5120c4f3','DD3b5120c4f3'),(86,'Delete Dept 28266f0899','DD28266f0899'),(87,'Delete Dept c8a00f649d','DDc8a00f649d'),(88,'Delete Dept 1b2b6d261e','DD1b2b6d261e'),(89,'Update Dept 49dadfb67a','UD49dadfb67a'),(90,'Update Dept 9a6861df20','UD9a6861df20'),(91,'Update Dept dd6c9b51e7','UDdd6c9b51e7'),(92,'Update Dept 9b72cc0b1a','UD9b72cc0b1a'),(93,'Update Dept b42eb135e9','UDb42eb135e9'),(94,'Update Dept 3e5ecae443','UD3e5ecae443'),(95,'Update Dept b2bdb4a5be','UDb2bdb4a5be'),(96,'Update Dept 84d555b7c5','UD84d555b7c5'),(97,'Update Dept 10c29e5a34','UD10c29e5a34'),(98,'Update Dept 5250079d30','UD5250079d30'),(99,'Update Dept 434ad10797','UD434ad10797'),(100,'Delete Dept 6f5a6c72fb','DD6f5a6c72fb'),(101,'Delete Dept 1c25922eb3','DD1c25922eb3'),(102,'Delete Dept fa98427489','DDfa98427489'),(103,'Delete Dept 6bad33c801','DD6bad33c801'),(104,'Delete Dept 15ffe3d7ec','DD15ffe3d7ec'),(105,'Delete Dept 330752cc25','DD330752cc25'),(106,'Delete Dept a4f9f70a75','DDa4f9f70a75'),(107,'Update Dept 6badfc51b1','UD6badfc51b1'),(108,'Update Dept 0918a02b09','UD0918a02b09'),(109,'Update Dept aff417d92f','UDaff417d92f'),(110,'Update Dept 66e7cc7698','UD66e7cc7698'),(111,'Update Dept 33f234ea4e','UD33f234ea4e'),(112,'Update Dept fb5d953346','UDfb5d953346'),(113,'Update Dept e7ec8496c9','UDe7ec8496c9'),(114,'Update Dept f6ab7f6cbc','UDf6ab7f6cbc'),(115,'Update Dept 3be78424c3','UD3be78424c3'),(116,'Update Dept 9ecdd01035','UD9ecdd01035'),(117,'Update Dept d3b7059f5e','UDd3b7059f5e'),(128,'Delete Dept 8a9822c080','DD8a9822c080'),(129,'Delete Dept 94c6255452','DD94c6255452'),(130,'Delete Dept 8cdcde9f88','DD8cdcde9f88'),(131,'Delete Dept 83ab1bed84','DD83ab1bed84'),(132,'Delete Dept 159ab4125c','DD159ab4125c'),(133,'Delete Dept 7e4258b8ab','DD7e4258b8ab'),(134,'Delete Dept 0571b82d27','DD0571b82d27'),(135,'Update Dept 1105653350','UD1105653350'),(136,'Update Dept dd4695d518','UDdd4695d518'),(137,'Update Dept 5139e368b3','UD5139e368b3'),(138,'Update Dept bc8cc50e3a','UDbc8cc50e3a'),(139,'Update Dept db018967ef','UDdb018967ef'),(140,'Update Dept f99eefbb7f','UDf99eefbb7f'),(141,'Update Dept 7eed35cce1','UD7eed35cce1'),(142,'Update Dept 2f47fe046e','UD2f47fe046e'),(143,'Update Dept cae9ef13c5','UDcae9ef13c5'),(144,'Update Dept c74173ba58','UDc74173ba58'),(145,'Update Dept 23738d92fb','UD23738d92fb'),(156,'Delete Dept 9e89b1c6a6','DD9e89b1c6a6'),(157,'Delete Dept 097dd4822c','DD097dd4822c'),(158,'Delete Dept 108288afd3','DD108288afd3'),(159,'Delete Dept 2bd15ac71f','DD2bd15ac71f'),(160,'Delete Dept cc1828dd5e','DDcc1828dd5e'),(161,'Delete Dept d26bfbc19c','DDd26bfbc19c'),(162,'Delete Dept 9d031c3aba','DD9d031c3aba'),(163,'Update Dept 148dc746ff','UD148dc746ff'),(164,'Update Dept 0c4e92902e','UD0c4e92902e'),(165,'Update Dept 665c80ac14','UD665c80ac14'),(166,'Update Dept 1d02a5cb78','UD1d02a5cb78'),(167,'Update Dept e51293eef3','UDe51293eef3'),(168,'Update Dept 5aa5c47697','UD5aa5c47697'),(169,'Update Dept c6d57a500e','UDc6d57a500e'),(170,'Update Dept 0e4c3191d1','UD0e4c3191d1'),(171,'Update Dept 48eceb228e','UD48eceb228e'),(172,'Update Dept 980a05683a','UD980a05683a'),(173,'Update Dept fd4f1bb884','UDfd4f1bb884'),(184,'Delete Dept 26a1c3b358','DD26a1c3b358'),(185,'Delete Dept 6ac17a7443','DD6ac17a7443'),(186,'Delete Dept b474f3064c','DDb474f3064c'),(187,'Delete Dept ce8ed33799','DDce8ed33799'),(188,'Delete Dept db9940c468','DDdb9940c468'),(189,'Delete Dept aab3b05485','DDaab3b05485'),(190,'Delete Dept 93008c1c85','DD93008c1c85'),(191,'Update Dept 0802dc8c23','UD0802dc8c23'),(192,'Update Dept c1e77fea69','UDc1e77fea69'),(193,'Update Dept 6bf647b44b','UD6bf647b44b'),(194,'Update Dept b9d57b972a','UDb9d57b972a'),(195,'Update Dept 2dd1f2f404','UD2dd1f2f404'),(196,'Update Dept 91358edcb3','UD91358edcb3'),(197,'Update Dept e0344a49a8','UDe0344a49a8'),(198,'Update Dept b5953d7cc2','UDb5953d7cc2'),(199,'Update Dept 4a9775e382','UD4a9775e382'),(200,'Update Dept 58e1407636','UD58e1407636'),(201,'Update Dept c414ea97ce','UDc414ea97ce'),(212,'Delete Dept ea4413f115','DDea4413f115'),(213,'Delete Dept 1dee4e1b65','DD1dee4e1b65'),(214,'Delete Dept c5242d41c8','DDc5242d41c8'),(215,'Delete Dept 2264d4b4a6','DD2264d4b4a6'),(216,'Delete Dept 1465cba4d1','DD1465cba4d1'),(217,'Delete Dept 8bf47f1918','DD8bf47f1918'),(218,'Delete Dept d8f297faa0','DDd8f297faa0'),(219,'Update Dept 9d42811c26','UD9d42811c26'),(220,'Update Dept 26cad54e38','UD26cad54e38'),(221,'Update Dept 05e7d996f3','UD05e7d996f3'),(222,'Update Dept 21eb3ba7a4','UD21eb3ba7a4'),(223,'Update Dept 2158475edd','UD2158475edd'),(224,'Update Dept 2e59e33734','UD2e59e33734'),(225,'Update Dept 01c16a5ea5','UD01c16a5ea5'),(226,'Update Dept 5fad2aa3b7','UD5fad2aa3b7');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=241 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-11-07 05:26:57.187451','1','Department object (1)',1,'[{\"added\": {}}]',8,1),(2,'2026-11-07 05:27:14.835127','1','Department object (1)',2,'[]',8,1),(3,'2026-11-07 05:46:29.583280','1','Department object (1)',2,'[]',8,1),(4,'2026-11-07 05:47:32.049110','1','Course object (1)',1,'[{\"added\": {}}]',7,1),(5,'2026-11-07 05:51:48.217215','1','HubUser object (1)',2,'[{\"changed\": {\"fields\": [\"Password\"]}}]',10,1),(6,'2026-11-07 06:03:19.810481','1','Note object (1)',2,'[{\"changed\": {\"fields\": [\"Review status\", \"Approved at\"]}}]',11,1),(7,'2026-11-07 09:22:46.021426','2','Bubt-Assignment-Cover-page (CSE-101)',2,'[{\"changed\": {\"fields\": [\"Review status\", \"Approved at\"]}}]',11,1),(8,'2026-11-07 09:26:18.596806','2','Bubt-Assignment-Cover-page (CSE-101)',2,'[{\"changed\": {\"fields\": [\"Review status\"]}}]',11,1),(9,'2026-11-07 09:27:04.031629','2','Bubt-Assignment-Cover-page (CSE-101)',2,'[{\"changed\": {\"fields\": [\"Review status\"]}}]',11,1),(10,'2026-11-07 09:27:35.965307','1','Report object (1)',2,'[{\"changed\": {\"fields\": [\"Status\"]}}]',14,1),(11,'2026-11-07 09:47:05.288770','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\", \"Created at\"]}}]',10,1),(12,'2026-11-07 09:47:17.861033','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(13,'2026-11-07 09:47:39.050663','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(14,'2026-11-07 10:01:03.818913','1','TeacherCourse object (1)',1,'[{\"added\": {}}]',16,1),(15,'2026-11-07 10:03:22.975278','2','CSE-102 - Basic Programming Lab',1,'[{\"added\": {}}]',7,1),(16,'2026-11-07 10:03:28.019011','2','TeacherCourse object (2)',1,'[{\"added\": {}}]',16,1),(17,'2026-11-07 10:09:21.467641','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(18,'2026-11-07 10:11:39.907507','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(19,'2026-11-07 10:11:52.957754','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[]',10,1),(20,'2026-11-07 10:32:57.282484','1','Prottoy Vhattacharyya (prottoyvhattacharyya@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is active\"]}}]',10,1),(21,'2026-11-07 10:33:12.812504','1','Prottoy Vhattacharyya (prottoyvhattacharyya@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is active\"]}}]',10,1),(22,'2026-11-07 10:33:43.418360','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(23,'2026-11-07 10:34:06.048059','3','Ashiqur Rahman (ashiqashiqur@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(24,'2026-11-07 15:32:34.580535','2','EEE',1,'[{\"added\": {}}]',8,1),(25,'2026-11-07 15:34:28.601400','3','EEE-101 - Basic Electronics',1,'[{\"added\": {}}]',7,1),(26,'2026-11-07 15:35:32.287211','4','EEE-102 - Basic Electronics Lab',1,'[{\"added\": {}}]',7,1),(27,'2026-11-07 15:51:31.813816','1','Prottoy Vhattacharyya (prottoyvhattacharyya@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is active\"]}}]',10,1),(28,'2026-11-07 15:51:56.058509','1','Prottoy Vhattacharyya (prottoyvhattacharyya@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is active\"]}}]',10,1),(29,'2026-11-07 16:56:12.129807','2','prottoy',1,'[{\"added\": {}}]',4,1),(30,'2026-11-07 17:00:47.704376','2','prottoy',2,'[{\"changed\": {\"fields\": [\"First name\", \"Last name\", \"Email address\", \"User permissions\", \"Last login\"]}}]',4,1),(31,'2026-11-07 17:02:55.136702','2','prottoy',2,'[{\"changed\": {\"fields\": [\"password\"]}}]',4,1),(32,'2026-11-07 17:03:09.350984','2','prottoy',2,'[]',4,1),(33,'2026-11-07 17:03:38.980063','2','prottoy',2,'[{\"changed\": {\"fields\": [\"Staff status\"]}}]',4,1),(34,'2026-11-08 07:57:25.858165','1','TeacherCourse object (1)',3,'',16,1),(35,'2026-11-08 07:57:48.040205','3','TeacherCourse object (3)',1,'[{\"added\": {}}]',16,1),(36,'2026-11-08 08:16:48.220322','1','Review object (1)',1,'[{\"added\": {}}]',15,1),(37,'2026-11-08 11:19:10.452553','1','Prottoy\'s CV (CSE-101)',2,'[{\"changed\": {\"fields\": [\"Review status\"]}}]',11,1),(38,'2026-11-08 11:19:44.619472','2','Review object (2)',1,'[{\"added\": {}}]',15,1),(39,'2026-11-08 14:47:23.276873','1','Review object (1)',2,'[]',15,1),(40,'2026-11-08 14:47:55.261952','1','Review object (1)',2,'[{\"changed\": {\"fields\": [\"Decision\"]}}]',15,1),(41,'2026-11-08 14:48:26.596474','1','Review object (1)',2,'[]',15,1),(42,'2026-11-08 14:51:39.662773','3','Review object (3)',1,'[{\"added\": {}}]',15,1),(43,'2026-11-08 18:06:19.884016','3','Review object (3)',3,'',15,1),(44,'2026-11-08 18:06:19.884064','2','Review object (2)',3,'',15,1),(45,'2026-11-08 18:06:19.884081','1','Review object (1)',3,'',15,1),(46,'2026-11-08 18:07:03.638190','4','Review object (4)',1,'[{\"added\": {}}]',15,1),(47,'2026-11-08 18:07:45.245375','4','Review object (4)',2,'[{\"changed\": {\"fields\": [\"Decision\", \"Comment\"]}}]',15,1),(48,'2026-11-08 18:43:48.361054','5','Review object (5)',1,'[{\"added\": {}}]',15,1),(49,'2026-11-08 18:56:39.423195','6','Review object (6)',1,'[{\"added\": {}}]',15,1),(50,'2026-11-09 07:28:33.774638','6','Review object (6)',3,'',15,1),(51,'2026-11-09 07:28:33.774673','4','Review object (4)',3,'',15,1),(52,'2026-11-09 08:01:59.606556','7','Review object (7)',1,'[{\"added\": {}}]',15,1),(53,'2026-11-09 08:02:18.766207','8','Review object (8)',1,'[{\"added\": {}}]',15,1),(54,'2026-11-09 08:14:57.418635','8','Review object (8)',3,'',15,1),(55,'2026-11-09 08:15:32.124016','7','Review object (7)',3,'',15,1),(56,'2026-11-09 08:15:32.124045','5','Review object (5)',3,'',15,1),(57,'2026-11-10 08:52:45.790669','12','Review object (12)',2,'[{\"changed\": {\"fields\": [\"Decision\", \"Comment\", \"Created at\"]}}]',15,1),(58,'2026-11-10 08:53:27.719105','12','Review object (12)',2,'[{\"changed\": {\"fields\": [\"Decision\", \"Comment\", \"Created at\"]}}]',15,1),(59,'2026-11-12 23:33:15.686393','10','Meghdol (CSE-101)',3,'',11,1),(60,'2026-11-13 09:22:52.986549','7','Sanjid hossaiin Joy (joy@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(61,'2026-11-13 09:23:38.988770','4','TeacherCourse object (4)',1,'[{\"added\": {}}]',16,1),(62,'2026-11-13 09:23:46.613866','5','TeacherCourse object (5)',1,'[{\"added\": {}}]',16,1),(63,'2026-11-13 09:43:03.088754','12','Meghdol (CSE-102)',2,'[{\"changed\": {\"fields\": [\"Section\"]}}]',11,1),(64,'2026-11-23 01:13:28.209282','1','user 1: 62 (Legendary Grandmaster)',2,'[{\"changed\": {\"fields\": [\"Rank title\"]}}]',18,1),(65,'2026-11-23 01:13:48.312659','1','user 1: 62 (Pupil)',2,'[{\"changed\": {\"fields\": [\"Rank title\"]}}]',18,1),(66,'2026-11-23 02:38:06.734680','1','Prottoy Vhattacharyya (prottoyvhattacharyya@gmail.com)',2,'[{\"changed\": {\"fields\": [\"Is verified\"]}}]',10,1),(67,'2026-11-25 02:10:40.863625','25','Cd946dec1b3 - Delete Test Course',3,'',7,1),(68,'2026-11-25 02:10:40.863667','24','C38a3c69b51 - Delete Test Course',3,'',7,1),(69,'2026-11-25 02:10:40.863680','23','C9f1bd920cb - Delete Test Course',3,'',7,1),(70,'2026-11-25 02:10:40.863692','22','C02eb4bb3b8 - Delete Test Course',3,'',7,1),(71,'2026-11-25 02:10:40.863702','21','Cafeed8fb5b - Delete Test Course',3,'',7,1),(72,'2026-11-25 02:10:40.863713','20','C1ab031952d - Delete Test Course',3,'',7,1),(73,'2026-11-25 02:10:40.863724','19','Cfe34cb210b - Delete Test Course',3,'',7,1),(74,'2026-11-25 02:10:40.863734','18','C3d8b5db8df - Delete Test Course',3,'',7,1),(75,'2026-11-25 02:10:40.863742','17','Cf4a0c6172d - Delete Test Course',3,'',7,1),(76,'2026-11-25 02:10:40.863751','16','C9cd1fcb83d - Delete Test Course',3,'',7,1),(77,'2026-11-25 02:10:40.863757','15','C0756859013 - Delete Test Course',3,'',7,1),(78,'2026-11-25 02:10:40.863764','14','Cb462b6f834 - Delete Test Course',3,'',7,1),(79,'2026-11-25 02:10:40.863771','13','C699fac3e42 - Delete Test Course',3,'',7,1),(80,'2026-11-25 02:10:40.863777','12','C5a94c93d2a - Delete Test Course',3,'',7,1),(81,'2026-11-25 02:10:40.863783','11','C8dbf399e3b - Delete Test Course',3,'',7,1),(82,'2026-11-25 02:10:40.863793','10','Cff75827584 - Delete Test Course',3,'',7,1),(83,'2026-11-25 02:10:40.863799','9','C3737abb3fc - Delete Test Course',3,'',7,1),(84,'2026-11-25 02:10:40.863805','8','C84789e7788 - Delete Test Course',3,'',7,1),(85,'2026-11-25 02:10:40.863812','7','C5598efa524 - Delete Test Course',3,'',7,1),(86,'2026-11-25 02:10:40.863819','6','C87977966d1 - Delete Test Course',3,'',7,1),(87,'2026-11-25 02:10:40.863825','5','C7057644de3 - Delete Test Course',3,'',7,1),(88,'2026-11-25 02:11:07.867295','63','DDd946dec1b3',3,'',8,1),(89,'2026-11-25 02:11:07.867324','62','DD38a3c69b51',3,'',8,1),(90,'2026-11-25 02:11:07.867333','61','DD9f1bd920cb',3,'',8,1),(91,'2026-11-25 02:11:07.867340','60','DD02eb4bb3b8',3,'',8,1),(92,'2026-11-25 02:11:07.867346','59','DDafeed8fb5b',3,'',8,1),(93,'2026-11-25 02:11:07.867354','58','DD1ab031952d',3,'',8,1),(94,'2026-11-25 02:11:07.867361','57','DDfe34cb210b',3,'',8,1),(95,'2026-11-25 02:11:07.867368','46','DD3d8b5db8df',3,'',8,1),(96,'2026-11-25 02:11:07.867375','45','DDf4a0c6172d',3,'',8,1),(97,'2026-11-25 02:11:07.867381','44','DD9cd1fcb83d',3,'',8,1),(98,'2026-11-25 02:11:07.867387','43','DD0756859013',3,'',8,1),(99,'2026-11-25 02:11:07.867394','42','DDb462b6f834',3,'',8,1),(100,'2026-11-25 02:11:07.867400','41','DD699fac3e42',3,'',8,1),(101,'2026-11-25 02:11:07.867406','40','DD5a94c93d2a',3,'',8,1),(102,'2026-11-25 02:11:07.867412','39','DD8dbf399e3b',3,'',8,1),(103,'2026-11-25 02:11:07.867419','38','DDff75827584',3,'',8,1),(104,'2026-11-25 02:11:07.867426','37','DD3737abb3fc',3,'',8,1),(105,'2026-11-25 02:11:07.867432','36','DD84789e7788',3,'',8,1),(106,'2026-11-25 02:11:07.867439','35','DD5598efa524',3,'',8,1),(107,'2026-11-25 02:11:07.867445','34','DD87977966d1',3,'',8,1),(108,'2026-11-25 02:11:07.867451','33','DD7057644de3',3,'',8,1),(109,'2026-11-25 02:11:53.827441','63','DDd946dec1b3',3,'',8,1),(110,'2026-11-25 02:12:04.749814','25','Cd946dec1b3 - Delete Test Course',3,'',7,1),(111,'2026-11-25 02:12:19.991263','165','Delete Test Note d946dec1b3 (Cd946dec1b3)',3,'',11,1),(112,'2026-11-25 02:12:52.466779','164','Delete Test Note 38a3c69b51 (C38a3c69b51)',3,'',11,1),(113,'2026-11-25 02:12:52.466799','163','Delete Test Note 5e3f2adf (C9f1bd920cb)',3,'',11,1),(114,'2026-11-25 02:12:52.466807','160','Delete Test Note afeed8fb5b (Cafeed8fb5b)',3,'',11,1),(115,'2026-11-25 02:12:52.466816','159','Delete Test Note 1ab031952d (C1ab031952d)',3,'',11,1),(116,'2026-11-25 02:12:52.466827','157','Delete Test Note fe34cb210b (Cfe34cb210b)',3,'',11,1),(117,'2026-11-25 02:12:52.466838','128','Delete Test Note 3d8b5db8df (C3d8b5db8df)',3,'',11,1),(118,'2026-11-25 02:12:52.466844','127','Delete Test Note f4a0c6172d (Cf4a0c6172d)',3,'',11,1),(119,'2026-11-25 02:12:52.466851','126','Delete Test Note b36d6f89 (C9cd1fcb83d)',3,'',11,1),(120,'2026-11-25 02:12:52.466858','123','Delete Test Note b462b6f834 (Cb462b6f834)',3,'',11,1),(121,'2026-11-25 02:12:52.466865','122','Delete Test Note 699fac3e42 (C699fac3e42)',3,'',11,1),(122,'2026-11-25 02:12:52.466871','120','Delete Test Note 5a94c93d2a (C5a94c93d2a)',3,'',11,1),(123,'2026-11-25 02:12:52.466877','119','Delete Test Note 8dbf399e3b (C8dbf399e3b)',3,'',11,1),(124,'2026-11-25 02:12:52.466884','118','Delete Test Note ff75827584 (Cff75827584)',3,'',11,1),(125,'2026-11-25 02:12:52.466890','117','Delete Test Note 2388143d (C3737abb3fc)',3,'',11,1),(126,'2026-11-25 02:12:52.466897','114','Delete Test Note 5598efa524 (C5598efa524)',3,'',11,1),(127,'2026-11-25 02:12:52.466904','113','Delete Test Note 87977966d1 (C87977966d1)',3,'',11,1),(128,'2026-11-25 02:12:52.466910','111','Delete Test Note 7057644de3 (C7057644de3)',3,'',11,1),(129,'2026-11-25 02:13:18.470186','25','Cd946dec1b3 - Delete Test Course',3,'',7,1),(130,'2026-11-25 02:13:18.470208','24','C38a3c69b51 - Delete Test Course',3,'',7,1),(131,'2026-11-25 02:13:18.470216','23','C9f1bd920cb - Delete Test Course',3,'',7,1),(132,'2026-11-25 02:13:18.470224','22','C02eb4bb3b8 - Delete Test Course',3,'',7,1),(133,'2026-11-25 02:13:18.470230','21','Cafeed8fb5b - Delete Test Course',3,'',7,1),(134,'2026-11-25 02:13:18.470237','20','C1ab031952d - Delete Test Course',3,'',7,1),(135,'2026-11-25 02:13:18.470243','19','Cfe34cb210b - Delete Test Course',3,'',7,1),(136,'2026-11-25 02:13:18.470249','18','C3d8b5db8df - Delete Test Course',3,'',7,1),(137,'2026-11-25 02:13:18.470256','17','Cf4a0c6172d - Delete Test Course',3,'',7,1),(138,'2026-11-25 02:13:18.470264','16','C9cd1fcb83d - Delete Test Course',3,'',7,1),(139,'2026-11-25 02:13:18.470270','15','C0756859013 - Delete Test Course',3,'',7,1),(140,'2026-11-25 02:13:18.470277','14','Cb462b6f834 - Delete Test Course',3,'',7,1),(141,'2026-11-25 02:13:18.470284','13','C699fac3e42 - Delete Test Course',3,'',7,1),(142,'2026-11-25 02:13:18.470290','12','C5a94c93d2a - Delete Test Course',3,'',7,1),(143,'2026-11-25 02:13:18.470296','11','C8dbf399e3b - Delete Test Course',3,'',7,1),(144,'2026-11-25 02:13:18.470302','10','Cff75827584 - Delete Test Course',3,'',7,1),(145,'2026-11-25 02:13:18.470309','9','C3737abb3fc - Delete Test Course',3,'',7,1),(146,'2026-11-25 02:13:18.470332','8','C84789e7788 - Delete Test Course',3,'',7,1),(147,'2026-11-25 02:13:18.470340','7','C5598efa524 - Delete Test Course',3,'',7,1),(148,'2026-11-25 02:13:18.470347','6','C87977966d1 - Delete Test Course',3,'',7,1),(149,'2026-11-25 02:13:18.470353','5','C7057644de3 - Delete Test Course',3,'',7,1),(150,'2026-11-25 02:13:29.532851','63','DDd946dec1b3',3,'',8,1),(151,'2026-11-25 02:13:29.532891','62','DD38a3c69b51',3,'',8,1),(152,'2026-11-25 02:13:29.532906','61','DD9f1bd920cb',3,'',8,1),(153,'2026-11-25 02:13:29.532917','60','DD02eb4bb3b8',3,'',8,1),(154,'2026-11-25 02:13:29.532928','59','DDafeed8fb5b',3,'',8,1),(155,'2026-11-25 02:13:29.532939','58','DD1ab031952d',3,'',8,1),(156,'2026-11-25 02:13:29.532950','57','DDfe34cb210b',3,'',8,1),(157,'2026-11-25 02:13:29.532961','46','DD3d8b5db8df',3,'',8,1),(158,'2026-11-25 02:13:29.532973','45','DDf4a0c6172d',3,'',8,1),(159,'2026-11-25 02:13:29.532984','44','DD9cd1fcb83d',3,'',8,1),(160,'2026-11-25 02:13:29.532994','43','DD0756859013',3,'',8,1),(161,'2026-11-25 02:13:29.533004','42','DDb462b6f834',3,'',8,1),(162,'2026-11-25 02:13:29.533017','41','DD699fac3e42',3,'',8,1),(163,'2026-11-25 02:13:29.533028','40','DD5a94c93d2a',3,'',8,1),(164,'2026-11-25 02:13:29.533038','39','DD8dbf399e3b',3,'',8,1),(165,'2026-11-25 02:13:29.533049','38','DDff75827584',3,'',8,1),(166,'2026-11-25 02:13:29.533059','37','DD3737abb3fc',3,'',8,1),(167,'2026-11-25 02:13:29.533070','36','DD84789e7788',3,'',8,1),(168,'2026-11-25 02:13:29.533082','35','DD5598efa524',3,'',8,1),(169,'2026-11-25 02:13:29.533094','34','DD87977966d1',3,'',8,1),(170,'2026-11-25 02:13:29.533112','33','DD7057644de3',3,'',8,1),(171,'2026-11-25 02:16:45.222786','90','Delete Test teacher (teacher-d946dec1b3@example.test)',3,'',10,1),(172,'2026-11-25 02:16:45.222810','89','Delete Test other (other-d946dec1b3@example.test)',3,'',10,1),(173,'2026-11-25 02:16:45.222818','88','Delete Test owner (owner-d946dec1b3@example.test)',3,'',10,1),(174,'2026-11-25 02:16:45.222826','87','Delete Test teacher (teacher-38a3c69b51@example.test)',3,'',10,1),(175,'2026-11-25 02:16:45.222833','86','Delete Test other (other-38a3c69b51@example.test)',3,'',10,1),(176,'2026-11-25 02:16:45.222840','85','Delete Test owner (owner-38a3c69b51@example.test)',3,'',10,1),(177,'2026-11-25 02:16:45.222847','84','Delete Test teacher (teacher-9f1bd920cb@example.test)',3,'',10,1),(178,'2026-11-25 02:16:45.222854','83','Delete Test other (other-9f1bd920cb@example.test)',3,'',10,1),(179,'2026-11-25 02:16:45.222860','82','Delete Test owner (owner-9f1bd920cb@example.test)',3,'',10,1),(180,'2026-11-25 02:16:45.222867','81','Delete Test teacher (teacher-02eb4bb3b8@example.test)',3,'',10,1),(181,'2026-11-25 02:16:45.222874','80','Delete Test other (other-02eb4bb3b8@example.test)',3,'',10,1),(182,'2026-11-25 02:16:45.222881','79','Delete Test owner (owner-02eb4bb3b8@example.test)',3,'',10,1),(183,'2026-11-25 02:16:45.222887','78','Delete Test teacher (teacher-afeed8fb5b@example.test)',3,'',10,1),(184,'2026-11-25 02:16:45.222894','77','Delete Test other (other-afeed8fb5b@example.test)',3,'',10,1),(185,'2026-11-25 02:16:45.222900','76','Delete Test owner (owner-afeed8fb5b@example.test)',3,'',10,1),(186,'2026-11-25 02:16:45.222907','75','Delete Test teacher (teacher-1ab031952d@example.test)',3,'',10,1),(187,'2026-11-25 02:16:45.222914','74','Delete Test other (other-1ab031952d@example.test)',3,'',10,1),(188,'2026-11-25 02:16:45.222921','73','Delete Test owner (owner-1ab031952d@example.test)',3,'',10,1),(189,'2026-11-25 02:16:45.222928','72','Delete Test teacher (teacher-fe34cb210b@example.test)',3,'',10,1),(190,'2026-11-25 02:16:45.222934','71','Delete Test other (other-fe34cb210b@example.test)',3,'',10,1),(191,'2026-11-25 02:16:45.222941','70','Delete Test owner (owner-fe34cb210b@example.test)',3,'',10,1),(192,'2026-11-25 02:16:45.222948','64','Delete Test teacher (teacher-3d8b5db8df@example.test)',3,'',10,1),(193,'2026-11-25 02:16:45.222954','63','Delete Test other (other-3d8b5db8df@example.test)',3,'',10,1),(194,'2026-11-25 02:16:45.222961','62','Delete Test owner (owner-3d8b5db8df@example.test)',3,'',10,1),(195,'2026-11-25 02:16:45.222967','61','Delete Test teacher (teacher-f4a0c6172d@example.test)',3,'',10,1),(196,'2026-11-25 02:16:45.222974','60','Delete Test other (other-f4a0c6172d@example.test)',3,'',10,1),(197,'2026-11-25 02:16:45.222981','59','Delete Test owner (owner-f4a0c6172d@example.test)',3,'',10,1),(198,'2026-11-25 02:16:45.222988','58','Delete Test teacher (teacher-9cd1fcb83d@example.test)',3,'',10,1),(199,'2026-11-25 02:16:45.222995','57','Delete Test other (other-9cd1fcb83d@example.test)',3,'',10,1),(200,'2026-11-25 02:16:45.223001','56','Delete Test owner (owner-9cd1fcb83d@example.test)',3,'',10,1),(201,'2026-11-25 02:16:45.223008','55','Delete Test teacher (teacher-0756859013@example.test)',3,'',10,1),(202,'2026-11-25 02:16:45.223014','54','Delete Test other (other-0756859013@example.test)',3,'',10,1),(203,'2026-11-25 02:16:45.223021','53','Delete Test owner (owner-0756859013@example.test)',3,'',10,1),(204,'2026-11-25 02:16:45.223027','52','Delete Test teacher (teacher-b462b6f834@example.test)',3,'',10,1),(205,'2026-11-25 02:16:45.223033','51','Delete Test other (other-b462b6f834@example.test)',3,'',10,1),(206,'2026-11-25 02:16:45.223040','50','Delete Test owner (owner-b462b6f834@example.test)',3,'',10,1),(207,'2026-11-25 02:16:45.223047','49','Delete Test teacher (teacher-699fac3e42@example.test)',3,'',10,1),(208,'2026-11-25 02:16:45.223054','48','Delete Test other (other-699fac3e42@example.test)',3,'',10,1),(209,'2026-11-25 02:16:45.223061','47','Delete Test owner (owner-699fac3e42@example.test)',3,'',10,1),(210,'2026-11-25 02:16:45.223068','46','Delete Test teacher (teacher-5a94c93d2a@example.test)',3,'',10,1),(211,'2026-11-25 02:16:45.223075','45','Delete Test other (other-5a94c93d2a@example.test)',3,'',10,1),(212,'2026-11-25 02:16:45.223081','44','Delete Test owner (owner-5a94c93d2a@example.test)',3,'',10,1),(213,'2026-11-25 02:16:45.223089','43','Delete Test teacher (teacher-8dbf399e3b@example.test)',3,'',10,1),(214,'2026-11-25 02:16:45.223095','42','Delete Test other (other-8dbf399e3b@example.test)',3,'',10,1),(215,'2026-11-25 02:16:45.223102','41','Delete Test owner (owner-8dbf399e3b@example.test)',3,'',10,1),(216,'2026-11-25 02:16:45.223108','40','Delete Test teacher (teacher-ff75827584@example.test)',3,'',10,1),(217,'2026-11-25 02:16:45.223114','39','Delete Test other (other-ff75827584@example.test)',3,'',10,1),(218,'2026-11-25 02:16:45.223120','38','Delete Test owner (owner-ff75827584@example.test)',3,'',10,1),(219,'2026-11-25 02:16:45.223126','37','Delete Test teacher (teacher-3737abb3fc@example.test)',3,'',10,1),(220,'2026-11-25 02:16:45.223133','36','Delete Test other (other-3737abb3fc@example.test)',3,'',10,1),(221,'2026-11-25 02:16:45.223140','35','Delete Test owner (owner-3737abb3fc@example.test)',3,'',10,1),(222,'2026-11-25 02:16:45.223146','34','Delete Test teacher (teacher-84789e7788@example.test)',3,'',10,1),(223,'2026-11-25 02:16:45.223153','33','Delete Test other (other-84789e7788@example.test)',3,'',10,1),(224,'2026-11-25 02:16:45.223159','32','Delete Test owner (owner-84789e7788@example.test)',3,'',10,1),(225,'2026-11-25 02:16:45.223166','31','Delete Test teacher (teacher-5598efa524@example.test)',3,'',10,1),(226,'2026-11-25 02:16:45.223173','30','Delete Test other (other-5598efa524@example.test)',3,'',10,1),(227,'2026-11-25 02:16:45.223179','29','Delete Test owner (owner-5598efa524@example.test)',3,'',10,1),(228,'2026-11-25 02:16:45.223185','28','Delete Test teacher (teacher-87977966d1@example.test)',3,'',10,1),(229,'2026-11-25 02:16:45.223192','27','Delete Test other (other-87977966d1@example.test)',3,'',10,1),(230,'2026-11-25 02:16:45.223199','26','Delete Test owner (owner-87977966d1@example.test)',3,'',10,1),(231,'2026-11-25 02:16:45.223205','25','Delete Test teacher (teacher-7057644de3@example.test)',3,'',10,1),(232,'2026-11-25 02:16:45.223211','24','Delete Test other (other-7057644de3@example.test)',3,'',10,1),(233,'2026-11-25 02:16:45.223218','23','Delete Test owner (owner-7057644de3@example.test)',3,'',10,1),(234,'2026-11-25 02:16:45.223225','6','VTMP Two (vtmp2@sdp.local)',3,'',10,1),(235,'2026-12-04 14:16:59.447606','3','Notification object (3)',1,'[{\"added\": {}}]',12,1),(236,'2026-12-04 14:17:25.388062','1','Notification object (1)',2,'[{\"changed\": {\"fields\": [\"Is read\"]}}]',12,1),(237,'2026-12-04 14:21:49.258896','1','Notification object (1)',2,'[{\"changed\": {\"fields\": [\"Is read\"]}}]',12,1),(238,'2026-12-04 14:22:06.184044','2','Notification object (2)',2,'[{\"changed\": {\"fields\": [\"Is read\"]}}]',12,1),(239,'2026-12-04 14:22:13.578213','3','Notification object (3)',2,'[{\"changed\": {\"fields\": [\"Is read\"]}}]',12,1),(240,'2026-12-04 19:09:55.828022','381','payment-service-project-performance-report (CSE-101)',3,'',11,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(17,'hub','comment'),(7,'hub','course'),(8,'hub','department'),(9,'hub','follow'),(10,'hub','hubuser'),(11,'hub','note'),(20,'hub','notedailyview'),(12,'hub','notification'),(13,'hub','rating'),(14,'hub','report'),(15,'hub','review'),(16,'hub','teachercourse'),(19,'rankings','ranktitle'),(18,'rankings','userranking'),(6,'sessions','session'),(21,'social','notesdailyviews');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-11-07 04:51:43.874198'),(2,'auth','0001_initial','2026-11-07 04:51:44.967051'),(3,'admin','0001_initial','2026-11-07 04:51:45.198111'),(4,'admin','0002_logentry_remove_auto_add','2026-11-07 04:51:45.207448'),(5,'admin','0003_logentry_add_action_flag_choices','2026-11-07 04:51:45.216674'),(6,'contenttypes','0002_remove_content_type_name','2026-11-07 04:51:45.391126'),(7,'auth','0002_alter_permission_name_max_length','2026-11-07 04:51:45.492543'),(8,'auth','0003_alter_user_email_max_length','2026-11-07 04:51:45.519585'),(9,'auth','0004_alter_user_username_opts','2026-11-07 04:51:45.529607'),(10,'auth','0005_alter_user_last_login_null','2026-11-07 04:51:45.618176'),(11,'auth','0006_require_contenttypes_0002','2026-11-07 04:51:45.626007'),(12,'auth','0007_alter_validators_add_error_messages','2026-11-07 04:51:45.635145'),(13,'auth','0008_alter_user_username_max_length','2026-11-07 04:51:45.738965'),(14,'auth','0009_alter_user_last_name_max_length','2026-11-07 04:51:45.845760'),(15,'auth','0010_alter_group_name_max_length','2026-11-07 04:51:45.871442'),(16,'auth','0011_update_proxy_permissions','2026-11-07 04:51:45.886840'),(17,'auth','0012_alter_user_first_name_max_length','2026-11-07 04:51:46.000167'),(18,'sessions','0001_initial','2026-11-07 04:51:46.064522'),(19,'hub','0001_initial','2026-11-07 05:25:49.547725'),(20,'hub','0002_add_note_views','2026-11-23 02:39:22.160828'),(21,'hub','0003_add_user_avatar','2026-11-23 02:39:22.168416'),(22,'rankings','0001_initial','2026-11-23 02:39:22.176346'),(23,'social','0001_initial','2026-11-25 05:07:17.700637');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('0roqs428v69hbrh5r8noo2rma0j6d8f2','.eJxNjrsKwzAMRX-laA7FsdPFUz-hU9cgbLUx9SM4ciCE_Htt2kI3SedcdHcoC2XQOzgLuu-AAjoPGuacmNO2TsiMZsK8bXh9Nng2KUAHj-L9GDFQlW8f-XT_t6uTk2944WIpcj18p7E9AymkGnqhBiUqsjRj5vCjtYqLjK-Wv8gWJcMuxbbCcbwB6FU9Hg:1xRvfn:mYQAW3U7OkzdZhiqjJu0Qsr_OJKVXAiPtOq9614W9gc','2026-11-27 18:06:51.755939'),('1o547rp6jk6o6bb37gym9jdb159wmkjv','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xPdkO:gtP8MMaRxoeHWcJRjTue7h_kb7CAQQ-nUXIMYHG73UI','2026-11-21 10:34:08.326670'),('3est7qcw8t47knfzf7gvynsddvxejdpm','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xSaJF:9HBwK1eUji9ALj9kFmwwgt6YKYnSnI71P_U-Y2Huxfc','2026-11-29 13:30:17.162281'),('9uvuzx60cmihgao56cetkl3wr325ojai','.eJwlykEKgCAQBdCrxF8Hg1t3naH2MphRNGno2Ea6e1Hbx2uoJWTYhm2GNT2WKuIiHwEWw8XKuRuPtIduCkXRgz9zNcsbVtXTEknyLGsqSux9qlEL_Y0M4b4fpu0ilQ:1xVJWY:xrTuAumAwRbldVp_MeNLoV4JbP_8IUiwTlF3RFXNW-Q','2026-12-07 02:11:18.248895'),('a3y51wkt4w8g9o5srsbrekkmxw0kev1f','eyJ1c2VyIjp7ImlkIjoxLCJmdWxsX25hbWUiOiJBdmF0YXIgU21va2UgVGVzdCJ9fQ:1xVJVu:LNbj-4h8aCgNEq-1SBIiK5yZam17c-nMXJ3LpGNZM1Y','2026-12-07 02:10:38.600321'),('aqnojr48ql5jvq71r6pmwbvhf7kx70op','.eJw9jLsKAjEQRX9Fbr3IbqFFKv0AQVBsQ9iMEJw8SCY2y_67ia9u5pwzs6AWylALnIXaDSBvHEPhKT7pItVSkEOxactxNowB98qsg_HUotv1dN5cPlFTOXKn5Q--k-6_3_E4Tg1bSiaL_5lpgAtiHv12332hWVwMbT1iXV91aDVQ:1xRd8u:r5ZjicSG3vprxwIdVkHdqSgM5DArLGKgGDOtlQ7kvP4','2026-11-26 22:19:40.440188'),('axs3j3w2ppnic9re3d8vwxim2boo8761','.eJw1jL0KwjAUhV9Fzlyk7dAhkz6A4FBcS2iuELz5IbmpQ-m7m4hu53znZ0fJlKB2WAM1dSCnLUNhExfHSzbxzGHVjA7Pwrx47aimj_l2P83vUHEK3EiWYshLBT-1tMNvse_Hig1FncT9k6GD9aJfbTsNbUar2OCrveI4Pqb2MHE:1xRdOl:bOG61mGnAix6AAhlh5c1Qc2jiFcg2FgQ0m2EhVISkog','2026-11-26 22:36:03.641936'),('bn70x9omvyd5ni7hlw6w6ebj2rggchvy','.eJwlykEKhDAMBdCryF8LwW134hHmABI6FWXSRprUjXh3B12_d6JZqggnti_C0GNpInPhnBAwHuxcu0nzXpPZpqX7ZP0l9OCH5lbl_1b3PRCJRpZVzYlj1Fbc6G00EK7rBsAcJYc:1xVKGk:-QOMDxIBSfNhX4rLJjtFF_hnRcH2bL6hZuAA3u8CU1o','2026-12-07 02:59:02.510914'),('ee97p5tk0qh3bjr4f70i4l5eu6pky8cq','eyJ1c2VyIjp7ImlkIjoxLCJyb2xlIjoic3R1ZGVudCIsImZ1bGxfbmFtZSI6IlZpZXcgVGVzdCJ9fQ:1xVGK1:hMssugmdo44qX8U0onEuoE11m5yUmQw_K3vhvRiInNI','2026-12-06 22:46:09.224294'),('hnehzjsz0qoj5fsoqje925rwjixq9tn1','.eJwdjLEOgzAMRH8FeY46dKnERLeKqRIfgCwwYJTYKA5DhPj3Jt1O9-7dBadRhPYCnqF9OaCA7KGFXXO31vyYNICD5fR-FAxU2ICy89xsaobM0vSayyKqrzARTlu5dDDTgTEFkjTW82dtjFfBxCpl-TZjSyip-UZdyEyrReHwmon-DgyfHu77BzZ8OLA:1xRnUv:MzEOotH4fyIR6tx9p-RlcZj3GaiNoRWVz36Xb_jlqo0','2026-11-27 09:23:05.872713'),('ia3w60fhi3ospaetw165vnbvqhy4ujmo','.eJxNjrsKwzAMRX-laA7FsdPFUz-hU9cgbLUx9SM4ciCE_Htt2kI3SedcdHcoC2XQOzgLuu-AAjoPGuacmNO2TsiMZsK8bXh9Nng2KUAHj-L9GDFQlW8f-XT_t6uTk2944WIpcj18p7E9AymkGnqhBiUqsjRj5vCjtYqLjK-Wv8gWJcMuxbbCcbwB6FU9Hg:1xTXTY:j5A5BQlI-wrKhIiY0lgA_G32I7uuzWHjKWWQbdY75Zw','2026-12-02 04:40:52.202468'),('jp45utzyaaha7m1e03nmsbieg5g7xc1j','.eJxVkMtugzAQRX-l8joCY8wjrKruK3XVLRrsSaAxNrKHSCjKv9cOqdTsZu4987yxNaBn3Y1NmnXFgeEMk2EdW7wjctt1BCJQI_htg_dzMjPlZnZgp9WY3sKMEf7a4bfv_3RkvDPJDrRqtBSFZ9SnYUxwUcqCl7Lk0dK4gKf5z42rTJbgkuorkUpR0eRsSmMGVyDw_erTriPR0uW5cQrM6AJ1Lec8B6XcainkO5sX-WNKmM4W9k42npAuXozbEB9jk3Q_sB5WGvv0mn3Vgr1oA6gL2mToH7BnF19iyU9DlpDs6Ybs02k0H0_2pcEIYYzVqsRmUKJtOWp1aiTKOsZCQiXaoZYIUWh0XcNxKButeMGhqmQj2kI0rT4e2f0XIhaUoA:1xZbre:dth5kJDWFiE-d9Eeitdqe5lM6W9x5GiRNO9G_HOtNs8','2026-12-18 22:34:50.711388'),('ka7h8jxi6m6jwoug6yd4v6kpd05qutmh','eyJ1c2VyIjp7ImlkIjoxLCJyb2xlIjoic3R1ZGVudCIsImZ1bGxfbmFtZSI6IlZpZXcgVGVzdCJ9fQ:1xVGKQ:SKLL3arU1xNoCQ9eCq8mk97PkwbI_54aOf-7HsGaEcI','2026-12-06 22:46:34.030272'),('o4eg48hlfz8sgkj2yw22johqnm4nr4yy','.eJwlykEKgCAQBdCrxF8Hg1t3naH2MphRNGno2Ea6e1Hbx2uoJWTYhm2GNT2WKuIiHwEWw8XKuRuPtIduCkXRgz9zNcsbVtXTEknyLGsqSux9qlEL_Y0M4b4fpu0ilQ:1xVJX5:m1VsSXaVWB7piPAQIuUT7-nQ9aZMeVgA8dTYujdwtdI','2026-12-07 02:11:51.634178'),('osr60r6n59udgd48bxin1fi7tzytjwr7','.eJxVjMsOwiAURP-FtSFAebp07zeQC_cqVQNJaVfGf5cmXehucubMvFmEbS1x67TEGdmZSXb6ZQnyk-pe4APqvfHc6rrMie8KP9rOrw3pdTncv4MCvYx1nsilrLwXhPnmNGk7stJglE9WEwzg0FoIaXKYhRRgjHbKS-U8hsA-X-ZiN1Y:1xQiCT:I148fCWNcG_CfBApWY1XOfYHzVzX6fIJuRrgiZF0KJ4','2026-11-24 09:31:33.411900'),('pdjnbzhyng7d55xnkvqzpnn3ycz15ugc','.eJxNjrsKwzAMRX-laA7FsdPFUz-hU9cgbLUx9SM4ciCE_Htt2kI3SedcdHcoC2XQOzgLuu-AAjoPGuacmNO2TsiMZsK8bXh9Nng2KUAHj-L9GDFQlW8f-XT_t6uTk2944WIpcj18p7E9AymkGnqhBiUqsjRj5vCjtYqLjK-Wv8gWJcMuxbbCcbwB6FU9Hg:1xQpDd:JSCV6EIlMDbP2YDDpZhxUMSERSg85uSCVs7viS51BDI','2026-11-24 17:01:13.261267'),('q0qri2xtrqm5c5v6pqcexvz67zjgl64q','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xRdD1:lHpsk0UaRNlksrY1UYqG8Cbc1CPtnhgiygMT8m-vf9Y','2026-11-26 22:23:55.425871'),('qa7q2li98tv83mse3im8kkvrxszhqadc','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xTY8s:SBFtUP05JGMkRfN4eWIwn9MWpySiThcErY7ofEJEqdo','2026-12-02 05:23:34.773748'),('sff8f8rb6n1wa60538blf1wdt734tg9b','eyJ1c2VyIjp7ImlkIjoxLCJyb2xlIjoic3R1ZGVudCIsImZ1bGxfbmFtZSI6IlRlc3QgVXNlciJ9fQ:1xVIJX:7wzjxV4ofmV5bqu4r3A22iMRl_FIwyIkNy3U2QtT_TM','2026-12-07 00:53:47.942035'),('uyxnclfg7w0vren5m1p75l9cckm5puvw','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xQJfZ:54ww9DpL5S0fpJSsB_TIbPmcsr7zJUWTEqG-uZN6bdE','2026-11-23 07:19:57.440423'),('w6pchebrtbvj62u6vo7ik8x3und54wh1','.eJxNjrsKwzAMRX-laA7FsdPFUz-hU9cgbLUx9SM4ciCE_Htt2kI3SedcdHcoC2XQOzgLuu-AAjoPGuacmNO2TsiMZsK8bXh9Nng2KUAHj-L9GDFQlW8f-XT_t6uTk2944WIpcj18p7E9AymkGnqhBiUqsjRj5vCjtYqLjK-Wv8gWJcMuxbbCcbwB6FU9Hg:1xRnHO:m7T4PZiD4qrDXQ5hpw6TC3dMkuwkxJ4RIK0akaRs5Yc','2026-11-27 09:09:06.578007'),('x6ppobmjj3m0flzawxgmisk09qpd73ie','eyJ1c2VyIjp7ImlkIjoyLCJyb2xlIjoic3R1ZGVudCIsImZ1bGxfbmFtZSI6IlZpZXcgVGVzdCJ9fQ:1xVGKQ:pCqjbcpmYEIvdoyZcvjbKg1pEMahVHvx9sjyIR04law','2026-12-06 22:46:34.938448'),('yjjpqs4kte7pc9suvbr12ielnu9fv34w','.eJw9jt0KgzAMhV9Fcl0GY3dezTfYzwNI0KhlbeqaVBjiu69VtptAvpOcc1ZIQhHqFWwP9cUAebQOakCZ7HsfKV7HAk9d8GBgSM61jJ7yUXPo1QMnj5zFGFzhSthN2dZATzNG9cTaloBzIWJHRrWBdwexosha3WIYSCSUL_KzCx-i_Qea5z0zXFAxtinmdpw7GBBN_c_4IJYVX_TXqTtSyrptXze_UgA:1xZYCv:YBJwFtRYAJMT5n1ZR4ocMue9Tqc4ps4TzdajPk_sIJ8','2026-12-18 18:40:33.982850'),('z2eqsc62tjwmvkpqt7v4lq7y26g17foa','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xQotX:Nd4UxM9GR-CFiZWOTLxLbWyoF2pSIOBfKTJxm51FB_o','2026-11-24 16:40:27.588449'),('zjidtwoiewmbyklmi8vxaq30rqqr7ok9','.eJwljTsOwyAMhq8SeUaVqm5MzQ36OEBkJU5AwibFMFRR7l6gyz98_-uAopTAHuAXsDcDxOgDWEB1_tOlpPvW4GWODAbWEsIkyFRD498fXugYpZophsYz4ezqrIGFdkyZSfLUDq6NqN8Es4_SF9RrRsnDI8WVVGNrEe8hfol6B8b3E87zB2aqOpc:1xPdOz:nFzLv4qR7CNcNEHGyCcFnImdB2EzMuy2bl-718FDmIA','2026-11-21 10:12:01.151038');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `follows`
--

DROP TABLE IF EXISTS `follows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `follows` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `follower_id` int unsigned NOT NULL,
  `following_id` int unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_follows_pair` (`follower_id`,`following_id`),
  KEY `idx_follows_following` (`following_id`),
  CONSTRAINT `fk_follows_follower` FOREIGN KEY (`follower_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_follows_following` FOREIGN KEY (`following_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `follows`
--

LOCK TABLES `follows` WRITE;
/*!40000 ALTER TABLE `follows` DISABLE KEYS */;
INSERT INTO `follows` VALUES (6,3,1,'2026-11-10 01:35:54'),(7,2,1,'2026-11-10 14:56:43'),(11,3,2,'2026-11-18 11:23:41'),(13,1,3,'2026-11-18 11:31:17'),(22,1,7,'2026-11-24 17:48:29');
/*!40000 ALTER TABLE `follows` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_follows_no_self` BEFORE INSERT ON `follows` FOR EACH ROW BEGIN
  IF NEW.follower_id = NEW.following_id THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A user cannot follow themselves';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `note_ai_tags`
--

DROP TABLE IF EXISTS `note_ai_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note_ai_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `summary` text,
  `tags` json NOT NULL,
  `status` enum('pending','ready','failed','skipped') NOT NULL DEFAULT 'pending',
  `model_provider` varchar(20) DEFAULT NULL,
  `model_name` varchar(100) DEFAULT NULL,
  `error_message` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_note_ai_tags_note` (`note_id`),
  CONSTRAINT `fk_note_ai_tags_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note_ai_tags`
--

LOCK TABLES `note_ai_tags` WRITE;
/*!40000 ALTER TABLE `note_ai_tags` DISABLE KEYS */;
INSERT INTO `note_ai_tags` VALUES (1,1,'Backend Software Engineer Portfolio','This portfolio describes Protoy Bhattacharya’s background as a B.Sc. Computer Science graduate and his role as a backend software engineer. He has built five projects, including a file‑transfer Android app backed by a Django REST API deployed on a VPS with Docker, a custom file‑signature scanner, a real‑time chat service using Socket.IO and Flask, an e‑commerce payment gateway linked to SSLCommerz, a remote keylogger and monitoring server, and a video‑conferencing site employing Django Channels and WebSockets. The document also lists programming languages, frameworks, databases, and infrastructure tools.','[\"Backend Software Engineering\", \"Django Framework\", \"File Sharing Application\", \"Real-time Messaging\", \"Payment Gateway Integration\", \"Mobile App Development\", \"Docker Containerization\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:31:55','2026-12-05 04:32:06'),(3,2,'Academic Assignment Cover Page','A blank assignment cover page for Bangladesh University of Business & Technology, including fields for course details, student information, submission date, and teacher signature.','[\"Assignment Cover Page\", \"Course Information\", \"Student Information\", \"Submission Date\", \"Teacher Signature\", \"University Assignment\", \"Bangladesh University of Business & Technology\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:06','2026-12-05 04:32:20'),(5,3,'MongoDB','This document provides a comprehensive guide to MongoDB database and collection management. It details basic commands (show dbs, use, create collection, drop), insertion via db.insertMany, querying with find, sort, limit, projection, updates using $set/$unset/upsert, deletions, comparison and logical operators, B‑Tree indexing, capped collections, array manipulations, and advanced scenarios such as atomic increments, null versus missing fields, compound indexes, and bulk write operations.','[\"MongoDB\", \"Collections\", \"Insert\", \"Find\", \"Update\", \"Delete\", \"Indexing\", \"Capped Collections\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:20','2026-12-05 04:32:29'),(7,4,NULL,NULL,'[]','failed',NULL,NULL,'No readable text found in PDF.','2026-12-05 04:32:29','2026-12-05 04:33:36'),(9,5,'Laboratory Report Template','Lab report cover page template for Bangladesh University of Business and Technology with fields for student details, course information, and experiment identification.','[\"Lab Report\", \"Bangladesh University of Business and Technology\", \"Course Registration\", \"Experiment Documentation\", \"Academic Form\", \"Student Information\", \"Course Code\", \"Experiment Identification\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:29','2026-12-05 04:32:38'),(11,6,'Capstone Project Supervisor Allocation','Formal application by CSE students requesting Nasirul Mumenin as supervisor for their Summer 2026 Capstone Project (CSE 498A).','[\"Capstone Project\", \"Supervisor Allocation\", \"CSE 498A\", \"Bangladesh University of Business and Technology\", \"Department of Computer Science & Engineering\", \"Assistant Professor\", \"Student Application\", \"Group Project\", \"Academic Supervision\", \"Formal Letter\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:38','2026-12-05 04:32:44'),(13,7,'Section Change Application for Capstone Project','A student requests to transfer from Section 06 to Section 05 for the CSE 498A Capstone Project to match group members.','[\"Section Change\", \"Capstone Project\", \"CSE 498A\", \"Enrollment Transfer\", \"Group Coordination\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:44','2026-12-05 04:32:57'),(15,17,'Student Request for Examination Permission with Pending Tuition Fees','A CSE student at BUBT requests special permission to sit for the semester final examination despite having unpaid tuition fees, citing a family financial crisis.','[\"Tuition Fees\", \"Examination Permission\", \"Student Request\", \"Financial Hardship\", \"Academic Regulation\", \"Department of Computer Science\", \"BUBT\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:32:57','2026-12-05 04:33:03'),(17,26,'University Examination Admit Card','An admit card issued by Bangladesh University of Business & Technology (BUBT) for the Fall 2025 mid-term examination of a B.Sc. in CSE student (Intake 52, Section 11). It lists ten registered courses, including Technical Writing, System Analysis and Design, Computer Networks, Compiler Design, Advanced Programming, and Coordinate Geometry and Vector Calculus, along with an admit code and examination hall code of conduct.','[\"Admit Card\", \"Mid-Term Examination\", \"BUBT\", \"Examination Code of Conduct\", \"Course Registration\", \"B.Sc. in CSE\", \"Computer Science Courses\", \"Fall 2025 Semester\", \"Controller of Examination\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:33:03','2026-12-05 04:33:15'),(19,456,'Unspecified / Missing Content','The provided text contains only the numbers 1, 2, and 3 with no explanatory sentences or academic material. Consequently, no main subject or important topics can be identified. এই প্রমাণপত্রে কেবল সংখ্যাগুলো দেওয়া হয়েছে, কোনো বিষয়বস্তু বা আলোচনা নেই। তাই কোনো শিক্ষামূলক বিষয় বা বিষয়গুলো চিহ্নিত করা সম্ভব নেই।','[\"PDF\", \"Numbered Lines\", \"Page Label\", \"Text Only\"]','ready','openrouter','openrouter/free',NULL,'2026-12-05 04:33:15','2026-12-05 04:33:45');
/*!40000 ALTER TABLE `note_ai_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `note_daily_views`
--

DROP TABLE IF EXISTS `note_daily_views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `note_daily_views` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `viewer_id` int unsigned NOT NULL,
  `view_date` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_note_daily_viewer_day` (`note_id`,`viewer_id`,`view_date`),
  KEY `idx_note_daily_note_date` (`note_id`,`view_date`),
  KEY `fk_note_daily_views_viewer` (`viewer_id`),
  CONSTRAINT `fk_note_daily_views_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_note_daily_views_viewer` FOREIGN KEY (`viewer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `note_daily_views`
--

LOCK TABLES `note_daily_views` WRITE;
/*!40000 ALTER TABLE `note_daily_views` DISABLE KEYS */;
INSERT INTO `note_daily_views` VALUES (1,5,1,'2026-11-23','2026-11-23 04:43:58'),(5,5,7,'2026-11-23','2026-11-23 08:43:37'),(7,11,7,'2026-11-24','2026-11-24 22:39:50'),(10,2,1,'2026-11-25','2026-11-25 08:09:39'),(16,5,1,'2026-11-25','2026-11-25 10:56:47'),(18,3,3,'2026-12-04','2026-12-04 20:04:21');
/*!40000 ALTER TABLE `note_daily_views` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notes`
--

DROP TABLE IF EXISTS `notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `uploader_id` int unsigned NOT NULL,
  `course_id` int unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text,
  `type` enum('note','suggestion') NOT NULL DEFAULT 'note',
  `intake` varchar(10) NOT NULL,
  `section` varchar(10) DEFAULT NULL,
  `file` varchar(255) NOT NULL,
  `file_type` enum('pdf','video') NOT NULL DEFAULT 'pdf',
  `file_hash` char(64) NOT NULL,
  `page_count` int unsigned DEFAULT NULL,
  `ocr_used` tinyint(1) NOT NULL DEFAULT '0',
  `review_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `processing_status` enum('processing','ready','failed') NOT NULL DEFAULT 'processing',
  `rating_avg` decimal(3,2) NOT NULL DEFAULT '0.00',
  `rating_count` int unsigned NOT NULL DEFAULT '0',
  `view_count` int unsigned NOT NULL DEFAULT '0',
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_notes_file_hash` (`file_hash`),
  KEY `idx_notes_course_intake_section` (`course_id`,`intake`,`section`),
  KEY `idx_notes_status_approved` (`review_status`,`approved_at`),
  KEY `idx_notes_uploader` (`uploader_id`,`review_status`),
  FULLTEXT KEY `ft_notes_title_desc` (`title`,`description`),
  CONSTRAINT `fk_notes_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_notes_uploader` FOREIGN KEY (`uploader_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=457 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes`
--

LOCK TABLES `notes` WRITE;
/*!40000 ALTER TABLE `notes` DISABLE KEYS */;
INSERT INTO `notes` VALUES (1,1,1,'Prottoy\'s CV','Prottoy Vhattacharyya\'s Curriculum Vitae','note','52','5','uploaded_notes\\Prottoy_s_CV.pdf','pdf','48b5a7396ad7af062788bcb582cced659d48dbe6c9ec99b879083e272e21f829',NULL,0,'rejected','processing',0.00,0,0,NULL,'2026-11-07 11:54:52'),(2,2,1,'Bubt-Assignment-Cover-page','','note','52','5','uploaded_notes\\Bubt-Assignment-Cover-page.pdf','pdf','f33a59a0f7342b2fea393c798af328beadadabf12171f00323e976341ba6f999',NULL,0,'approved','processing',5.00,1,1,'2026-11-10 14:53:27','2026-11-07 15:20:32'),(3,1,2,'MongoDb_Notes','Mongo  DB Notes and Questions','note','52','5','uploaded_notes\\MongoDb_Notes.pdf','pdf','3823663065f196d34e528361dbdf20d49a309d4d9971d4f44dc34f6f40f2642c',NULL,0,'approved','processing',5.00,1,1,'2026-11-09 17:05:48','2026-11-09 00:55:17'),(4,1,3,'BCS questions','BCS','note','52','5','uploaded_notes\\question 1.pdf','pdf','ab5984f88df38a5d757a79d130eefcbbdde616586e23bf7a2aadc7ed093c00df',NULL,0,'rejected','processing',0.00,0,0,NULL,'2026-11-09 01:00:59'),(5,3,2,'lab cover page','lab cover','note','53','11','uploaded_notes\\lab cover page2.pdf','pdf','db503397c7fc3c61999c458cb1b3e48a9afdb47badc475b5d56086f44c85d65e',NULL,0,'approved','processing',3.00,2,3,'2026-11-10 00:33:04','2026-11-10 00:32:30'),(6,1,3,'capston application','capston application','note','53','6','uploaded_notes\\capston application.pdf','pdf','bb43d16758c65bc586651f08381d773727c11eeebe5a485a20151b3c0a3ee6f8',NULL,0,'pending','processing',0.00,0,0,NULL,'2026-11-10 00:48:07'),(7,1,2,'Data structure','Data structure Suggestion','suggestion','56','3','uploaded_notes\\capston section change.pdf','pdf','11f3f83d74388e14dcbf7ec480086450744f0e8171eeeeb288a41b83b82338f3',NULL,0,'pending','processing',0.00,0,0,NULL,'2026-11-10 22:41:50'),(11,1,2,'Gannam Style',NULL,'note','56','99','uploaded_notes/11-4428c1f1b64caf11.mp4','video','4428c1f1b64caf115cd9fee5ab0649262bd1841efbdd02a60c087b88291169f5',NULL,0,'pending','processing',0.00,0,1,NULL,'2026-11-12 22:40:50'),(12,1,2,'Meghdol','Meghdol _ Esho Amar Shohore','note','53','9','uploaded_notes/Meghdol _ Esho Amar Shohore _ Aluminium Er Dana _ Official Video.mp4','video','16ce930b70ce1bbd6349a57fe613817da9e77b76f255da3d40fcd95a5c0df0b5',NULL,0,'approved','processing',5.00,1,0,'2026-11-13 08:44:31','2026-11-12 23:33:22'),(15,1,1,'fighting','fight of dadu','note','54','99','uploaded_notes\\VID_20260307_234051.mp4','video','6a73360b5a57ced69726369cad141a57b59ae1abee398dfb2191bcc6ecfcdb10',NULL,0,'pending','processing',0.00,0,0,NULL,'2026-11-21 05:02:59'),(17,1,1,'sit in final xm basar','জীবের মধ্যে সবচেয়ে সম্পূর্ণতা মানুষের। কিন্তু সবচেয়ে অসম্পূর্ণ হয়ে সে জন্মগ্রহণ করে। বাঘ ভালুক তার জীবনযাত্রার পনেরো- আনা মূলধন নিয়ে আসে প্রকৃতির মালখানা থেকে। জীবরঙ্গভূমিতে মানুষ এসে দেখা দেয় দুই শূন্য হাতে মুঠো বেঁধে।\r\n   \r\n   মানুষ আসবার পূর্বেই জীবসৃষ্টিযজ্ঞে প্রকৃতির ভূরিব্যয়ের পালা শেষ হয়ে এসেছে। বিপুল মাংস, কঠিন বর্ম, প্রকাণ্ড লেজ নিয়ে জলে স্থলে পৃথুল দেহের যে অমিতাচার প্রবল হয়ে উঠেছিল তাতে ধরিত্রীকে দিলে ক্লান্ত করে। প্রমাণ হল আতিশয্যের পরাভব অনিবার্য। পরীক্ষায় এটাও স্থির হয়ে গেল যে, প্রশ্রয়ের পরিমাণ যত বেশি হয় দুর্বলতার বোঝাও তত দুর্বহ হয়ে ওঠে। নূতন পর্বে প্রকৃতি যথাসম্ভব মানুষের বরাদ্দ কম করে দিয়ে নিজে রইল নেপথ্যে।\r\n   \r\n   মানুষকে দেখতে হল খুব ছোটো, কিন্তু সেটা একটা কৌশল মাত্র। এবারকার জীবযাত্রার পালায় বিপুলতাকে করা হল বহুলতায় পরিণত। মহাকায় জন্তু ছিল প্রকাণ্ড একলা, মানুষ হল দূরপ্রসারিত অনেক।\r\nবাংলা ডেমো টেক্সট\r\nআমরা বাংলায় ওয়েব ডেডলপমেন্ট নিয়ে কাজ করতে গিয়ে প্রথম যে সমস্যাটার মুখোমুখি হই, সেটা হলো, বাংলা ডেমো টেক্সট। ইংরেজির জন্য lorem ipsum তো আছে । বাংলার জন্য কি আছে? সেই ধারনা থেকেই বাংলা ডেমো টেক্সট তৈরীর চেষ্টা। HTML এর প্রয়োজনীয় প্রায় সব ফরম্যাটেই বাংলা ডেমো টেক্সট তুলে ধরা হয়েছে। আশা করছি, এরি ক্ষুদ্র প্রচেষ্টা আপনাদের কাজে আসবে।','note','52','99','uploaded_notes\\sit in final xm basar.pdf','pdf','45460a3403efceb7ba47ceffd5bf988a49ba11eb226693183a8d46a1fbbf6edb',NULL,0,'approved','processing',0.00,0,0,'2026-12-04 20:04:36','2026-11-21 07:24:47'),(26,7,1,'midadmit (joy)','','note','52','11','uploaded_notes\\midadmit (joy).pdf','pdf','d57d16f573cc0e18e722b6d2d0d6c7fb299d69173918db7dc60af75c8899a4c5',NULL,0,'pending','processing',0.00,0,0,NULL,'2026-11-23 09:07:58'),(456,1,1,'payment-service-project-performance-report-2','','note','52','99','uploaded_notes\\payment-service-project-performance-report-2.pdf','pdf','190c950a2cd429388005b0458a829e5063ae7773891e0962bfa8458cd4020394',NULL,0,'pending','processing',0.00,0,0,NULL,'2026-12-05 01:10:23');
/*!40000 ALTER TABLE `notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `type` enum('new_pending_note','note_approved','note_rejected','followed_user_upload','rank_updated') NOT NULL,
  `note_id` int unsigned DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_notifications_user` (`user_id`,`is_read`,`created_at`),
  KEY `fk_notifications_note` (`note_id`),
  CONSTRAINT `fk_notifications_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,'note_approved',17,'Your note \"sit in final xm basar\" was approved.',0,'2026-12-04 20:04:36'),(2,1,'note_rejected',17,'dsgsd',0,'2026-12-04 20:16:01'),(3,1,'note_rejected',17,NULL,0,'2026-12-04 14:16:57'),(5,3,'new_pending_note',456,'New note \"payment-service-project-performance-report-2\" was uploaded for review.',0,'2026-12-05 01:10:23');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rank_titles`
--

DROP TABLE IF EXISTS `rank_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rank_titles` (
  `title` varchar(50) NOT NULL,
  `start_point` int unsigned NOT NULL,
  `end_point` int unsigned NOT NULL,
  PRIMARY KEY (`title`),
  UNIQUE KEY `uq_rank_titles_start` (`start_point`),
  UNIQUE KEY `uq_rank_titles_end` (`end_point`),
  CONSTRAINT `chk_rank_titles_range` CHECK ((`end_point` >= `start_point`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rank_titles`
--

LOCK TABLES `rank_titles` WRITE;
/*!40000 ALTER TABLE `rank_titles` DISABLE KEYS */;
INSERT INTO `rank_titles` VALUES ('Expert',150,349),('Grandmaster',700,1199),('Legendary Grandmaster',1200,4294967295),('Master',350,699),('Newbie',0,49),('Pupil',50,149);
/*!40000 ALTER TABLE `rank_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `stars` tinyint unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ratings_note_user` (`note_id`,`user_id`),
  KEY `idx_ratings_user` (`user_id`),
  CONSTRAINT `fk_ratings_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ratings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_ratings_stars` CHECK ((`stars` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
INSERT INTO `ratings` VALUES (1,2,1,5,'2026-11-07 15:24:03'),(7,3,2,5,'2026-11-10 14:56:22'),(8,5,1,2,'2026-11-10 21:37:11'),(12,12,7,5,'2026-11-13 09:40:28'),(14,5,7,4,'2026-11-23 08:43:43');
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_ratings_no_self` BEFORE INSERT ON `ratings` FOR EACH ROW BEGIN
  IF NEW.user_id = (SELECT uploader_id FROM notes WHERE id = NEW.note_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A user cannot rate their own note';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `reporter_id` int unsigned NOT NULL,
  `reason` text NOT NULL,
  `status` enum('open','resolved') NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_reports_status` (`status`,`created_at`),
  KEY `idx_reports_note` (`note_id`),
  KEY `fk_reports_reporter` (`reporter_id`),
  CONSTRAINT `fk_reports_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reports_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,2,1,'Wrong content — cover page does  not have assignment name','resolved','2026-11-07 15:25:42');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `note_id` int unsigned NOT NULL,
  `teacher_id` int unsigned NOT NULL,
  `decision` enum('approved','rejected','pending') DEFAULT NULL,
  `comment` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_reviews_note` (`note_id`),
  KEY `idx_reviews_teacher` (`teacher_id`,`created_at`),
  CONSTRAINT `fk_reviews_note` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reviews_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (9,3,3,'approved','Approved','2026-11-09 17:05:48'),(10,5,3,'approved','good','2026-11-10 00:33:04'),(11,1,3,'rejected','Reason for rejection: very very bad','2026-11-10 01:29:43'),(12,2,3,'approved','good','2026-11-10 08:53:25'),(14,11,3,'approved','very good','2026-11-12 22:41:31'),(15,12,3,'approved','','2026-11-13 08:44:31'),(17,4,7,'rejected','Reason for rejection: Not allowed any BCS','2026-11-13 09:29:10'),(82,17,3,'approved','','2026-12-04 20:04:36');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_reviews_after_insert` AFTER INSERT ON `reviews` FOR EACH ROW BEGIN
  UPDATE notes
  SET review_status = NEW.decision,
      approved_at   = CASE WHEN NEW.decision = 'approved' THEN NOW() ELSE NULL END
  WHERE id = NEW.note_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_reviews_after_update` AFTER UPDATE ON `reviews` FOR EACH ROW BEGIN
  -- only react to a real change, and only if this is the note's latest review
  IF NEW.decision <> OLD.decision
     AND NEW.id = (SELECT MAX(r.id) FROM reviews r WHERE r.note_id = NEW.note_id) THEN
    UPDATE notes
    SET review_status = NEW.decision,
        approved_at   = CASE WHEN NEW.decision = 'approved' THEN NOW() ELSE NULL END
    WHERE id = NEW.note_id;
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_reviews_after_delete` AFTER DELETE ON `reviews` FOR EACH ROW BEGIN
  UPDATE notes
  SET review_status = COALESCE(
        (SELECT r.decision FROM reviews r
         WHERE r.note_id = OLD.note_id ORDER BY r.id DESC LIMIT 1),
        'pending'),
      approved_at = CASE
        WHEN review_status = 'approved' THEN COALESCE(approved_at, NOW())
        ELSE NULL END
  WHERE id = OLD.note_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `teacher_courses`
--

DROP TABLE IF EXISTS `teacher_courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_courses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `teacher_id` int unsigned NOT NULL,
  `course_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_teacher_course` (`teacher_id`,`course_id`),
  KEY `idx_tc_course` (`course_id`),
  CONSTRAINT `fk_tc_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_tc_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_courses`
--

LOCK TABLES `teacher_courses` WRITE;
/*!40000 ALTER TABLE `teacher_courses` DISABLE KEYS */;
INSERT INTO `teacher_courses` VALUES (3,3,1),(2,3,2),(4,7,3),(5,7,4);
/*!40000 ALTER TABLE `teacher_courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_rankings`
--

DROP TABLE IF EXISTS `user_rankings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_rankings` (
  `user_id` int unsigned NOT NULL,
  `points` int unsigned NOT NULL DEFAULT '0',
  `rank_title` varchar(50) NOT NULL DEFAULT 'Newbie',
  `approved_uploads` int unsigned NOT NULL DEFAULT '0',
  `ratings_received` int unsigned NOT NULL DEFAULT '0',
  `views_received` int unsigned NOT NULL DEFAULT '0',
  `followers` int unsigned NOT NULL DEFAULT '0',
  `comments_received` int unsigned NOT NULL DEFAULT '0',
  `completed_reviews` int unsigned NOT NULL DEFAULT '0',
  `is_ranked` tinyint(1) NOT NULL DEFAULT '1',
  `rank_global` int unsigned DEFAULT NULL,
  `rank_department` int unsigned DEFAULT NULL,
  `stats_updated_at` datetime DEFAULT NULL,
  `rank_updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  KEY `idx_user_rankings_points` (`points` DESC),
  KEY `idx_user_rankings_ranked_points` (`is_ranked`,`points` DESC),
  KEY `idx_user_rankings_title` (`rank_title`),
  KEY `idx_user_rankings_global_rank` (`rank_global`),
  KEY `idx_user_rankings_department_rank` (`rank_department`),
  CONSTRAINT `fk_user_rankings_title` FOREIGN KEY (`rank_title`) REFERENCES `rank_titles` (`title`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_user_rankings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_rankings`
--

LOCK TABLES `user_rankings` WRITE;
/*!40000 ALTER TABLE `user_rankings` DISABLE KEYS */;
INSERT INTO `user_rankings` VALUES (1,41,'Newbie',3,2,1,2,3,0,1,1,1,'2026-12-05 01:10:23','2026-12-05 01:10:23'),(2,14,'Newbie',1,1,1,1,0,0,1,2,2,'2026-11-25 08:09:39','2026-12-05 01:10:23'),(3,108,'Pupil',1,2,3,1,1,7,1,1,1,'2026-12-04 20:04:36','2026-12-05 01:10:23'),(4,0,'Newbie',0,0,0,0,0,0,1,7,1,'2026-11-23 06:53:13','2026-12-05 01:10:23'),(7,17,'Newbie',0,0,0,1,0,1,1,2,1,'2026-11-25 08:06:52','2026-12-05 01:10:23'),(296,13,'Newbie',1,1,1,0,1,0,1,3,1,'2026-11-25 09:15:02','2026-12-05 01:10:23'),(298,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-11-25 09:03:27','2026-12-05 01:10:23'),(300,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-11-25 09:03:27','2026-12-05 01:10:23'),(308,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-11-25 09:03:28','2026-12-05 01:10:23'),(310,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-11-25 09:03:28','2026-12-05 01:10:23'),(312,13,'Newbie',1,1,1,0,1,0,1,3,1,'2026-11-25 09:14:43','2026-12-05 01:10:23'),(314,13,'Newbie',1,1,1,0,1,0,1,3,1,'2026-11-25 09:14:32','2026-12-05 01:10:23'),(346,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-04 17:53:04','2026-12-05 01:10:23'),(348,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-04 17:53:04','2026-12-05 01:10:23'),(356,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-04 17:53:05','2026-12-05 01:10:23'),(358,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-04 17:53:05','2026-12-05 01:10:23'),(362,13,'Newbie',1,1,1,0,1,0,1,3,1,'2026-12-04 20:23:22','2026-12-05 01:10:23'),(394,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-05 00:42:59','2026-12-05 01:10:23'),(396,0,'Newbie',0,0,0,0,0,0,1,7,5,'2026-12-05 00:42:59','2026-12-05 01:10:23');
/*!40000 ALTER TABLE `user_rankings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(254) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` enum('student','teacher','admin') NOT NULL DEFAULT 'student',
  `student_id` varchar(30) DEFAULT NULL,
  `department_id` int unsigned DEFAULT NULL,
  `intake` varchar(10) DEFAULT NULL,
  `section` varchar(10) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `employee_id` varchar(30) DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`),
  UNIQUE KEY `uq_users_student_id` (`student_id`),
  KEY `idx_users_role` (`role`),
  KEY `idx_users_dept_intake` (`department_id`,`intake`,`section`),
  CONSTRAINT `fk_users_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=406 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'prottoyvhattacharyya@gmail.com','123','Prottoy Vhattacharyya','avatars/1.webp','student','20234103430',1,'52','5',NULL,NULL,1,1,'2026-11-07 11:28:05'),(2,'ibrahim@gmail.com','#Ibrahim123#','Ibrahim Khan Badsha',NULL,'student','20234103445',1,'52','5','','',0,1,'2026-11-07 11:59:46'),(3,'ashiqashiqur@gmail.com','#Ashiqur123#','Ashiqur Rahman',NULL,'teacher',NULL,1,NULL,NULL,'Assistant Professor','ASQ',1,1,'2026-11-07 15:40:11'),(4,'bappy@gmail.com','#Bappy123#','Sadik Mahmud Bappy',NULL,'student','20234103434',2,'53','11','','',0,1,'2026-11-10 00:41:00'),(7,'joy@gmail.com','#Joy123#','Sanjid hossaiin Joy','avatars/7.webp','teacher',NULL,2,NULL,NULL,'Assistant Professor','SHJ',1,1,'2026-11-13 09:21:53'),(91,'owner-081d2e8f67@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(92,'other-081d2e8f67@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(93,'teacher-081d2e8f67@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(94,'owner-62fba88af2@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(95,'other-62fba88af2@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(96,'teacher-62fba88af2@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(97,'owner-a26171a607@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(98,'other-a26171a607@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(99,'teacher-a26171a607@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:58'),(100,'owner-020882b333@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(101,'other-020882b333@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(102,'teacher-020882b333@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(103,'owner-b66f5609a8@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(104,'other-b66f5609a8@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(105,'teacher-b66f5609a8@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(106,'owner-9aa4dca839@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(107,'other-9aa4dca839@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(108,'teacher-9aa4dca839@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(109,'owner-175a76a03b@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(110,'other-175a76a03b@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(111,'teacher-175a76a03b@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(112,'owner-update-9bf44b379d@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(113,'other-update-9bf44b379d@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:55:59'),(134,'owner-111db7e483@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(135,'other-111db7e483@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(136,'teacher-111db7e483@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(137,'owner-a62958f69b@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(138,'other-a62958f69b@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(139,'teacher-a62958f69b@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(140,'owner-39f4668937@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(141,'other-39f4668937@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(142,'teacher-39f4668937@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(143,'owner-3b5120c4f3@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(144,'other-3b5120c4f3@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(145,'teacher-3b5120c4f3@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(146,'owner-28266f0899@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(147,'other-28266f0899@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(148,'teacher-28266f0899@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:38'),(149,'owner-c8a00f649d@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(150,'other-c8a00f649d@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(151,'teacher-c8a00f649d@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(152,'owner-1b2b6d261e@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(153,'other-1b2b6d261e@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(154,'teacher-1b2b6d261e@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(155,'owner-update-49dadfb67a@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(156,'other-update-49dadfb67a@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(157,'owner-update-9a6861df20@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(158,'other-update-9a6861df20@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(159,'owner-update-dd6c9b51e7@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(160,'other-update-dd6c9b51e7@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(161,'owner-update-9b72cc0b1a@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(162,'other-update-9b72cc0b1a@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(163,'owner-update-b42eb135e9@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(164,'other-update-b42eb135e9@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:39'),(165,'owner-update-3e5ecae443@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(166,'other-update-3e5ecae443@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(167,'owner-update-b2bdb4a5be@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(168,'other-update-b2bdb4a5be@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(169,'owner-update-84d555b7c5@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(170,'other-update-84d555b7c5@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(171,'owner-update-10c29e5a34@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(172,'other-update-10c29e5a34@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(173,'owner-update-5250079d30@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(174,'other-update-5250079d30@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:40'),(175,'owner-update-434ad10797@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:41'),(176,'other-update-434ad10797@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:56:41'),(177,'owner-6f5a6c72fb@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(178,'other-6f5a6c72fb@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(179,'teacher-6f5a6c72fb@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(180,'owner-1c25922eb3@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(181,'other-1c25922eb3@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(182,'teacher-1c25922eb3@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:30'),(183,'owner-fa98427489@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(184,'other-fa98427489@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(185,'teacher-fa98427489@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(186,'owner-6bad33c801@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(187,'other-6bad33c801@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(188,'teacher-6bad33c801@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(189,'owner-15ffe3d7ec@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(190,'other-15ffe3d7ec@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(191,'teacher-15ffe3d7ec@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(192,'owner-330752cc25@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(193,'other-330752cc25@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(194,'teacher-330752cc25@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(195,'owner-a4f9f70a75@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(196,'other-a4f9f70a75@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(197,'teacher-a4f9f70a75@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:31'),(198,'owner-update-6badfc51b1@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(199,'other-update-6badfc51b1@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(200,'owner-update-0918a02b09@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(201,'other-update-0918a02b09@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(202,'owner-update-aff417d92f@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(203,'other-update-aff417d92f@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(204,'owner-update-66e7cc7698@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(205,'other-update-66e7cc7698@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(206,'owner-update-33f234ea4e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(207,'other-update-33f234ea4e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(208,'owner-update-fb5d953346@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(209,'other-update-fb5d953346@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:32'),(210,'owner-update-e7ec8496c9@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(211,'other-update-e7ec8496c9@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(212,'owner-update-f6ab7f6cbc@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(213,'other-update-f6ab7f6cbc@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(214,'owner-update-3be78424c3@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(215,'other-update-3be78424c3@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(216,'owner-update-9ecdd01035@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(217,'other-update-9ecdd01035@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(218,'owner-update-d3b7059f5e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(219,'other-update-d3b7059f5e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 08:57:33'),(225,'owner-8a9822c080@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:15'),(226,'other-8a9822c080@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:15'),(227,'teacher-8a9822c080@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:15'),(228,'owner-94c6255452@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(229,'other-94c6255452@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(230,'teacher-94c6255452@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(231,'owner-8cdcde9f88@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(232,'other-8cdcde9f88@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(233,'teacher-8cdcde9f88@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(234,'owner-83ab1bed84@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(235,'other-83ab1bed84@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(236,'teacher-83ab1bed84@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(237,'owner-159ab4125c@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(238,'other-159ab4125c@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(239,'teacher-159ab4125c@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(240,'owner-7e4258b8ab@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(241,'other-7e4258b8ab@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(242,'teacher-7e4258b8ab@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(243,'owner-0571b82d27@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(244,'other-0571b82d27@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(245,'teacher-0571b82d27@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:16'),(246,'owner-update-1105653350@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(247,'other-update-1105653350@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(248,'owner-update-dd4695d518@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(249,'other-update-dd4695d518@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(250,'owner-update-5139e368b3@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(251,'other-update-5139e368b3@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(252,'owner-update-bc8cc50e3a@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(253,'other-update-bc8cc50e3a@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(254,'owner-update-db018967ef@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(255,'other-update-db018967ef@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:17'),(256,'owner-update-f99eefbb7f@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(257,'other-update-f99eefbb7f@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(258,'owner-update-7eed35cce1@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(259,'other-update-7eed35cce1@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(260,'owner-update-2f47fe046e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(261,'other-update-2f47fe046e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(262,'owner-update-cae9ef13c5@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(263,'other-update-cae9ef13c5@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(264,'owner-update-c74173ba58@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(265,'other-update-c74173ba58@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(266,'owner-update-23738d92fb@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(267,'other-update-23738d92fb@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:01:18'),(273,'owner-9e89b1c6a6@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(274,'other-9e89b1c6a6@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(275,'teacher-9e89b1c6a6@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(276,'owner-097dd4822c@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(277,'other-097dd4822c@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(278,'teacher-097dd4822c@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:25'),(279,'owner-108288afd3@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(280,'other-108288afd3@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(281,'teacher-108288afd3@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(282,'owner-2bd15ac71f@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(283,'other-2bd15ac71f@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(284,'teacher-2bd15ac71f@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(285,'owner-cc1828dd5e@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(286,'other-cc1828dd5e@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(287,'teacher-cc1828dd5e@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(288,'owner-d26bfbc19c@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(289,'other-d26bfbc19c@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(290,'teacher-d26bfbc19c@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(291,'owner-9d031c3aba@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(292,'other-9d031c3aba@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(293,'teacher-9d031c3aba@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:26'),(294,'owner-update-148dc746ff@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(295,'other-update-148dc746ff@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(296,'owner-update-0c4e92902e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(297,'other-update-0c4e92902e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(298,'owner-update-665c80ac14@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(299,'other-update-665c80ac14@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(300,'owner-update-1d02a5cb78@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(301,'other-update-1d02a5cb78@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(302,'owner-update-e51293eef3@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(303,'other-update-e51293eef3@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:27'),(304,'owner-update-5aa5c47697@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(305,'other-update-5aa5c47697@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(306,'owner-update-c6d57a500e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(307,'other-update-c6d57a500e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(308,'owner-update-0e4c3191d1@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(309,'other-update-0e4c3191d1@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(310,'owner-update-48eceb228e@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(311,'other-update-48eceb228e@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(312,'owner-update-980a05683a@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(313,'other-update-980a05683a@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:28'),(314,'owner-update-fd4f1bb884@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:29'),(315,'other-update-fd4f1bb884@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-11-25 09:03:29'),(321,'owner-26a1c3b358@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:02'),(322,'other-26a1c3b358@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:02'),(323,'teacher-26a1c3b358@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:02'),(324,'owner-6ac17a7443@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(325,'other-6ac17a7443@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(326,'teacher-6ac17a7443@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(327,'owner-b474f3064c@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(328,'other-b474f3064c@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(329,'teacher-b474f3064c@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(330,'owner-ce8ed33799@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(331,'other-ce8ed33799@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(332,'teacher-ce8ed33799@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(333,'owner-db9940c468@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(334,'other-db9940c468@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(335,'teacher-db9940c468@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(336,'owner-aab3b05485@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(337,'other-aab3b05485@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(338,'teacher-aab3b05485@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(339,'owner-93008c1c85@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(340,'other-93008c1c85@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(341,'teacher-93008c1c85@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:03'),(342,'owner-update-0802dc8c23@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(343,'other-update-0802dc8c23@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(344,'owner-update-c1e77fea69@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(345,'other-update-c1e77fea69@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(346,'owner-update-6bf647b44b@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(347,'other-update-6bf647b44b@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(348,'owner-update-b9d57b972a@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(349,'other-update-b9d57b972a@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(350,'owner-update-2dd1f2f404@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(351,'other-update-2dd1f2f404@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:04'),(352,'owner-update-91358edcb3@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(353,'other-update-91358edcb3@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(354,'owner-update-e0344a49a8@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(355,'other-update-e0344a49a8@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(356,'owner-update-b5953d7cc2@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(357,'other-update-b5953d7cc2@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(358,'owner-update-4a9775e382@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(359,'other-update-4a9775e382@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(360,'owner-update-58e1407636@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(361,'other-update-58e1407636@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:05'),(362,'owner-update-c414ea97ce@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:06'),(363,'other-update-c414ea97ce@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-04 17:53:06'),(369,'owner-ea4413f115@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(370,'other-ea4413f115@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(371,'teacher-ea4413f115@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(372,'owner-1dee4e1b65@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(373,'other-1dee4e1b65@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(374,'teacher-1dee4e1b65@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(375,'owner-c5242d41c8@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(376,'other-c5242d41c8@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(377,'teacher-c5242d41c8@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:57'),(378,'owner-2264d4b4a6@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(379,'other-2264d4b4a6@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(380,'teacher-2264d4b4a6@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(381,'owner-1465cba4d1@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(382,'other-1465cba4d1@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(383,'teacher-1465cba4d1@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(384,'owner-8bf47f1918@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(385,'other-8bf47f1918@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(386,'teacher-8bf47f1918@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(387,'owner-d8f297faa0@example.test','test-password','Delete Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(388,'other-d8f297faa0@example.test','test-password','Delete Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(389,'teacher-d8f297faa0@example.test','test-password','Delete Test teacher',NULL,'teacher',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(390,'owner-update-9d42811c26@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(391,'other-update-9d42811c26@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:58'),(392,'owner-update-26cad54e38@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(393,'other-update-26cad54e38@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(394,'owner-update-05e7d996f3@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(395,'other-update-05e7d996f3@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(396,'owner-update-21eb3ba7a4@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(397,'other-update-21eb3ba7a4@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(398,'owner-update-2158475edd@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(399,'other-update-2158475edd@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(400,'owner-update-2e59e33734@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(401,'other-update-2e59e33734@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:42:59'),(402,'owner-update-01c16a5ea5@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:43:00'),(403,'other-update-01c16a5ea5@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:43:00'),(404,'owner-update-5fad2aa3b7@example.test','test-password','Update Test owner',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:43:00'),(405,'other-update-5fad2aa3b7@example.test','test-password','Update Test other',NULL,'student',NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2026-12-05 00:43:00');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05  4:40:56
