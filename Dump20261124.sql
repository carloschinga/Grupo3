CREATE DATABASE  IF NOT EXISTS `educontrol` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `educontrol`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: educontrol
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
-- Table structure for table `alumno`
--

DROP TABLE IF EXISTS `alumno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumno` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(80) NOT NULL,
  `apoderado` varchar(120) NOT NULL,
  `correo_apoderado` varchar(120) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `telefono_apoderado` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKplf8ctke992i5j3vkkxyt80jc` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumno`
--

LOCK TABLES `alumno` WRITE;
/*!40000 ALTER TABLE `alumno` DISABLE KEYS */;
INSERT INTO `alumno` VALUES (1,'Quispe Mamani','Maria Mamani Condori','maria.mamani@correo.pe','78123401','2019-03-14','Ana Lucia','912345678'),(2,'Flores Chavez','Luis Flores Rojas','luis.flores@correo.pe','78123402','2019-07-02','Diego','912345679'),(3,'Ramos Huerta','Carmen Huerta Diaz','carmen.huerta@correo.pe','78123403','2019-01-25','Valentina','912345680'),(4,'Torres Gutierrez','Pedro Torres Leon','pedro.torres@correo.pe','78123404','2019-11-08','Mateo','912345681'),(5,'Vargas Silva','Rosa Silva Paz','rosa.silva@correo.pe','78123405','2019-05-19','Camila','912345682'),(6,'Castillo Ruiz','Jose Castillo Mora','jose.castillo@correo.pe','72123406','2014-09-30','Sebastian','912345683'),(7,'Rojas Medina','Elena Medina Cruz','elena.medina@correo.pe','72123407','2013-04-12','Isabella','912345684'),(8,'Espinoza Vera','Raul Espinoza Tello','raul.espinoza@correo.pe','70123408','2011-02-05','Joaquin','912345685'),(9,'Cardenas Lopez','Julia Lopez Ramos','julia.lopez@correo.pe','81123409','2022-08-21','Mia','912345686'),(10,'Aguilar Pinto','Marco Aguilar Soto','marco.aguilar@correo.pe','80123410','2021-06-17','Thiago','912345687'),(11,'Falla Arrieta','Guissella Arrieta','guiss@gmail.com','60990917','2018-01-26','Camila','98887766');
/*!40000 ALTER TABLE `alumno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `anio_escolar`
--

DROP TABLE IF EXISTS `anio_escolar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anio_escolar` (
  `id` int NOT NULL AUTO_INCREMENT,
  `anio` int NOT NULL,
  `estado` enum('ABIERTO','CERRADO') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKqng42fy8mlvarxwoxdi5ul8qc` (`anio`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anio_escolar`
--

LOCK TABLES `anio_escolar` WRITE;
/*!40000 ALTER TABLE `anio_escolar` DISABLE KEYS */;
INSERT INTO `anio_escolar` VALUES (1,2026,'ABIERTO');
/*!40000 ALTER TABLE `anio_escolar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuota`
--

DROP TABLE IF EXISTS `cuota`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuota` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `mes` varchar(20) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `numero_cuota` int NOT NULL,
  `matricula_id` int NOT NULL,
  `recibo_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKoxlj7jdv2wg1pbu6qclot2xgv` (`matricula_id`,`numero_cuota`),
  UNIQUE KEY `UKj12vu36xcechxm3isv88bp6to` (`recibo_id`),
  CONSTRAINT `FKcjwowg1lrpm8d9olwhhw11eas` FOREIGN KEY (`recibo_id`) REFERENCES `recibo` (`id`),
  CONSTRAINT `FKny0de0gg3bn05xrw026wu548e` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuota`
--

LOCK TABLES `cuota` WRITE;
/*!40000 ALTER TABLE `cuota` DISABLE KEYS */;
INSERT INTO `cuota` VALUES (1,'PAGADO','2026-03-31','Marzo',200.00,1,1,2),(2,'DEBE','2026-04-30','Abril',200.00,2,1,NULL),(3,'DEBE','2026-05-31','Mayo',200.00,3,1,NULL),(4,'DEBE','2026-06-30','Junio',200.00,4,1,NULL),(5,'DEBE','2026-07-31','Julio',200.00,5,1,NULL),(6,'DEBE','2026-08-31','Agosto',200.00,6,1,NULL),(7,'DEBE','2026-09-30','Setiembre',200.00,7,1,NULL),(8,'DEBE','2026-10-31','Octubre',200.00,8,1,NULL),(9,'DEBE','2026-11-30','Noviembre',200.00,9,1,NULL),(10,'DEBE','2026-12-31','Diciembre',200.00,10,1,NULL),(11,'DEBE','2026-03-31','Marzo',200.00,1,2,NULL),(12,'DEBE','2026-04-30','Abril',200.00,2,2,NULL),(13,'DEBE','2026-05-31','Mayo',200.00,3,2,NULL),(14,'DEBE','2026-06-30','Junio',200.00,4,2,NULL),(15,'DEBE','2026-07-31','Julio',200.00,5,2,NULL),(16,'DEBE','2026-08-31','Agosto',200.00,6,2,NULL),(17,'DEBE','2026-09-30','Setiembre',200.00,7,2,NULL),(18,'DEBE','2026-10-31','Octubre',200.00,8,2,NULL),(19,'DEBE','2026-11-30','Noviembre',200.00,9,2,NULL),(20,'DEBE','2026-12-31','Diciembre',200.00,10,2,NULL),(21,'PAGADO','2026-03-31','Marzo',200.00,1,4,5),(22,'DEBE','2026-04-30','Abril',200.00,2,4,NULL),(23,'DEBE','2026-05-31','Mayo',200.00,3,4,NULL),(24,'DEBE','2026-06-30','Junio',200.00,4,4,NULL),(25,'DEBE','2026-07-31','Julio',200.00,5,4,NULL),(26,'DEBE','2026-08-31','Agosto',200.00,6,4,NULL),(27,'DEBE','2026-09-30','Setiembre',200.00,7,4,NULL),(28,'DEBE','2026-10-31','Octubre',200.00,8,4,NULL),(29,'DEBE','2026-11-30','Noviembre',200.00,9,4,NULL),(30,'DEBE','2026-12-31','Diciembre',200.00,10,4,NULL);
/*!40000 ALTER TABLE `cuota` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `docente`
--

DROP TABLE IF EXISTS `docente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `docente` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(80) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `especialidad` varchar(80) DEFAULT NULL,
  `nombres` varchar(80) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKxsbc345m2vlo2cms5rqv4g9v` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `docente`
--

LOCK TABLES `docente` WRITE;
/*!40000 ALTER TABLE `docente` DISABLE KEYS */;
INSERT INTO `docente` VALUES (1,'Huaman Torres','40112233','Educacion Inicial','Rosa','987654321'),(2,'Mendoza Rios','40223344','Educacion Primaria','Carlos','987111222'),(3,'Paredes Soto','40334455','Matematica','Lucia','987333444'),(4,'Salazar Vega','40445566','Comunicacion','Jorge','987555666');
/*!40000 ALTER TABLE `docente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grado`
--

DROP TABLE IF EXISTS `grado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grado` (
  `id` int NOT NULL AUTO_INCREMENT,
  `costo_matricula` decimal(10,2) DEFAULT NULL,
  `costo_mensualidad` decimal(10,2) DEFAULT NULL,
  `nivel` enum('INICIAL','PRIMARIA','SECUNDARIA') NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `orden` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKr6dyuvhnk6mn0avf356cxa7k1` (`nivel`,`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grado`
--

LOCK TABLES `grado` WRITE;
/*!40000 ALTER TABLE `grado` DISABLE KEYS */;
INSERT INTO `grado` VALUES (1,NULL,NULL,'INICIAL','3 años',1),(2,NULL,NULL,'INICIAL','4 años',2),(3,NULL,NULL,'INICIAL','5 años',3),(4,NULL,NULL,'PRIMARIA','1°',4),(5,NULL,NULL,'PRIMARIA','2°',5),(6,NULL,NULL,'PRIMARIA','3°',6),(7,NULL,NULL,'PRIMARIA','4°',7),(8,NULL,NULL,'PRIMARIA','5°',8),(9,NULL,NULL,'PRIMARIA','6°',9),(10,NULL,NULL,'SECUNDARIA','1°',10),(11,NULL,NULL,'SECUNDARIA','2°',11),(12,NULL,NULL,'SECUNDARIA','3°',12),(13,NULL,NULL,'SECUNDARIA','4°',13),(14,NULL,NULL,'SECUNDARIA','5°',14);
/*!40000 ALTER TABLE `grado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matricula`
--

DROP TABLE IF EXISTS `matricula`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matricula` (
  `id` int NOT NULL AUTO_INCREMENT,
  `anulado_por` varchar(50) DEFAULT NULL,
  `estado` varchar(20) NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `fecha_anulacion` datetime(6) DEFAULT NULL,
  `motivo_anulacion` varchar(200) DEFAULT NULL,
  `registrado_por` varchar(50) NOT NULL,
  `alumno_id` int NOT NULL,
  `recibo_matricula_id` int DEFAULT NULL,
  `seccion_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK8ib3hvucr5smu3dc0koeh1yys` (`recibo_matricula_id`),
  KEY `FKha7atjkqv0i3imutwn8mwfnei` (`alumno_id`),
  KEY `FK5k9yexw3xxjtok4bjtcx7t0n2` (`seccion_id`),
  CONSTRAINT `FK5jiioh8iwskyo6n8wgxn9bico` FOREIGN KEY (`recibo_matricula_id`) REFERENCES `recibo` (`id`),
  CONSTRAINT `FK5k9yexw3xxjtok4bjtcx7t0n2` FOREIGN KEY (`seccion_id`) REFERENCES `seccion` (`id`),
  CONSTRAINT `FKha7atjkqv0i3imutwn8mwfnei` FOREIGN KEY (`alumno_id`) REFERENCES `alumno` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matricula`
--

LOCK TABLES `matricula` WRITE;
/*!40000 ALTER TABLE `matricula` DISABLE KEYS */;
INSERT INTO `matricula` VALUES (1,NULL,'MATRICULADA','2026-11-23 20:34:33.394434',NULL,NULL,'admin',1,1,1),(2,NULL,'MATRICULADA','2026-11-23 20:34:33.686352',NULL,NULL,'admin',2,3,1),(3,NULL,'INSCRITA','2026-11-23 20:34:33.756722',NULL,NULL,'secretaria',3,NULL,1),(4,NULL,'MATRICULADA','2026-11-23 20:47:07.598241',NULL,NULL,'admin',11,4,2);
/*!40000 ALTER TABLE `matricula` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recibo`
--

DROP TABLE IF EXISTS `recibo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recibo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `anulado_por` varchar(50) DEFAULT NULL,
  `cajero` varchar(50) NOT NULL,
  `concepto` varchar(120) NOT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `fecha_anulacion` datetime(6) DEFAULT NULL,
  `metodo_pago` varchar(30) DEFAULT NULL,
  `monto` decimal(10,2) NOT NULL,
  `motivo_anulacion` varchar(200) DEFAULT NULL,
  `numero` varchar(30) NOT NULL,
  `tipo` varchar(20) DEFAULT NULL,
  `matricula_id` int NOT NULL,
  `recibo_origen_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKid0u3lcnh1rhlvq25h36rdff1` (`numero`),
  UNIQUE KEY `UKrohmmt68ptkvl55vk0qsbdrgf` (`recibo_origen_id`),
  KEY `FKtbfn8e903nxk0qv42lhx92qra` (`matricula_id`),
  CONSTRAINT `FK5wa55vcjp6yb3qo1qopn3vc6d` FOREIGN KEY (`recibo_origen_id`) REFERENCES `recibo` (`id`),
  CONSTRAINT `FKtbfn8e903nxk0qv42lhx92qra` FOREIGN KEY (`matricula_id`) REFERENCES `matricula` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recibo`
--

LOCK TABLES `recibo` WRITE;
/*!40000 ALTER TABLE `recibo` DISABLE KEYS */;
INSERT INTO `recibo` VALUES (1,NULL,'admin','Derecho de Matricula 2026','EMITIDO','2026-11-23 20:34:33.519374',NULL,'EFECTIVO',100.00,NULL,'REC-000001','INGRESO',1,NULL),(2,NULL,'admin','Mensualidad - Marzo (2026)','EMITIDO','2026-11-23 20:34:33.680360',NULL,'EFECTIVO',200.00,NULL,'REC-000002','INGRESO',1,NULL),(3,NULL,'admin','Derecho de Matricula 2026','EMITIDO','2026-11-23 20:34:33.719881',NULL,'TRANSFERENCIA',100.00,NULL,'REC-000003','INGRESO',2,NULL),(4,NULL,'admin','Derecho de Matricula 2026','EMITIDO','2026-11-23 20:47:11.626083',NULL,'EFECTIVO',100.00,NULL,'REC-000004','INGRESO',4,NULL),(5,NULL,'admin','Mensualidad - Marzo (2026)','EMITIDO','2026-11-23 20:47:16.061421',NULL,'EFECTIVO',200.00,NULL,'REC-000005','INGRESO',4,NULL);
/*!40000 ALTER TABLE `recibo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seccion`
--

DROP TABLE IF EXISTS `seccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seccion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `aula` varchar(30) DEFAULT NULL,
  `letra` varchar(2) NOT NULL,
  `turno` enum('MANANA','TARDE') NOT NULL,
  `vacantes_disponibles` int NOT NULL,
  `vacantes_maximas` int NOT NULL,
  `anio_escolar_id` int NOT NULL,
  `grado_id` int NOT NULL,
  `tutor_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKqj4s4byghnwem9dhd0sjpoqew` (`anio_escolar_id`,`grado_id`,`letra`),
  KEY `FKtreftiw4r4i227qrw4mqgxgl3` (`grado_id`),
  KEY `FKmvk7lsqyyiyjysaxjrovdyvb8` (`tutor_id`),
  CONSTRAINT `FK60ht6w2et41o9ri2vvsmlw5qy` FOREIGN KEY (`anio_escolar_id`) REFERENCES `anio_escolar` (`id`),
  CONSTRAINT `FKmvk7lsqyyiyjysaxjrovdyvb8` FOREIGN KEY (`tutor_id`) REFERENCES `docente` (`id`),
  CONSTRAINT `FKtreftiw4r4i227qrw4mqgxgl3` FOREIGN KEY (`grado_id`) REFERENCES `grado` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seccion`
--

LOCK TABLES `seccion` WRITE;
/*!40000 ALTER TABLE `seccion` DISABLE KEYS */;
INSERT INTO `seccion` VALUES (1,'Aula 1A','A','MANANA',18,20,1,1,1),(2,'Aula 1B','B','TARDE',19,20,1,1,NULL),(3,'Aula 2A','A','MANANA',20,20,1,2,2),(4,'Aula 2B','B','TARDE',20,20,1,2,NULL),(5,'Aula 3A','A','MANANA',20,20,1,3,3),(6,'Aula 3B','B','TARDE',20,20,1,3,NULL),(7,'Aula 4A','A','MANANA',30,30,1,4,4),(8,'Aula 4B','B','TARDE',30,30,1,4,NULL),(9,'Aula 4C','C','MANANA',2,2,1,4,4),(10,'Aula 5A','A','MANANA',30,30,1,5,1),(11,'Aula 5B','B','TARDE',30,30,1,5,NULL),(12,'Aula 6A','A','MANANA',30,30,1,6,2),(13,'Aula 6B','B','TARDE',30,30,1,6,NULL),(14,'Aula 7A','A','MANANA',30,30,1,7,3),(15,'Aula 7B','B','TARDE',30,30,1,7,NULL),(16,'Aula 8A','A','MANANA',30,30,1,8,4),(17,'Aula 8B','B','TARDE',30,30,1,8,NULL),(18,'Aula 9A','A','MANANA',30,30,1,9,1),(19,'Aula 9B','B','TARDE',30,30,1,9,NULL),(20,'Aula 10A','A','MANANA',30,30,1,10,2),(21,'Aula 10B','B','TARDE',30,30,1,10,NULL),(22,'Aula 11A','A','MANANA',30,30,1,11,3),(23,'Aula 11B','B','TARDE',30,30,1,11,NULL),(24,'Aula 12A','A','MANANA',30,30,1,12,4),(25,'Aula 12B','B','TARDE',30,30,1,12,NULL),(26,'Aula 13A','A','MANANA',30,30,1,13,1),(27,'Aula 13B','B','TARDE',30,30,1,13,NULL),(28,'Aula 14A','A','MANANA',30,30,1,14,2),(29,'Aula 14B','B','TARDE',30,30,1,14,NULL);
/*!40000 ALTER TABLE `seccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarifa`
--

DROP TABLE IF EXISTS `tarifa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tarifa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `monto_matricula` decimal(10,2) NOT NULL,
  `monto_mensualidad` decimal(10,2) NOT NULL,
  `nivel` enum('INICIAL','PRIMARIA','SECUNDARIA') NOT NULL,
  `anio_escolar_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK5cufuselue92torpaarxp1ge8` (`anio_escolar_id`,`nivel`),
  CONSTRAINT `FKbcvjohl0nnn1ugwkp9cr0d889` FOREIGN KEY (`anio_escolar_id`) REFERENCES `anio_escolar` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarifa`
--

LOCK TABLES `tarifa` WRITE;
/*!40000 ALTER TABLE `tarifa` DISABLE KEYS */;
INSERT INTO `tarifa` VALUES (1,100.00,200.00,'INICIAL',1),(2,100.00,200.00,'PRIMARIA',1),(3,100.00,200.00,'SECUNDARIA',1);
/*!40000 ALTER TABLE `tarifa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `activo` bit(1) DEFAULT NULL,
  `nombre_completo` varchar(100) DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `rol` enum('ADMIN','SECRETARIA') DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK863n1y3x0jalatoir4325ehal` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,_binary '','Director General','$2a$10$nqwkQFcMH2y5M.lFFA4k9e8ftx9.zwHKimRbU4q1XQJ6dLSZlU3lC','ADMIN','admin'),(2,_binary '','Secretaria Academica','$2a$10$M18i15NiKZU32cQxCTh54OTsP64feGN.JGA/c0FEi3M.jLhLpT2.a','SECRETARIA','secretaria');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-24 16:37:06
