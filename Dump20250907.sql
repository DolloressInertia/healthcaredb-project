-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: healthcaredb
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `AppointmentID` int NOT NULL AUTO_INCREMENT,
  `PatientID` int DEFAULT NULL,
  `AppointmentDate` date DEFAULT NULL,
  `AppointmentTime` time DEFAULT NULL,
  `Reason` text,
  `Status` enum('Scheduled','Completed','Cancelled') DEFAULT NULL,
  PRIMARY KEY (`AppointmentID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patients` (`PatientID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,'2024-11-28','09:00:00','General Checkup','Scheduled'),(2,2,'2024-11-29','10:30:00','Dental Cleaning','Scheduled'),(3,3,'2024-12-01','11:00:00','Routine Checkup','Completed'),(4,4,'2024-12-02','13:00:00','Eye Exam','Cancelled'),(5,5,'2024-12-05','15:00:00','Blood Test','Scheduled'),(6,6,'2024-12-06','09:30:00','Annual Physical','Completed'),(7,7,'2024-12-07','10:00:00','Mental Health Consultation','Scheduled'),(8,8,'2024-12-10','11:15:00','Follow-up Appointment','Scheduled'),(9,9,'2024-12-11','14:00:00','X-ray','Cancelled'),(10,10,'2024-12-12','08:45:00','Vaccination','Scheduled'),(11,11,'2024-12-13','09:30:00','General Checkup','Completed'),(12,12,'2024-12-14','10:15:00','Physiotherapy Session','Scheduled'),(13,13,'2024-12-15','13:00:00','Routine Checkup','Scheduled'),(14,14,'2024-12-16','14:30:00','Blood Pressure Check','Cancelled'),(15,15,'2024-12-17','08:00:00','Dental Cleaning','Scheduled'),(16,16,'2024-12-18','09:00:00','Mental Health Consultation','Completed'),(17,17,'2024-12-19','10:00:00','Skin Check','Scheduled'),(18,18,'2024-12-20','11:30:00','Eye Exam','Completed'),(19,19,'2024-12-21','13:00:00','Routine Checkup','Scheduled'),(20,20,'2024-12-22','15:30:00','Follow-up Appointment','Cancelled'),(21,21,'2024-12-23','09:00:00','Flu Shot','Scheduled'),(22,22,'2024-12-24','10:30:00','Blood Test','Scheduled'),(23,23,'2024-12-25','11:00:00','Physical Therapy','Completed'),(24,24,'2024-12-26','14:00:00','Dental Cleaning','Scheduled'),(25,25,'2024-12-27','15:30:00','Vaccination','Cancelled'),(26,26,'2024-12-28','08:00:00','General Checkup','Scheduled'),(27,27,'2024-12-29','09:30:00','Routine Checkup','Scheduled'),(28,28,'2024-12-30','11:00:00','Mental Health Consultation','Completed'),(29,29,'2025-01-02','13:00:00','Eye Exam','Scheduled'),(30,30,'2025-01-03','14:30:00','Follow-up Appointment','Scheduled'),(31,31,'2025-01-04','09:00:00','Skin Check','Cancelled'),(32,32,'2025-01-05','10:00:00','X-ray','Scheduled'),(33,33,'2025-01-06','11:00:00','Dental Cleaning','Scheduled'),(34,34,'2025-01-07','13:30:00','General Checkup','Cancelled'),(35,35,'2025-01-08','14:00:00','Routine Checkup','Scheduled'),(36,36,'2025-01-09','09:30:00','Vaccination','Completed'),(37,37,'2025-01-10','10:00:00','Blood Pressure Check','Scheduled'),(38,38,'2025-01-11','13:30:00','Flu Shot','Scheduled'),(39,39,'2025-01-12','14:30:00','Mental Health Consultation','Cancelled'),(40,40,'2025-01-13','09:00:00','Annual Physical','Completed'),(41,41,'2025-01-14','10:30:00','Eye Exam','Scheduled'),(42,42,'2025-01-15','11:00:00','Follow-up Appointment','Scheduled'),(43,43,'2025-01-16','13:30:00','Dental Cleaning','Completed'),(44,44,'2025-01-17','15:00:00','General Checkup','Scheduled'),(45,45,'2025-01-18','08:30:00','Blood Test','Scheduled'),(46,46,'2025-01-19','09:00:00','Routine Checkup','Cancelled'),(47,47,'2025-01-20','10:00:00','X-ray','Scheduled'),(48,48,'2025-01-21','13:00:00','Flu Shot','Scheduled'),(49,49,'2025-01-22','14:30:00','Mental Health Consultation','Completed'),(50,50,'2025-01-23','15:00:00','Physical Therapy','Scheduled');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `DoctorID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `PhoneNumber` varchar(15) DEFAULT NULL,
  `BirthDate` date DEFAULT NULL,
  `Specialty` varchar(100) DEFAULT NULL,
  `Qualification` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`DoctorID`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Podshobegim','Gulomsho','555-123-4567','1975-08-14','gynecologist','MD'),(2,'Dr. Bob','Smith','555-234-5678','1980-03-15','Pulmonologist','MBBS'),(3,'Dr. Clara','Zhang','555-345-6789','1988-09-30','Dermatologist','DO'),(4,'Dr. Emily','Williams','555-456-7890','1992-02-17','Neurologist','PhD'),(5,'Dr. Daniel','Brown','555-567-8901','1985-11-10','Orthopedic Surgeon','MBChB'),(6,'Dr. Sophia','Davis','555-678-9012','1982-06-22','Ophthalmologist','MD'),(7,'Dr. Matthew','Martinez','555-789-0123','1978-01-15','Pediatrician','MD'),(8,'Dr. Olivia','Garcia','555-890-1234','1990-12-05','Endocrinologist','PA'),(9,'Dr. Jacob','Miller','555-901-2345','1986-08-30','Gastroenterologist','MD'),(10,'Dr. Isabella','Taylor','555-012-3456','1993-04-12','Urologist','MD'),(11,'Dr. Liam','Hernandez','555-123-4568','1989-05-03','Plastic Surgeon','MD'),(12,'Dr. Ava','Moore','555-234-5679','1984-02-11','Rheumatologist','DO'),(13,'Dr. Lucas','Jackson','555-345-6780','1991-03-25','Oncologist','PA'),(14,'Dr. Mia','Lee','555-456-7891','1994-07-21','Psychiatrist','MBBS'),(15,'Dr. Mason','White','555-567-8902','1981-09-10','Obstetrician','PhD'),(16,'Dr. Chloe','Harris','555-678-9013','1992-01-29','Allergist','DO'),(17,'Dr. Alexander','Young','555-789-0124','1987-06-18','Nephrologist','MD'),(18,'Dr. Charlotte','King','555-890-1235','1983-12-02','Dermatologist','PhD'),(19,'Dr. Benjamin','Scott','555-901-2346','1995-09-17','General Practitioner','MD'),(20,'Dr. Elizabeth','Adams','555-012-3457','1980-11-05','Cardiologist','MD'),(21,'Dr. Daniel','Nelson','555-123-4569','1993-02-20','Pediatrician','PhD'),(22,'Dr. Samuel','Baker','555-234-5680','1990-05-14','Pulmonologist','PA'),(23,'Dr. Grace','Gonzalez','555-345-6781','1987-03-04','Gastroenterologist','MBBS'),(24,'Dr. Ryan','Wilson','555-456-7892','1995-10-22','Orthopedic Surgeon','MD'),(25,'Dr. Lily','Sanchez','555-567-8903','1986-07-16','Ophthalmologist','MBBS'),(26,'Dr. Aiden','Perez','555-678-9014','1983-12-09','Neurochirurgist','MD'),(27,'Dr. Stella','Roberts','555-789-0125','1992-10-03','Endocrinologist','MD'),(28,'Dr. Sebastian','Collins','555-890-1236','1984-11-13','Obstetrician','PhD'),(29,'Dr. Hannah','Stewart','555-901-2347','1981-08-05','Plastic Surgeon','DO'),(30,'Dr. Noah','Morris','555-012-3458','1994-12-12','Rheumatologist','MD'),(31,'Dr. Evelyn','Cook','555-123-4570','1986-05-28','Oncologist','MD'),(32,'Dr. Dylan','Parker','555-234-5681','1990-09-15','General Practitioner','MD'),(33,'Dr. Lily','Ross','555-345-6782','1993-04-25','Nephrologist','MD'),(34,'Dr. Mason','Scott','555-456-7893','1992-06-30','Psychiatrist','MD'),(35,'Dr. Chloe','Graham','555-567-8904','1982-02-07','Allergist','PA'),(36,'Dr. Scarlett','Green','555-678-9015','1988-01-19','Urologist','MD'),(37,'Dr. Sebastian','Carter','555-789-0126','1994-03-22','Dermatologist','MD'),(38,'Dr. Julia','Bennett','555-890-1237','1987-11-06','Cardiologist','MD'),(39,'Dr. Thomas','Miller','555-901-2348','1990-12-14','Orthopedic Surgeon','DO'),(40,'Dr. Arthur','Gonzalez','555-012-3459','1995-08-24','Pediatrician','MD'),(41,'Dr. Audrey','Simpson','555-123-4571','1986-06-17','Pulmonologist','PhD'),(42,'Dr. Ava','Gomez','555-234-5682','1982-05-11','General Practitioner','MD'),(43,'Dr. Carter','James','555-345-6783','1989-02-28','Endocrinologist','DO'),(44,'Dr. Victoria','Wright','555-456-7894','1985-03-09','Plastic Surgeon','MD'),(45,'Dr. Katherine','Lopez','555-567-8905','1993-09-01','Rheumatologist','MD'),(46,'Dr. Olivia','Hall','555-678-9016','1984-10-12','Nephrologist','MD'),(47,'Dr. Michael','Garcia','555-789-0127','1990-01-07','Neurochirurgist','MD'),(48,'Dr. Eleanor','Allen','555-890-1238','1995-07-21','Gastroenterologist','MD'),(49,'Dr. Isaac','Hernandez','555-901-2349','1983-09-14','Dermatologist','MD'),(50,'Dr. Penelope','Mitchell','555-012-3460','1992-05-25','Urologist','PhD'),(51,'Dr. Julian','King','555-123-4572','1987-10-03','Ophthalmologist','MD');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `herbs`
--

DROP TABLE IF EXISTS `herbs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `herbs` (
  `HerbID` int NOT NULL AUTO_INCREMENT,
  `HerbName` varchar(200) DEFAULT NULL,
  `Description` text,
  `Properties` text,
  `SupplierID` int DEFAULT NULL,
  `HerbCost` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`HerbID`),
  KEY `SupplierID` (`SupplierID`),
  CONSTRAINT `herbs_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `suppliers` (`SupplierID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `herbs`
--

LOCK TABLES `herbs` WRITE;
/*!40000 ALTER TABLE `herbs` DISABLE KEYS */;
INSERT INTO `herbs` VALUES (101,'Chamomile','Relaxing herb','Anti-inflammatory',1,10.00),(102,'Mint','Cooling herb','Digestive aid',2,15.00),(103,'Lavender','Calming herb','Stress relief',3,12.00),(104,'Ginger','Spicy herb','Digestive aid',4,20.00),(105,'Turmeric','Yellow root','Anti-inflammatory',5,25.00),(106,'Echinacea','Immunity booster','Cold and flu prevention',6,18.00),(107,'Peppermint','Minty herb','Digestive aid',7,14.00),(108,'Lemon Balm','Citrus herb','Calming and soothing',8,17.00),(109,'Rosemary','Fragrant herb','Memory enhancement',9,22.00),(110,'Thyme','Aromatic herb','Antibacterial',10,13.00),(111,'Ashwagandha','Adaptogen herb','Stress and anxiety reduction',11,30.00),(112,'Oregano','Herb with strong flavor','Antioxidant properties',12,19.00),(113,'Basil','Fresh herb','Anti-inflammatory',13,16.00),(114,'Sage','Aromatic herb','Improves digestion',14,11.00),(115,'Dandelion','Common weed','Liver detoxification',15,28.00),(116,'Ginseng','Root herb','Energy and stamina booster',16,35.00),(117,'Holy Basil','Sacred herb','Stress reduction',17,27.00),(118,'St. Johns Wort','Healing herb','Mood booster',18,21.00),(119,'Fennel','Culinary herb','Digestive support',19,14.00),(120,'Valerian','Sleep herb','Sedative and calming',20,26.00),(121,'Cardamom','Spicy herb','Digestive support',21,23.00),(122,'Nettle','Wild herb','Rich in nutrients',22,12.00),(123,'Chili Pepper','Spicy herb','Pain relief',23,29.00),(124,'Garlic','Strong-smelling herb','Immune booster',24,10.00),(125,'Cinnamon','Sweet spice','Anti-inflammatory',25,18.00),(126,'Clove','Fragrant herb','Antioxidant properties',26,16.00),(127,'Licorice Root','Sweet herb','Respiratory health',27,24.00),(128,'Alfalfa','Leafy herb','Rich in vitamins',28,15.00),(129,'Yarrow','Medicinal herb','Healing and wound care',29,22.00),(130,'Elderberry','Berry plant','Cold and flu remedy',30,33.00),(131,'Black Pepper','Pungent spice','Digestion aid',31,11.00),(132,'Hops','Bitter herb','Relaxation and sleep',32,19.00),(133,'Chicory','Root herb','Liver support',33,17.00),(134,'Aloe Vera','Succulent plant','Skin healing',34,12.00),(135,'Marjoram','Herb with strong aroma','Antioxidant properties',35,13.00),(136,'Parsley','Fresh herb','Rich in vitamins and minerals',36,8.00),(137,'Mullein','Tall herb','Respiratory support',37,20.00),(138,'Kava','Tropical plant','Relaxation and stress relief',38,29.00),(139,'Damiana','Small shrub','Mood enhancement',39,30.00),(140,'Catnip','Herb for cats','Stress relief for pets',40,12.00),(141,'Motherwort','Medicinal herb','Women health',41,22.00),(142,'Angelica','Sweet-smelling herb','Digestive health',42,21.00),(143,'Arnica','Flowering herb','Pain relief',43,24.00),(144,'Burdock Root','Root herb','Detoxification',44,16.00),(145,'Feverfew','Medicinal herb','Headache relief',45,18.00),(146,'Comfrey','Healing herb','Wound healing',46,20.00),(147,'Coriander','Culinary herb','Digestion aid',47,14.00),(148,'Anise','Licorice-flavored herb','Digestive support',48,22.00),(149,'Yohimbe','Tree bark','Aphrodisiac properties',49,28.00),(150,'Ginkgo Biloba','Herb for memory','Cognitive function improvement',50,25.00);
/*!40000 ALTER TABLE `herbs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicalhistory`
--

DROP TABLE IF EXISTS `medicalhistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicalhistory` (
  `MedicalHistoryID` int NOT NULL AUTO_INCREMENT,
  `PatientID` int DEFAULT NULL,
  `Illness` varchar(255) DEFAULT NULL,
  `TreatmentGiven` text,
  `TreatmentTime` datetime DEFAULT NULL,
  `Allergies` text,
  `TreatmentResult` text,
  PRIMARY KEY (`MedicalHistoryID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `medicalhistory_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patients` (`PatientID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicalhistory`
--

LOCK TABLES `medicalhistory` WRITE;
/*!40000 ALTER TABLE `medicalhistory` DISABLE KEYS */;
INSERT INTO `medicalhistory` VALUES (51,1,'Diabetes','Insulin Therapy','2024-11-01 10:00:00','None','Stable'),(52,2,'Hypertension','Blood Pressure Medications','2024-11-02 11:00:00','Peanuts','Improved'),(53,3,'Asthma','Inhaler Therapy','2024-11-03 12:00:00','Dust','Controlled'),(54,4,'Migraine','Pain Relievers','2024-11-04 09:30:00','None','Relieved'),(55,5,'Anxiety','Cognitive Behavioral Therapy','2024-11-05 13:00:00','None','Improved'),(56,6,'Arthritis','Joint Pain Medications','2024-11-06 14:00:00','None','Stable'),(57,7,'Eczema','Topical Creams','2024-11-07 10:30:00','None','Managed'),(58,8,'Influenza','Antiviral Medications','2024-11-08 16:00:00','Eggs','Recovered'),(59,9,'Pneumonia','Antibiotics','2024-11-09 08:00:00','None','Stable'),(60,10,'Heart Disease','Beta-blockers','2024-11-10 09:00:00','Shellfish','Controlled'),(61,11,'Obesity','Weight Loss Program','2024-11-11 11:30:00','None','Ongoing'),(62,12,'Gastritis','Antacids','2024-11-12 15:30:00','Milk','Improved'),(63,13,'Sinusitis','Nasal Sprays','2024-11-13 14:00:00','None','Recovered'),(64,14,'Tuberculosis','Antibiotics','2024-11-14 10:15:00','None','Stable'),(65,15,'Gout','Anti-inflammatory Drugs','2024-11-15 12:00:00','None','Improved'),(66,16,'Chronic Fatigue Syndrome','Vitamin Supplements','2024-11-16 13:00:00','None','Ongoing'),(67,17,'Kidney Stones','Pain Medications','2024-11-17 11:30:00','None','Recovered'),(68,18,'Celiac Disease','Gluten-Free Diet','2024-11-18 16:00:00','None','Controlled'),(69,19,'Panic Disorder','Antidepressants','2024-11-19 14:30:00','None','Improved'),(70,20,'COPD','Inhalers','2024-11-20 13:00:00','None','Stable'),(71,21,'Psoriasis','Topical Steroids','2024-11-21 09:00:00','None','Managed'),(72,22,'Parkinson\'s Disease','Dopamine Agonists','2024-11-22 08:00:00','None','Stable'),(73,23,'Bipolar Disorder','Mood Stabilizers','2024-11-23 15:30:00','None','Controlled'),(74,24,'Chronic Bronchitis','Bronchodilators','2024-11-24 12:00:00','None','Stable'),(75,25,'Schizophrenia','Antipsychotics','2024-11-25 13:00:00','None','Stable'),(76,26,'Multiple Sclerosis','Immunotherapy','2024-11-26 10:30:00','None','Stable'),(77,27,'Hepatitis B','Antiviral Drugs','2024-11-27 14:30:00','None','Controlled'),(78,28,'Fibromyalgia','Pain Management','2024-11-28 09:30:00','None','Improved'),(79,29,'Sickle Cell Anemia','Pain Relief Medications','2024-11-29 16:00:00','None','Stable'),(80,30,'HIV/AIDS','Antiretroviral Therapy','2024-11-30 11:30:00','None','Stable'),(81,31,'Thyroid Disorder','Thyroid Medications','2024-12-01 13:00:00','None','Controlled'),(82,32,'Gallstones','Surgery','2024-12-02 08:30:00','None','Recovered'),(83,33,'Osteoporosis','Calcium Supplements','2024-12-03 10:00:00','None','Stable'),(84,34,'Autism Spectrum Disorder','Behavioral Therapy','2024-12-04 11:00:00','None','Improved'),(85,35,'Acid Reflux','Proton Pump Inhibitors','2024-12-05 12:00:00','None','Stable'),(86,36,'SLE (Systemic Lupus Erythematosus)','Immunosuppressive Medications','2024-12-06 14:30:00','None','Stable'),(87,37,'Epilepsy','Anti-seizure Medications','2024-12-07 15:30:00','None','Controlled'),(88,38,'Sleep Apnea','CPAP Therapy','2024-12-08 10:30:00','None','Stable'),(89,39,'Menieres Disease','Diuretics','2024-12-09 13:30:00','None','Managed'),(90,40,'Hernia','Surgery','2024-12-10 12:00:00','None','Recovered'),(91,41,'Chronic Sinusitis','Antibiotics','2024-12-11 14:00:00','None','Stable'),(92,42,'Depression','Antidepressants','2024-12-12 13:30:00','None','Improved'),(93,43,'Mouth Ulcers','Topical Ointments','2024-12-13 15:00:00','None','Recovered'),(94,44,'Gallbladder Disease','Surgery','2024-12-14 09:00:00','None','Recovered'),(95,45,'Chronic Kidney Disease','Dialysis','2024-12-15 10:00:00','None','Stable'),(96,46,'Alzheimers Disease','Memory Support Medications','2024-12-16 13:00:00','None','Stable'),(97,47,'Mumps','Pain Medications','2024-12-17 14:30:00','None','Recovered'),(98,48,'Chickenpox','Antiviral Medications','2024-12-18 16:00:00','None','Recovered'),(99,49,'Hemorrhoids','Topical Creams','2024-12-19 11:30:00','None','Improved'),(100,50,'Dengue Fever','Hydration Therapy','2024-12-20 10:00:00','None','Recovered'),(101,1,'Flu','Tamiflu','2024-11-01 08:30:00','None','Recovered after 5 days'),(102,2,'Pneumonia','Antibiotics, Oxygen therapy','2024-11-02 10:00:00','Penicillin','Condition improving'),(103,3,'Migraine','Ibuprofen, Rest','2024-11-03 14:15:00','None','Relief after 2 hours'),(104,4,'Hypertension','Lisinopril','2024-11-04 09:00:00','None','Blood pressure stabilized'),(105,5,'Asthma','Inhaler, Nebulizer','2024-11-05 11:45:00','Dust','Symptoms reduced'),(106,6,'Diabetes','Insulin therapy','2024-11-06 13:30:00','None','Blood sugar controlled'),(107,7,'Stomach Ulcer','Omeprazole','2024-11-07 16:00:00','None','Pain subsided'),(108,8,'Back pain','Physical therapy, Painkillers','2024-11-08 17:00:00','None','Improvement after 3 sessions'),(109,9,'Cold','Rest, Hydration','2024-11-09 08:00:00','None','Recovered in 4 days'),(110,10,'Tonsillitis','Antibiotics','2024-11-10 12:00:00','Penicillin','Recovery within a week'),(111,11,'Chickenpox','Antihistamines','2024-11-11 10:30:00','None','Rash diminished'),(112,12,'Allergic Rhinitis','Antihistamines','2024-11-12 14:00:00','Pollen','Symptoms alleviated'),(113,13,'Constipation','Laxatives, Increased water intake','2024-11-13 13:00:00','None','Relief after 2 days'),(114,14,'Sinusitis','Nasal spray, Antibiotics','2024-11-14 15:45:00','None','Symptoms improved'),(115,15,'Cough','Cough syrup','2024-11-15 11:00:00','None','Cough reduced'),(116,16,'Influenza','Rest, Hydration, Antiviral medication','2024-11-16 09:00:00','None','Recovery within a week'),(117,17,'Anxiety','Therapy, Antidepressants','2024-11-17 14:00:00','None','Feeling more stable'),(118,18,'Sore throat','Antibiotics, Painkillers','2024-11-18 08:30:00','None','Symptoms subsided'),(119,19,'Skin Rash','Corticosteroid cream','2024-11-19 10:00:00','None','Cleared after 3 days'),(120,20,'Gastritis','Antacids, Avoiding spicy food','2024-11-20 17:15:00','None','Condition improved'),(121,21,'Bronchitis','Cough syrup, Bronchodilators','2024-11-21 12:45:00','None','Cough reduced'),(122,22,'Depression','Antidepressants, Therapy','2024-11-22 09:00:00','None','Feeling less fatigued'),(123,23,'Urinary Tract Infection','Antibiotics','2024-11-23 08:15:00','None','Recovered in 4 days'),(124,24,'Chronic Fatigue Syndrome','Lifestyle changes, Rest','2024-11-24 14:30:00','None','Fatigue slightly reduced'),(125,25,'Tinnitus','Sound therapy, Stress management','2024-11-25 13:00:00','None','Symptoms improved'),(126,26,'Arthritis','Painkillers, Physical therapy','2024-11-26 16:00:00','None','Mobility improved'),(127,27,'Conjunctivitis','Eye drops','2024-11-27 11:45:00','None','Recovered in 5 days'),(128,28,'Vertigo','Vestibular rehabilitation','2024-11-28 15:00:00','None','Symptoms reduced'),(129,29,'Cold Sores','Antiviral medication','2024-11-29 08:00:00','None','Healed within 4 days'),(130,30,'Peptic Ulcer','Proton pump inhibitors','2024-11-30 13:30:00','None','Symptoms eased'),(131,31,'Chronic Migraine','Painkillers, Preventative medication','2024-12-01 12:00:00','None','Reduced frequency'),(132,32,'Epilepsy','Anticonvulsants','2024-12-02 09:30:00','None','Seizure free for 6 months'),(133,33,'Gout','Colchicine','2024-12-03 11:00:00','None','Pain reduced'),(134,34,'Panic Disorder','Cognitive behavioral therapy, Antidepressants','2024-12-04 14:00:00','None','Symptoms controlled'),(135,35,'HIV','Antiretroviral therapy','2024-12-05 13:30:00','None','Viral load suppressed'),(136,36,'Anemia','Iron supplements','2024-12-06 10:15:00','None','Iron levels normalized'),(137,37,'Cholesterol','Statins','2024-12-07 17:00:00','None','Cholesterol lowered'),(138,38,'Fibromyalgia','Pain management, Exercise','2024-12-08 16:00:00','None','Pain reduced'),(139,39,'Obesity','Diet, Exercise, Weight loss program','2024-12-09 09:30:00','None','Weight reduced by 10%'),(140,40,'Hypothyroidism','Levothyroxine','2024-12-10 14:30:00','None','Thyroid levels normalized'),(141,41,'Celiac Disease','Gluten-free diet','2024-12-11 12:00:00','Gluten','Symptoms controlled'),(142,42,'Lupus','Immunosuppressants','2024-12-12 15:00:00','None','Symptom management ongoing'),(143,43,'Multiple Sclerosis','Disease-modifying therapies','2024-12-13 10:45:00','None','Symptoms stabilized'),(144,44,'Shingles','Antiviral medication','2024-12-14 17:00:00','None','Rash improved'),(145,45,'Sleep Apnea','CPAP therapy','2024-12-15 09:00:00','None','Improved sleep quality'),(146,46,'Hepatitis B','Antiviral medication','2024-12-16 12:00:00','None','Liver function improved'),(147,47,'Eczema','Steroid cream','2024-12-17 14:00:00','None','Condition improved'),(148,48,'Gastric Reflux','Antacids, Lifestyle changes','2024-12-18 16:30:00','None','Symptoms alleviated'),(149,49,'Kidney Stones','Painkillers, Hydration','2024-12-19 11:00:00','None','Stones passed naturally'),(150,50,'Hearing Loss','Hearing aids','2024-12-20 15:45:00','None','Improved hearing with aids');
/*!40000 ALTER TABLE `medicalhistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `PatientID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `BirthDate` date DEFAULT NULL,
  `Gender` enum('Male','Female') DEFAULT NULL,
  `PhoneNumber` varchar(20) DEFAULT NULL,
  `MedicalBackgroundID` int DEFAULT NULL,
  `Diagnosis` text,
  `Payments` text,
  `AttendingPhysicianID` int DEFAULT NULL,
  PRIMARY KEY (`PatientID`),
  KEY `AttendingPhysicianID` (`AttendingPhysicianID`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`AttendingPhysicianID`) REFERENCES `doctors` (`DoctorID`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Alikhan','Nuraliyev','1986-03-15','Male','111-222-3333',1,'Hypertension','Insurance: $300',1),(2,'Ainur','Suleimenova','1992-05-20','Female','222-333-4444',2,'Asthma','Out-of-pocket: $150',2),(3,'Baizhan','Kudaibergenov','1978-09-12','Male','333-444-5555',3,'Diabetes','Insurance: $400',3),(4,'Zarina','Karimova','1995-01-10','Female','444-555-6666',4,'Migraine','Out-of-pocket: $200',4),(5,'Dauren','Tursunov','1982-06-25','Male','555-666-7777',5,'Back Pain','Insurance: $250',5),(6,'Malika','Rahimova','1988-11-30','Female','666-777-8888',6,'Seasonal Allergies','Insurance: $100',6),(7,'Rasul','Yusupov','1991-08-14','Male','777-888-9999',7,'Flu','Out-of-pocket: $50',7),(8,'Aigerim','Shukurova','1987-03-28','Female','888-999-0000',8,'Hypertension','Insurance: $300',8),(9,'Temirlan','Jumabekov','1975-12-05','Male','999-000-1111',9,'Arthritis','Out-of-pocket: $400',9),(10,'Saniya','Esenova','1999-07-01','Female','000-111-2222',10,'Anemia','Insurance: $150',10),(11,'Farhad','Ismoilov','1983-10-15','Male','111-222-3333',11,'COPD','Out-of-pocket: $350',11),(12,'Gulnur','Tursunova','1994-02-19','Female','222-333-4444',12,'Asthma','Insurance: $200',12),(13,'Marat','Orazbayev','1972-04-21','Male','333-444-5555',13,'Hypertension','Insurance: $400',13),(14,'Dilnoza','Rahmatova','1990-09-03','Female','444-555-6666',14,'Migraine','Out-of-pocket: $250',14),(15,'Rustam','Kambarov','1985-12-11','Male','555-666-7777',15,'Diabetes','Insurance: $350',15),(16,'Madina','Usmanova','1993-07-23','Female','666-777-8888',16,'Bronchitis','Out-of-pocket: $150',16),(17,'Azamat','Shamuratov','1989-05-14','Male','777-888-9999',17,'Flu','Insurance: $50',17),(18,'Samal','Niyazova','1996-08-27','Female','888-999-0000',18,'Seasonal Allergies','Insurance: $100',18),(19,'Bekzat','Arystanov','1981-11-10','Male','999-000-1111',19,'Arthritis','Out-of-pocket: $300',19),(20,'Shirin','Kozhabekova','1998-03-07','Female','000-111-2222',20,'Anemia','Insurance: $200',20),(21,'Murat','Sattarov','1984-02-10','Male','111-222-3333',21,'Hypertension','Insurance: $350',21),(22,'Aigerim','Kasymbekova','1991-06-22','Female','222-333-4444',22,'Eczema','Out-of-pocket: $120',22),(23,'Yerlan','Amanov','1979-08-16','Male','333-444-5555',23,'Asthma','Insurance: $200',23),(24,'Zhanna','Alimova','1997-10-19','Female','444-555-6666',24,'Migraine','Out-of-pocket: $300',24),(25,'Nurlan','Abdukadyrov','1976-01-01','Male','555-666-7777',25,'Diabetes','Insurance: $400',25),(26,'Saltanat','Tashtanova','1992-11-12','Female','666-777-8888',26,'Bronchitis','Out-of-pocket: $150',26),(27,'Iskander','Eshonov','1987-04-30','Male','777-888-9999',27,'Flu','Insurance: $50',27),(28,'Ainagul','Kurmanova','1995-09-17','Female','888-999-0000',28,'Seasonal Allergies','Insurance: $100',28),(29,'Bolat','Turysbekov','1980-03-14','Male','999-000-1111',29,'Arthritis','Out-of-pocket: $300',29),(30,'Moldir','Yeskaliyeva','1993-07-10','Female','000-111-2222',30,'Anemia','Insurance: $200',30),(31,'Daniyar','Toktabayev','1973-12-25','Male','111-222-3333',31,'Hypertension','Insurance: $350',31),(32,'Aida','Rakhmonova','1994-06-06','Female','222-333-4444',32,'Eczema','Out-of-pocket: $120',32),(33,'Shukhrat','Abdualimov','1982-09-18','Male','333-444-5555',33,'Asthma','Insurance: $200',33),(34,'Asel','Baizhanova','1990-11-25','Female','444-555-6666',34,'Migraine','Out-of-pocket: $300',34),(35,'Temir','Yesenov','1988-02-20','Male','555-666-7777',35,'Diabetes','Insurance: $400',35),(36,'Zhansaya','Bekmuratova','1997-04-11','Female','666-777-8888',36,'Bronchitis','Out-of-pocket: $150',36),(37,'Nursultan','Armanov','1985-07-23','Male','777-888-9999',37,'Flu','Insurance: $50',37),(38,'Zhamila','Mukhamedzhanova','1998-10-30','Female','888-999-0000',38,'Seasonal Allergies','Insurance: $100',38),(39,'Kairat','Zholdasov','1981-01-05','Male','999-000-1111',39,'Arthritis','Out-of-pocket: $300',39),(40,'Nazira','Sadullaeva','1992-03-29','Female','000-111-2222',40,'Anemia','Insurance: $200',40),(41,'Rustem','Kazakhov','1986-08-19','Male','111-222-3333',41,'Hypertension','Insurance: $350',41),(42,'Dilbar','Tokhtaeva','1990-11-22','Female','222-333-4444',42,'Eczema','Out-of-pocket: $120',42),(43,'Baurzhan','Shayakhmetov','1978-07-15','Male','333-444-5555',43,'Asthma','Insurance: $200',43),(44,'Kamila','Ryskulova','1996-02-08','Female','444-555-6666',44,'Migraine','Out-of-pocket: $300',44),(45,'Zhanibek','Aliyev','1984-11-30','Male','555-666-7777',45,'Diabetes','Insurance: $400',45),(46,'Bibigul','Kenzhebaeva','1991-09-16','Female','666-777-8888',46,'Bronchitis','Out-of-pocket: $150',46),(47,'Kuat','Tazhiev','1983-05-14','Male','777-888-9999',47,'Flu','Insurance: $50',47),(48,'Saltanat','Kalmuratova','1994-12-21','Female','888-999-0000',48,'Seasonal Allergies','Insurance: $100',48),(49,'Yerbol','Akhanov','1980-03-06','Male','999-000-1111',49,'Arthritis','Out-of-pocket: $300',49),(50,'Dilnaz','Nurmukhambetova','1995-01-14','Female','000-111-2222',50,'Anemia','Insurance: $200',50);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `PaymentID` int NOT NULL AUTO_INCREMENT,
  `PatientID` int DEFAULT NULL,
  `PaymentAmount` decimal(10,2) DEFAULT NULL,
  `AmountPayed` decimal(10,2) DEFAULT NULL,
  `AmountLeft` decimal(10,2) DEFAULT NULL,
  `PaymentDate` date DEFAULT NULL,
  PRIMARY KEY (`PaymentID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patients` (`PatientID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,100.00,50.00,50.00,'2024-11-01'),(2,2,200.00,150.00,50.00,'2024-11-02'),(3,3,300.00,250.00,50.00,'2024-11-03'),(4,4,150.00,100.00,50.00,'2024-11-04'),(5,5,180.00,100.00,80.00,'2024-11-05'),(6,6,500.00,300.00,200.00,'2024-11-06'),(7,7,50.00,50.00,0.00,'2024-11-07'),(8,8,250.00,200.00,50.00,'2024-11-08'),(9,9,120.00,100.00,20.00,'2024-11-09'),(10,10,300.00,150.00,150.00,'2024-11-10'),(11,11,350.00,200.00,150.00,'2024-11-11'),(12,12,450.00,250.00,200.00,'2024-11-12'),(13,13,600.00,500.00,100.00,'2024-11-13'),(14,14,80.00,30.00,50.00,'2024-11-14'),(15,15,200.00,120.00,80.00,'2024-11-15'),(16,16,550.00,400.00,150.00,'2024-11-16'),(17,17,1000.00,800.00,200.00,'2024-11-17'),(18,18,750.00,600.00,150.00,'2024-11-18'),(19,19,200.00,100.00,100.00,'2024-11-19'),(20,20,600.00,300.00,300.00,'2024-11-20'),(21,21,150.00,75.00,75.00,'2024-11-21'),(22,22,200.00,100.00,100.00,'2024-11-22'),(23,23,500.00,200.00,300.00,'2024-11-23'),(24,24,320.00,160.00,160.00,'2024-11-24'),(25,25,400.00,200.00,200.00,'2024-11-25'),(26,26,450.00,250.00,200.00,'2024-11-26'),(27,27,700.00,400.00,300.00,'2024-11-27'),(28,28,100.00,100.00,0.00,'2024-11-28'),(29,29,600.00,300.00,300.00,'2024-11-29'),(30,30,250.00,100.00,150.00,'2024-11-30'),(31,31,150.00,75.00,75.00,'2024-12-01'),(32,32,180.00,180.00,0.00,'2024-12-02'),(33,33,500.00,400.00,100.00,'2024-12-03'),(34,34,600.00,350.00,250.00,'2024-12-04'),(35,35,750.00,500.00,250.00,'2024-12-05'),(36,36,400.00,300.00,100.00,'2024-12-06'),(37,37,600.00,500.00,100.00,'2024-12-07'),(38,38,200.00,150.00,50.00,'2024-12-08'),(39,39,550.00,400.00,150.00,'2024-12-09'),(40,40,320.00,150.00,170.00,'2024-12-10'),(41,41,450.00,300.00,150.00,'2024-12-11'),(42,42,500.00,400.00,100.00,'2024-12-12'),(43,43,200.00,120.00,80.00,'2024-12-13'),(44,44,800.00,400.00,400.00,'2024-12-14'),(45,45,100.00,60.00,40.00,'2024-12-15'),(46,46,750.00,400.00,350.00,'2024-12-16'),(47,47,400.00,200.00,200.00,'2024-12-17'),(48,48,500.00,250.00,250.00,'2024-12-18'),(49,49,600.00,500.00,100.00,'2024-12-19'),(50,50,700.00,350.00,350.00,'2024-12-20');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `SupplierID` int NOT NULL AUTO_INCREMENT,
  `SupplierName` varchar(255) DEFAULT NULL,
  `ContactInfo` varchar(255) DEFAULT NULL,
  `Region` varchar(100) DEFAULT NULL,
  `HerbCost` decimal(10,2) DEFAULT NULL,
  `CPayed` decimal(10,2) DEFAULT NULL,
  `CLeft` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`SupplierID`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Herbal Co.','contact@herbalco.com, +1234567890','North',120.00,100.00,20.00),(2,'Nature Herbs','info@natureherbs.com, +0987654321','South',75.00,60.00,15.00),(3,'Green Roots','support@greenroots.com, +1230984567','East',85.00,80.00,5.00),(4,'Pure Botanicals','sales@purebotanicals.com, +9876543210','West',110.00,90.00,20.00),(5,'Wild Herbs','contact@wildherbs.com, +5678123098','Central',95.00,85.00,10.00),(6,'Leafy Greens','info@leafygreens.com, +2345678901','North',120.00,100.00,20.00),(7,'The Herb Garden','contact@theherbgarden.com, +5432109876','South',135.00,100.00,35.00),(8,'Botanic Supply','sales@botanicsupply.com, +4567890123','East',78.00,70.00,8.00),(9,'FloraSource','support@florasource.com, +8901234567','West',150.00,140.00,10.00),(10,'Golden Herbals','golden@herbals.com, +3210987654','Central',99.00,75.00,25.00),(11,'Earths Bounty','earthbounty@herbs.com, +2348098765','North',115.00,105.00,10.00),(12,'Healing Herbs','healing@herbs.com, +9870123456','South',110.00,95.00,15.00),(13,'Herb Essence','essence@herbs.com, +6534120987','East',125.00,100.00,25.00),(14,'Mountain Herbs','contact@mountainherbs.com, +1238765409','West',95.00,90.00,5.00),(15,'Floral Supply','info@floralsupply.com, +9876541230','Central',88.00,80.00,8.00),(16,'Wildflower Botanicals','wildflower@herbals.com, +6543219870','North',110.00,90.00,20.00),(17,'Pure Leaves','pureleaves@herbals.com, +8765432101','South',105.00,85.00,21.00),(18,'HerbLink','contact@herblink.com, +2310897654','East',135.00,120.00,16.00),(19,'Evergreen Herbs','info@evergreenherbs.com, +3456789012','West',122.00,110.00,12.00),(20,'Natures Touch','natures@touchherbs.com, +7654321098','Central',130.00,100.00,30.00),(21,'Sunny Meadows','meadows@sunny.com, +5432101234','North',75.00,60.00,15.00),(22,'Herb Flora','contact@herbflora.com, +2345678912','South',125.00,110.00,15.00),(23,'Rooted Solutions','solutions@rooted.com, +1239876540','East',90.00,80.00,11.00),(24,'Botanical Breeze','breeze@botanicals.com, +4567893210','West',105.00,95.00,11.00),(25,'Herbivore Supplies','supplies@herbivore.com, +6547890321','Central',99.00,85.00,14.00),(26,'Harvest Herbs','harvest@herbs.com, +9876541234','North',110.00,95.00,16.00),(27,'Mountain Meadows','meadows@mountain.com, +3210986543','South',100.00,90.00,11.00),(28,'Herbal Harvest','harvest@herbal.com, +2345678909','East',120.00,100.00,21.00),(29,'FloraFusion','fusion@flora.com, +4321098765','West',75.00,65.00,11.00),(30,'The Root Company','roots@thecompany.com, +8765432109','Central',140.00,125.00,15.00),(31,'Fresh Herbs','fresh@herbs.com, +7890123456','North',102.00,90.00,12.00),(32,'Herbal Essence','essence@herbals.com, +5678901234','South',110.00,95.00,16.00),(33,'Leaf & Root','contact@leafroot.com, +6543219870','East',119.00,100.00,20.00),(34,'Nature Supply','supply@nature.com, +3214560987','West',125.00,110.00,15.00),(35,'Healers Herbs','healers@herbs.com, +5432109876','Central',95.00,80.00,15.00),(36,'Mountain Leaf','leaf@mountain.com, +6543129870','North',110.00,95.00,16.00),(37,'Root Garden','garden@root.com, +7654321098','South',105.00,85.00,20.00),(38,'Herbal Solutions','solutions@herbal.com, +9876543210','East',118.00,105.00,13.00),(39,'Botanical Roots','roots@botanical.com, +4321098765','West',128.00,115.00,14.00),(40,'Herb Creations','creations@herb.com, +5432109870','Central',99.00,85.00,15.00),(41,'Flora Fields','fields@flora.com, +3210987654','North',117.00,105.00,13.00),(42,'Green Herb Supply','supply@greenherb.com, +2345678902','South',120.00,110.00,11.00),(43,'Herb Roots','roots@herb.com, +8765432101','East',110.00,95.00,16.00),(44,'Herb Collectors','collectors@herbs.com, +4321098761','West',95.00,85.00,11.00),(45,'Pure Herbal Goods','goods@pureherbal.com, +7654321090','Central',102.00,90.00,13.00),(46,'Golden Roots','golden@roots.com, +2345678910','North',110.00,95.00,16.00),(47,'Herb Spring','spring@herbs.com, +5432108765','South',125.00,110.00,15.00),(48,'Blossom Botanicals','blossom@botanicals.com, +6543219876','East',135.00,120.00,15.00),(49,'Wild Roots','roots@wildherbs.com, +1239876542','West',110.00,100.00,11.00),(50,'Herb Essence Co.','essenceco@herbs.com, +7890987654','Central',125.00,115.00,10.00),(51,'Wild Herb Shop','wildshop@herbs.com, +4321098764','North',135.00,125.00,11.00),(52,'Leaf Bloom','bloom@leaf.com, +5678904321','South',125.00,105.00,21.00),(53,'Roots of Nature','nature@roots.com, +6543210987','East',98.00,80.00,18.00),(54,'Botanic Essence','essence@botanic.com, +7891234560','West',110.00,95.00,15.00),(55,'Eco Herbals','eco@herbals.com, +2345670987','Central',107.00,90.00,18.00),(56,'Mountain Herb Supply','supply@mountainherbs.com, +4321098762','North',90.00,80.00,10.00),(57,'Herbal Green','green@herbal.com, +5678909876','South',120.00,100.00,21.00);
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treatmentherbs`
--

DROP TABLE IF EXISTS `treatmentherbs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treatmentherbs` (
  `TreatmentHerbID` int NOT NULL AUTO_INCREMENT,
  `MethodID` int DEFAULT NULL,
  `HerbID` int DEFAULT NULL,
  PRIMARY KEY (`TreatmentHerbID`),
  KEY `MethodID` (`MethodID`),
  KEY `HerbID` (`HerbID`),
  CONSTRAINT `treatmentherbs_ibfk_1` FOREIGN KEY (`MethodID`) REFERENCES `treatmentmethods` (`MethodID`) ON DELETE CASCADE,
  CONSTRAINT `treatmentherbs_ibfk_2` FOREIGN KEY (`HerbID`) REFERENCES `herbs` (`HerbID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treatmentherbs`
--

LOCK TABLES `treatmentherbs` WRITE;
/*!40000 ALTER TABLE `treatmentherbs` DISABLE KEYS */;
INSERT INTO `treatmentherbs` VALUES (101,1,101),(102,2,102),(103,3,103),(104,4,104),(105,5,105),(106,6,106),(107,7,107),(108,8,108),(109,9,109),(110,10,110),(111,11,111),(112,12,112),(113,13,113),(114,14,114),(115,15,115),(116,16,116),(117,17,117),(118,18,118),(119,19,119),(120,20,120),(121,21,121),(122,22,122),(123,23,123),(124,24,124),(125,25,125),(126,26,126),(127,27,127),(128,28,128),(129,29,129),(130,30,130),(131,31,131),(132,32,132),(133,33,133),(134,34,134),(135,35,135),(136,36,136),(137,37,137),(138,38,138),(139,39,139),(140,40,140),(141,41,141),(142,42,142),(143,43,143),(144,44,144),(145,45,145),(146,46,146),(147,47,147),(148,48,148),(149,49,149),(150,50,150);
/*!40000 ALTER TABLE `treatmentherbs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treatmentmethods`
--

DROP TABLE IF EXISTS `treatmentmethods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treatmentmethods` (
  `MethodID` int NOT NULL AUTO_INCREMENT,
  `MethodName` varchar(100) DEFAULT NULL,
  `Description` text,
  `TreatmentPeriod` varchar(100) DEFAULT NULL,
  `SideEffects` text,
  PRIMARY KEY (`MethodID`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treatmentmethods`
--

LOCK TABLES `treatmentmethods` WRITE;
/*!40000 ALTER TABLE `treatmentmethods` DISABLE KEYS */;
INSERT INTO `treatmentmethods` VALUES (1,'Cognitive Behavioral Therapy','Helps change negative thinking.','Short-term','Headaches'),(2,'Acupuncture','Needles to stimulate points on the body.','Long-term','Bruising'),(3,'Physical Therapy','Exercises for pain and movement.','Short-term','Soreness'),(4,'Herbal Supplements','Natural remedies for health issues.','Long-term','Headaches'),(5,'Hypnotherapy','Guided relaxation for mental clarity.','Short-term','Dizziness'),(6,'Massage Therapy','Soft tissue manipulation to relax muscles.','Short-term','Soreness'),(7,'Chiropractic Care','Spinal adjustments for pain relief.','Long-term','Stiffness'),(8,'Nutritional Therapy','Dietary changes for better health.','Long-term','Digestive discomfort'),(9,'Speech Therapy','Helps with speech and language issues.','Short-term','Frustration'),(10,'Aromatherapy','Use of essential oils for relaxation.','Long-term','Headaches'),(11,'Radiation Therapy','Uses radiation to shrink tumors.','Long-term','Fatigue'),(12,'Chemotherapy','Drugs to treat cancer.','Long-term','Nausea'),(13,'Dialysis','Removes waste from the blood.','Long-term','Fatigue'),(14,'Insulin Therapy','Regulates blood sugar in diabetics.','Long-term','Weight gain'),(15,'Speech Therapy','Improves speech and communication.','Short-term','Fatigue'),(16,'Electroconvulsive Therapy','Electrical pulses to treat severe depression.','Long-term','Memory loss'),(17,'Laser Eye Surgery','Corrects vision using lasers.','Short-term','Dry eyes'),(18,'Stem Cell Therapy','Uses stem cells to heal tissues.','Long-term','Infection'),(19,'Biofeedback','Controls body functions through feedback.','Short-term','Headaches'),(20,'Radiation Therapy','Treats cancer with radiation.','Long-term','Fatigue'),(21,'Therapeutic Ultrasound','Uses sound waves for pain relief.','Short-term','Skin irritation'),(22,'Reiki','Energy healing through hand movements.','Short-term','Drowsiness'),(23,'Sleep Therapy','Helps with sleep disorders.','Long-term','Drowsiness'),(24,'Magnetic Therapy','Uses magnets to relieve pain.','Short-term','Dizziness'),(25,'Cryotherapy','Uses cold to treat pain.','Short-term','Redness'),(26,'Platelet Therapy','Uses platelets to heal tissue.','Short-term','Swelling'),(27,'Ultrasound Therapy','Sound waves for tissue healing.','Short-term','Soreness'),(28,'Hormone Therapy','Balances hormones for health.','Long-term','Mood swings'),(29,'Oxygen Therapy','Uses oxygen to treat respiratory issues.','Short-term','Dizziness'),(30,'Physical Therapy','Exercises to restore mobility.','Short-term','Fatigue'),(31,'Bioidentical Hormones','Uses natural hormones for imbalances.','Long-term','Headaches'),(32,'Cold Laser Therapy','Low-level laser for pain relief.','Short-term','Irritation'),(33,'Surgical Therapy','Surgical intervention for treatment.','Long-term','Pain'),(34,'TENS Therapy','Uses electrical pulses for pain relief.','Short-term','Muscle twitching'),(35,'Antibiotic Therapy','Fights infections with antibiotics.','Short-term','Diarrhea'),(36,'Stem Cell Transplant','Replaces damaged cells with stem cells.','Long-term','Infection'),(37,'Spinal Manipulation','Adjusts the spine to relieve pain.','Short-term','Discomfort'),(38,'Hormone Replacement','Uses synthetic hormones for imbalances.','Long-term','Weight gain'),(39,'Laser Therapy','Uses lasers for skin and tissue treatment.','Short-term','Redness'),(40,'Fertility Treatment','Helps with conception issues.','Long-term','Nausea'),(41,'Massage Therapy','Relieves muscle tension through massage.','Short-term','Soreness'),(42,'Chelation Therapy','Removes heavy metals from the body.','Long-term','Nausea'),(43,'Light Therapy','Treats mood disorders with light exposure.','Short-term','Eye strain'),(44,'Gene Therapy','Uses genes to treat diseases.','Long-term','Infection'),(45,'Cryotherapy','Freezes tissue for treatment.','Short-term','Redness'),(46,'Therapeutic Ultrasound','Uses sound waves for muscle healing.','Short-term','Irritation'),(47,'Chiropractic Care','Spinal adjustments for pain relief.','Long-term','Stiffness'),(48,'Physical Therapy','Restores mobility with exercises.','Short-term','Fatigue'),(49,'Yoga Therapy','Uses yoga for health benefits.','Long-term','Soreness'),(50,'Acupuncture','Stimulates body points with needles.','Short-term','Pain');
/*!40000 ALTER TABLE `treatmentmethods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `treatmentrecords`
--

DROP TABLE IF EXISTS `treatmentrecords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `treatmentrecords` (
  `TreatmentRecordID` int NOT NULL AUTO_INCREMENT,
  `AppointmentID` int DEFAULT NULL,
  `MethodID` int DEFAULT NULL,
  `TreatmentDescription` text,
  `TreatmentDate` datetime DEFAULT NULL,
  PRIMARY KEY (`TreatmentRecordID`),
  KEY `AppointmentID` (`AppointmentID`),
  KEY `MethodID` (`MethodID`),
  CONSTRAINT `treatmentrecords_ibfk_1` FOREIGN KEY (`AppointmentID`) REFERENCES `appointments` (`AppointmentID`) ON DELETE CASCADE,
  CONSTRAINT `treatmentrecords_ibfk_2` FOREIGN KEY (`MethodID`) REFERENCES `treatmentmethods` (`MethodID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `treatmentrecords`
--

LOCK TABLES `treatmentrecords` WRITE;
/*!40000 ALTER TABLE `treatmentrecords` DISABLE KEYS */;
INSERT INTO `treatmentrecords` VALUES (51,1,1,'Dental cleaning and polishing','2024-11-01 09:00:00'),(52,2,2,'Physical therapy for knee injury','2024-11-01 10:30:00'),(53,3,3,'Routine eye check-up and prescription','2024-11-01 11:45:00'),(54,4,4,'Acupuncture for stress relief','2024-11-02 14:00:00'),(55,5,5,'Chiropractic adjustment for back pain','2024-11-02 15:30:00'),(56,6,6,'Teeth whitening procedure','2024-11-03 09:15:00'),(57,7,7,'Physical therapy for shoulder injury','2024-11-03 10:45:00'),(58,8,8,'Eye surgery follow-up','2024-11-03 13:00:00'),(59,9,9,'Acupuncture for migraine relief','2024-11-04 14:30:00'),(60,10,10,'Chiropractic therapy for posture correction','2024-11-04 16:00:00'),(61,11,11,'Dental cavity filling','2024-11-05 08:30:00'),(62,12,12,'Physiotherapy for wrist strain','2024-11-05 10:00:00'),(63,13,13,'Vision correction treatment','2024-11-05 11:30:00'),(64,14,14,'Acupuncture for pain management','2024-11-06 09:00:00'),(65,15,15,'Chiropractic session for spinal alignment','2024-11-06 10:30:00'),(66,16,16,'Dental root canal treatment','2024-11-06 13:00:00'),(67,17,17,'Rehabilitation for ankle sprain','2024-11-07 11:00:00'),(68,18,18,'Post-surgery eye care','2024-11-07 14:00:00'),(69,19,19,'Acupuncture for digestive health','2024-11-08 15:00:00'),(70,20,20,'Chiropractic adjustment for sciatica pain','2024-11-08 16:30:00'),(71,21,21,'Gum disease treatment','2024-11-09 09:45:00'),(72,22,22,'Post-surgery physical therapy','2024-11-09 11:15:00'),(73,23,23,'Glaucoma check-up','2024-11-09 12:30:00'),(74,24,24,'Acupuncture for insomnia','2024-11-10 13:00:00'),(75,25,25,'Sports massage therapy for muscle recovery','2024-11-10 14:30:00'),(76,26,26,'Wisdom tooth extraction follow-up','2024-11-11 08:00:00'),(77,27,27,'Knee rehabilitation therapy','2024-11-11 09:30:00'),(78,28,28,'Optometrist check-up for new glasses','2024-11-11 10:45:00'),(79,29,29,'Acupuncture for fertility enhancement','2024-11-12 11:00:00'),(80,30,30,'Chiropractic therapy for neck pain','2024-11-12 12:30:00'),(81,31,31,'Dental braces fitting','2024-11-13 08:45:00'),(82,32,32,'Physical therapy for hip replacement recovery','2024-11-13 10:00:00'),(83,33,33,'Routine eye check-up and glasses prescription','2024-11-13 11:15:00'),(84,34,34,'Acupuncture for emotional balance','2024-11-14 14:00:00'),(85,35,35,'Chiropractic adjustment for neck and shoulders','2024-11-14 15:30:00'),(86,36,36,'Tooth extraction and follow-up','2024-11-15 09:00:00'),(87,37,37,'Back therapy and stretching','2024-11-15 10:30:00'),(88,38,38,'Post-operative eye care','2024-11-15 11:45:00'),(89,39,39,'Acupuncture for blood circulation','2024-11-16 13:00:00'),(90,40,40,'Chiropractic care for lower back pain','2024-11-16 14:30:00'),(91,41,41,'Scaling and root planing for gum disease','2024-11-17 08:30:00'),(92,42,42,'Rehabilitation for elbow injury','2024-11-17 10:00:00'),(93,43,43,'Eye pressure check-up','2024-11-17 11:30:00'),(94,44,44,'Acupuncture for weight loss','2024-11-18 14:00:00'),(95,45,45,'Massage therapy for muscle relaxation','2024-11-18 15:30:00'),(96,46,46,'Dental cleaning and tartar removal','2024-11-19 09:15:00'),(97,47,47,'Physical therapy for shoulder surgery recovery','2024-11-19 10:45:00'),(98,48,48,'Contact lens fitting and check-up','2024-11-19 12:00:00'),(99,49,49,'Acupuncture for anxiety relief','2024-11-20 14:00:00'),(100,50,50,'Posture correction therapy','2024-11-20 15:30:00');
/*!40000 ALTER TABLE `treatmentrecords` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-07 20:46:21
