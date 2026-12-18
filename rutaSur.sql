-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: rutasur
-- ------------------------------------------------------
-- Server version	8.0.46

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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add categoria servicio',7,'add_categoriaservicio'),(26,'Can change categoria servicio',7,'change_categoriaservicio'),(27,'Can delete categoria servicio',7,'delete_categoriaservicio'),(28,'Can view categoria servicio',7,'view_categoriaservicio'),(29,'Can add cliente',8,'add_cliente'),(30,'Can change cliente',8,'change_cliente'),(31,'Can delete cliente',8,'delete_cliente'),(32,'Can view cliente',8,'view_cliente'),(33,'Can add vehiculo',10,'add_vehiculo'),(34,'Can change vehiculo',10,'change_vehiculo'),(35,'Can delete vehiculo',10,'delete_vehiculo'),(36,'Can view vehiculo',10,'view_vehiculo'),(37,'Can add orden trabajo',9,'add_ordentrabajo'),(38,'Can change orden trabajo',9,'change_ordentrabajo'),(39,'Can delete orden trabajo',9,'delete_ordentrabajo'),(40,'Can view orden trabajo',9,'view_ordentrabajo');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(6,'sessions','session'),(7,'taller','categoriaservicio'),(8,'taller','cliente'),(9,'taller','ordentrabajo'),(10,'taller','vehiculo');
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-12-16 19:47:41.419639'),(2,'auth','0001_initial','2026-12-16 19:47:41.870144'),(3,'admin','0001_initial','2026-12-16 19:47:41.968371'),(4,'admin','0002_logentry_remove_auto_add','2026-12-16 19:47:41.974108'),(5,'admin','0003_logentry_add_action_flag_choices','2026-12-16 19:47:41.979591'),(6,'contenttypes','0002_remove_content_type_name','2026-12-16 19:47:42.059062'),(7,'auth','0002_alter_permission_name_max_length','2026-12-16 19:47:42.104257'),(8,'auth','0003_alter_user_email_max_length','2026-12-16 19:47:42.120948'),(9,'auth','0004_alter_user_username_opts','2026-12-16 19:47:42.126440'),(10,'auth','0005_alter_user_last_login_null','2026-12-16 19:47:42.167787'),(11,'auth','0006_require_contenttypes_0002','2026-12-16 19:47:42.169414'),(12,'auth','0007_alter_validators_add_error_messages','2026-12-16 19:47:42.174788'),(13,'auth','0008_alter_user_username_max_length','2026-12-16 19:47:42.223494'),(14,'auth','0009_alter_user_last_name_max_length','2026-12-16 19:47:42.280915'),(15,'auth','0010_alter_group_name_max_length','2026-12-16 19:47:42.294482'),(16,'auth','0011_update_proxy_permissions','2026-12-16 19:47:42.301097'),(17,'auth','0012_alter_user_first_name_max_length','2026-12-16 19:47:42.349802'),(18,'sessions','0001_initial','2026-12-16 19:47:42.374639'),(19,'taller','0001_initial','2026-12-16 19:47:42.604331');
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
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taller_categoriaservicio`
--

DROP TABLE IF EXISTS `taller_categoriaservicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_categoriaservicio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` longtext NOT NULL,
  `activa` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_categoriaservicio`
--

LOCK TABLES `taller_categoriaservicio` WRITE;
/*!40000 ALTER TABLE `taller_categoriaservicio` DISABLE KEYS */;
INSERT INTO `taller_categoriaservicio` VALUES (1,'Mantención preventiva','Revisión general, cambio de aceite y filtros',1),(2,'Frenos y suspensión','Pastillas, discos, amortiguadores y alineación',1),(3,'Motor y transmisión','Diagnóstico de motor, embrague y caja de cambios',1),(4,'Sistema eléctrico','Batería, alternador, sensores y luces',1),(5,'Desabolladura y pintura','Categoría temporalmente inactiva',0),(6,'Aire acondicionado y climatización','Servicio pausado por temporada',0);
/*!40000 ALTER TABLE `taller_categoriaservicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taller_cliente`
--

DROP TABLE IF EXISTS `taller_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_cliente` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rut` varchar(12) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(254) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_cliente`
--

LOCK TABLES `taller_cliente` WRITE;
/*!40000 ALTER TABLE `taller_cliente` DISABLE KEYS */;
INSERT INTO `taller_cliente` VALUES (1,'11111111-1','Fernando','fernando@rutasur.cl','+56911223344'),(2,'22222222-2','Félix','felix@rutasur.cl','+56981123402'),(3,'33333333-3','Joako','joako@rutasur.cl','+56981123403'),(4,'44444444-4','Abel','abel@rutasur.cl','+56981123404'),(5,'55555555-5','Esteban','esteban@rutasur.cl','+56981123405'),(6,'66666666-6','Diego','diego@rutasur.cl','+56981123406'),(8,'77777777-7','Prueba','prueba@prueba.cl','+569123456765'),(9,'99999999-9','ultimaEv','progra@proga.cl','+56923433443'),(10,'10101010-1','Cris','cris@cris.cl','+56912121212'),(11,'78787878-8','Jose','jose@jose.cl','+5691235123');
/*!40000 ALTER TABLE `taller_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taller_ordentrabajo`
--

DROP TABLE IF EXISTS `taller_ordentrabajo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_ordentrabajo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `folio` varchar(20) NOT NULL,
  `diagnostico` longtext NOT NULL,
  `costo_total` decimal(10,2) NOT NULL,
  `estado` varchar(15) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `categoria_id` bigint NOT NULL,
  `vehiculo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `folio` (`folio`),
  KEY `taller_ordentrabajo_categoria_id_f4c9f4b6_fk_taller_ca` (`categoria_id`),
  KEY `taller_ordentrabajo_vehiculo_id_4591ebaa_fk_taller_vehiculo_id` (`vehiculo_id`),
  CONSTRAINT `taller_ordentrabajo_categoria_id_f4c9f4b6_fk_taller_ca` FOREIGN KEY (`categoria_id`) REFERENCES `taller_categoriaservicio` (`id`),
  CONSTRAINT `taller_ordentrabajo_vehiculo_id_4591ebaa_fk_taller_vehiculo_id` FOREIGN KEY (`vehiculo_id`) REFERENCES `taller_vehiculo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_ordentrabajo`
--

LOCK TABLES `taller_ordentrabajo` WRITE;
/*!40000 ALTER TABLE `taller_ordentrabajo` DISABLE KEYS */;
INSERT INTO `taller_ordentrabajo` VALUES (1,'OT-0001','Cambio de aceite sintético, filtro de aceite y filtro de aire',125000.00,'INGRESADA','2026-12-16 19:57:32.800860',1,1),(2,'OT-0002','Reemplazo de pastillas delanteras y rectificado de discos',180000.00,'EN_REPARACION','2026-12-16 19:57:41.403738',2,2),(3,'OT-0003','Revisión de fuga en sistema de embrague y purga',210000.00,'INGRESADA','2026-12-16 19:57:50.170448',3,3),(4,'OT-0004','Diagnóstico de carga de alternador y cambio de batería',165000.00,'FINALIZADA','2026-12-16 19:57:57.566723',4,4),(5,'OT-0005','Mantención de 40.000 km y revisión de tren delantero',195000.00,'EN_REPARACION','2026-12-16 19:58:05.396082',1,5),(6,'OT-0006','Cambio de amortiguadores traseros y alineación',240000.00,'INGRESADA','2026-12-16 19:58:15.141560',2,6),(7,'OT-ERR-CAT','Intento en categoría inactiva',50000.00,'INGRESADA','2026-12-16 21:56:56.109641',3,1),(9,'OT-0007','Revision general de mantencion preventiva',85000.00,'INGRESADA','2026-12-18 14:50:34.660986',1,4);
/*!40000 ALTER TABLE `taller_ordentrabajo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taller_vehiculo`
--

DROP TABLE IF EXISTS `taller_vehiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_vehiculo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patente` varchar(10) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `anio` int NOT NULL,
  `propietario_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patente` (`patente`),
  KEY `taller_vehiculo_propietario_id_ee19cc76_fk_taller_cliente_id` (`propietario_id`),
  CONSTRAINT `taller_vehiculo_propietario_id_ee19cc76_fk_taller_cliente_id` FOREIGN KEY (`propietario_id`) REFERENCES `taller_cliente` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_vehiculo`
--

LOCK TABLES `taller_vehiculo` WRITE;
/*!40000 ALTER TABLE `taller_vehiculo` DISABLE KEYS */;
INSERT INTO `taller_vehiculo` VALUES (1,'ABCD12','Toyota','Hilux',2021,1),(2,'EFGH34','Nissan','NP300',2020,2),(3,'IJKL56','Hyundai','Porter',2022,3),(4,'MNOP78','Mitsubishi','L200',2019,4),(5,'QRST90','Chevrolet','D-Max',2023,5),(6,'UVWX11','Ford','Ranger',2021,6),(10,'PA1234','Lamborghini','Aventador',2022,11);
/*!40000 ALTER TABLE `taller_vehiculo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'rutasur'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 12:32:56
