-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: albadb
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `historia_clinica`
--

DROP TABLE IF EXISTS `historia_clinica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historia_clinica` (
  `id_historia_clinica` int NOT NULL AUTO_INCREMENT,
  `id_paciente` int NOT NULL,
  `id_medico` int NOT NULL,
  `condicion_medica` varchar(50) DEFAULT NULL,
  `tratamiento` varchar(50) DEFAULT NULL,
  `observacion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_historia_clinica`,`id_paciente`),
  KEY `FK_HISTORIA_CLINICA_PACIENTES` (`id_paciente`),
  KEY `FK_HISTORIA_CLINICA_MEDICOS` (`id_medico`),
  CONSTRAINT `FK_HISTORIA_CLINICA_MEDICOS` FOREIGN KEY (`id_medico`) REFERENCES `medicos` (`id_medico`),
  CONSTRAINT `FK_HISTORIA_CLINICA_PACIENTES` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historia_clinica`
--

LOCK TABLES `historia_clinica` WRITE;
/*!40000 ALTER TABLE `historia_clinica` DISABLE KEYS */;
INSERT INTO `historia_clinica` VALUES (1,1,1,'Asma','Broncodilatadores',''),(2,2,8,'Hipotiroidismo','Broncodilatadores',''),(3,3,12,'SOP','Anticonceptivos orales',''),(4,4,6,'Dermatitis atópica','dupilumab',''),(5,5,27,'HPB','finasterida y dutasterida',''),(6,6,27,'Litiasis renal','tamsulosina',''),(7,7,5,'Hipertensión Arterial','',''),(8,8,14,'VRS','paracetamol',''),(9,9,25,'Escoliosis ','',''),(10,10,2,'DTAV','broncodilatadores',''),(11,11,16,'EPOC','corticosteroides',''),(12,12,16,'TB','pirazinamida',''),(13,13,17,'Epilepsia','carbamazepina',''),(14,14,12,'Endometriosis','progestágenos',''),(15,15,6,'Psoriasis','Fototerapia',''),(16,16,1,'Anafilaxia','Epinefrina ',''),(17,17,23,'Luxación','Rehabilitación',''),(18,18,26,'ITB','ciprofloxacino',''),(19,19,13,'Colestasis','Ácido ursodesoxicólico',''),(20,20,17,'TEA','Análisis Conductual Aplicado',''),(21,21,2,'Cardiomiopatía isquémica','ácido acetilsalicílico',''),(22,22,10,'TVP','HBPM',NULL),(23,24,10,'Tromboflebitis','naproxeno',NULL);
/*!40000 ALTER TABLE `historia_clinica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicos`
--

DROP TABLE IF EXISTS `medicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicos` (
  `id_medico` int NOT NULL AUTO_INCREMENT,
  `matricula` int NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `id_especialidad` int NOT NULL,
  `id_obra_social` int NOT NULL,
  `tel` int NOT NULL,
  PRIMARY KEY (`id_medico`,`matricula`),
  KEY `FK_MEDICOS_ESPECIALIDAD` (`id_especialidad`),
  KEY `FK_MEDICOS_OBRA_SOCIAL` (`id_obra_social`),
  CONSTRAINT `FK_MEDICOS_ESPECIALIDAD` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidad` (`id_especialidad`),
  CONSTRAINT `FK_MEDICOS_OBRA_SOCIAL` FOREIGN KEY (`id_obra_social`) REFERENCES `obra_social` (`id_obra_social`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicos`
--

LOCK TABLES `medicos` WRITE;
/*!40000 ALTER TABLE `medicos` DISABLE KEYS */;
INSERT INTO `medicos` VALUES (1,57697,'Santiago','Fernández',1,5,1154849869),(2,96967,'Valentina','Martínez',2,9,1125897845),(3,35887,'Matías','Gómez',3,8,1123689584),(4,142198,'Lucía','Rodríguez',4,7,1125489632),(5,154214,'Facundo','Pérez',5,1,1158954758),(6,42678,'Camila','López',6,2,1168944458),(7,88881,'Tomás','Díaz',7,42,1125522658),(8,57697,'Sofía','García',8,25,1123255569),(9,290389,'Nicolás','González',9,14,1144849587),(10,322542,'Abril','Torres',10,36,1122548893),(11,196423,'Juan Cruz','Ramírez',11,38,1122563398),(12,230238,'María Belén','Silva',12,4,1154844475),(13,58453,'Franco','Herrera',13,8,1196333658),(14,358965,'Florencia','Alonso',14,9,1148798966),(15,152658,'Florencia','Ruiz',15,41,1155558847),(16,351456,'Micaela','Medina',16,10,1135895955),(17,48569,'Leandro','Castro',17,12,1189855587),(18,53658,'Alfonso','Ortíz',18,40,1177844487),(19,32548,'Ignacio','Sánchez',19,2,1178987878),(20,126984,'Romina','Acosta',20,2,1178544425),(21,365894,'Fernando','Molina',21,7,1152455569),(22,54781,'Rocío','Romero',22,5,1148778789),(23,235689,'Gabriel','Suárez',23,19,1142447789),(24,290845,'Natalia','Fernández',24,13,1147884589),(25,52668,'Marcos','Rosales',25,17,1165784131),(26,45699,'Andrea','Sosa',26,31,1154895653),(27,198549,'Lucas','Benítez',27,39,1165569999);
/*!40000 ALTER TABLE `medicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pacientes`
--

DROP TABLE IF EXISTS `pacientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pacientes` (
  `id_paciente` int NOT NULL AUTO_INCREMENT,
  `dni` int NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `id_obra_social` int NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `sexo` enum('F','M') NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `tel` int NOT NULL,
  `direccion` varchar(50) NOT NULL,
  PRIMARY KEY (`id_paciente`,`dni`),
  KEY `FK_PACIENTES_OBRA_SOCIAL` (`id_obra_social`),
  CONSTRAINT `FK_PACIENTES_OBRA_SOCIAL` FOREIGN KEY (`id_obra_social`) REFERENCES `obra_social` (`id_obra_social`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pacientes`
--

LOCK TABLES `pacientes` WRITE;
/*!40000 ALTER TABLE `pacientes` DISABLE KEYS */;
INSERT INTO `pacientes` VALUES (1,40259368,'Julia','Santos Pereira',3,'1996-08-05','F','pereira453@gmail.com',1158968741,'Coronilla 6531'),(2,25212049,'Cintia','Lima Ferreira',25,'1991-11-26','F','kelil95412@gmail.com',1152589645,'San Martín 835'),(3,21387828,'Ana','Diaz',42,'1973-12-06','F','vavika4783@gmail.com',1125489625,'Falucho 856'),(4,66604898,'Carlos','Barros ',8,'1979-03-04','M','temiti1634@gmail.com',1125894368,'Chaco 342'),(5,53574538,'Sofía ','Pintos',9,'1979-03-04','F','gagix76023@gmail.com',1152698574,'Florencio Varela 2581'),(6,59360089,'Joaquín ','Olivera',14,'1973-12-06','M','giviwid409@gmail.com',1147896321,'Sobremonte 2857'),(7,47767841,'Luan','Silva Araujo',32,'1993-03-12','M','bamovix113@gmail.com',1111547896,'San Luis 1952'),(8,63687253,'Esteban','Bailey',27,'1975-09-01','M','wikakip240@gmail.com',1123366987,'Pringles 868'),(9,27973343,'Diego ','Gutiérrez ',40,'1996-11-04','M','fowaho7309@gmail.com',1147484642,'Cordoba 538'),(10,57575500,'Sara','Silva',36,'1990-11-03','F','xisoxag189@gmail.com',1123699895,'Acosta Mariano 986'),(11,67966281,'Lara','Mancini',29,'1990-11-03','F','dopipom975@gmail.com',1122547896,'Cipriano Reyes 2794'),(12,44771748,'Víctor','Ramos',20,'1993-03-12','M','nahex66834@gmail.com',1121789585,'Dr. Juan Bautista Justo 230'),(13,36549828,'Daniela ','Mazzanti',8,'1975-09-01','F','tofet55677@gmail.com',1133156262,'Fructuoso Rivera 3230'),(14,34551027,'Fabricio','Romano',8,'1973-12-06','M','mijer99066@gmail.com',1155896363,'Pueyrredon 719'),(15,45715295,'Erica','Ríos ',7,'1996-08-05','F','bocac69711@outlook.com',1145858582,'Amoedo 564'),(16,35464641,'Mariana ','Berggren',16,'1991-11-26','F','bogix76590@gmail.com',1155554878,'Santa Rosa 5210'),(17,28305946,'Juan','Roca',14,'1975-09-01','M','fodacod989@yahoo.com',1133669584,'Independencia 3521'),(18,18945943,'Jennifer','López ',42,'1997-08-27','F','jlo1325@gmail.com',1144788552,'Rawson 1245'),(19,17158176,'Ignacio','Toledo',37,'1975-09-01','M','toledo2134@gmail.com',1145663944,'Chacabuco 2161'),(20,40641857,'Juan Pablo ','Pedernera',22,'1997-08-27','M','jpedernera8954@gmail.com',1188587995,'Avenida Corrientes 2326'),(21,19845694,'Mauricio','Medina',27,'1996-11-04','M','mmedina64478@gmail.com',1144855969,'Av Hipolito Yrigoyen 3948'),(22,19025369,'Adriana','Visconti',40,'1970-07-04','F','adrianavisconti@gmail.com',1154879600,'Albarellos 254'),(24,24689005,'Andrés','Mansilla',39,'1976-11-27','M','am12387@outlook.com',1158004780,'Don Bosco 3532');
/*!40000 ALTER TABLE `pacientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turnos`
--

DROP TABLE IF EXISTS `turnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turnos` (
  `id_turno` int NOT NULL AUTO_INCREMENT,
  `id_paciente` int NOT NULL,
  `id_medico` int NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `asistencia` enum('s','n') DEFAULT NULL,
  PRIMARY KEY (`id_turno`,`id_paciente`),
  KEY `FK_TURNOS_PACIENTES` (`id_paciente`),
  KEY `FK_TURNOS_MEDICOS` (`id_medico`),
  CONSTRAINT `FK_TURNOS_MEDICOS` FOREIGN KEY (`id_medico`) REFERENCES `medicos` (`id_medico`),
  CONSTRAINT `FK_TURNOS_PACIENTES` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id_paciente`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turnos`
--

LOCK TABLES `turnos` WRITE;
/*!40000 ALTER TABLE `turnos` DISABLE KEYS */;
INSERT INTO `turnos` VALUES (2,4,10,'2024-03-26','14:30:00',NULL),(3,4,10,'2024-03-26','15:30:00',NULL),(4,1,5,'2024-03-26','09:30:00',NULL),(5,3,5,'2024-03-26','08:20:00',NULL),(6,21,5,'2024-03-26','08:40:00',NULL),(7,12,5,'2024-03-26','09:00:00',NULL),(8,20,5,'2024-03-26','09:50:00',NULL),(9,3,5,'2024-03-26','10:20:00',NULL),(10,12,5,'2024-03-26','10:40:00',NULL),(11,10,5,'2024-03-26','11:00:00',NULL),(12,18,5,'2024-03-26','11:20:00',NULL),(13,18,5,'2024-03-26','11:40:00',NULL),(14,13,5,'2024-03-26','12:00:00',NULL),(15,2,5,'2024-03-26','12:30:00',NULL),(16,4,5,'2024-03-26','13:00:00',NULL),(17,5,5,'2024-03-26','13:20:00',NULL),(18,18,5,'2024-03-26','13:40:00',NULL),(19,19,5,'2024-03-26','14:00:00',NULL),(20,11,5,'2024-03-26','14:20:00',NULL),(21,12,5,'2024-03-26','14:40:00',NULL),(22,20,5,'2024-03-26','15:00:00',NULL),(23,21,5,'2024-03-26','15:20:00',NULL),(24,10,5,'2024-03-26','15:40:00',NULL),(31,22,10,'2024-03-30','09:40:00',NULL),(32,24,10,'2024-03-30','10:40:00',NULL);
/*!40000 ALTER TABLE `turnos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-25  3:48:07
