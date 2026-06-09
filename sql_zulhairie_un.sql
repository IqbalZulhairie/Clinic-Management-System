-- Adminer 4.8.1 MySQL 5.5.5-10.6.7-MariaDB-log dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

DROP TABLE IF EXISTS `DispenseMedication`;
CREATE TABLE `DispenseMedication` (
  `dispenseMedication_IdTreatment` int(5) NOT NULL,
  `dispenseMedication_MedicationCode` varchar(5) NOT NULL,
  `dispenseMedication_UsageMethod` varchar(40) NOT NULL,
  `dispenseMedication_Quantity` int(4) NOT NULL,
  `dispenseMedication_TotalPrice` double(5,2) NOT NULL,
  KEY `dispenseMedication_IdTreatment` (`dispenseMedication_IdTreatment`),
  KEY `dispenseMedication_medicationCode` (`dispenseMedication_MedicationCode`),
  CONSTRAINT `DispenseMedication_ibfk_1` FOREIGN KEY (`dispenseMedication_IdTreatment`) REFERENCES `Treatment` (`treatment_IdTreatment`),
  CONSTRAINT `DispenseMedication_ibfk_2` FOREIGN KEY (`dispenseMedication_MedicationCode`) REFERENCES `Medication` (`medication_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;


DROP TABLE IF EXISTS `Employee`;
CREATE TABLE `Employee` (
  `employee_IC` varchar(12) NOT NULL,
  `employee_Name` varchar(25) NOT NULL,
  `employee_Gender` varchar(9) NOT NULL,
  `employee_PhoneNumber` varchar(10) NOT NULL,
  `employee_DateOfBirth` date NOT NULL,
  `employee_Address` varchar(100) NOT NULL,
  `employee_Position` varchar(1) NOT NULL,
  `employee_LoginID` varchar(20) NOT NULL,
  PRIMARY KEY (`employee_IC`),
  KEY `employee_LoginID` (`employee_LoginID`),
  CONSTRAINT `Employee_ibfk_2` FOREIGN KEY (`employee_LoginID`) REFERENCES `Login` (`login_loginID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `Employee` (`employee_IC`, `employee_Name`, `employee_Gender`, `employee_PhoneNumber`, `employee_DateOfBirth`, `employee_Address`, `employee_Position`, `employee_LoginID`) VALUES
('000103116968',	'Auni binti Mohd',	'Female',	'0116523211',	'2000-01-03',	'Tembila',	'P',	'farmasi1'),
('030303041234',	'Aiman bin Mohd',	'Male',	'0123456789',	'2003-03-03',	'Alor Setar',	'C',	'kerani1'),
('031210110567',	'Arif Bin Amar',	'Male',	'0146544353',	'2003-12-10',	'KL',	'D',	'doktor1');

DROP TABLE IF EXISTS `Login`;
CREATE TABLE `Login` (
  `login_loginID` varchar(20) NOT NULL,
  `login_password` varchar(20) NOT NULL,
  PRIMARY KEY (`login_loginID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `Login` (`login_loginID`, `login_password`) VALUES
('doktor1',	'123'),
('farmasi1',	'123'),
('kerani1',	'123');

DROP TABLE IF EXISTS `Medication`;
CREATE TABLE `Medication` (
  `medication_Code` varchar(5) NOT NULL,
  `medication_Name` varchar(40) NOT NULL,
  `medication_Category` varchar(2) NOT NULL,
  `medication_Quantity` int(4) NOT NULL,
  PRIMARY KEY (`medication_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `Medication` (`medication_Code`, `medication_Name`, `medication_Category`, `medication_Quantity`) VALUES
('A01',	'Paracetamol',	'D',	50),
('A02',	'Loratadine',	'S',	40),
('A03',	'Tramadol',	'TS',	25);

DROP TABLE IF EXISTS `Patient`;
CREATE TABLE `Patient` (
  `patient_IC` varchar(12) NOT NULL,
  `patient_Name` varchar(25) NOT NULL,
  `patient_Gender` varchar(9) NOT NULL,
  `patient_PhoneNumber` varchar(10) NOT NULL,
  `patient_DateOfBirth` date NOT NULL,
  `patient_RegistrationDate` date NOT NULL,
  `patient_RegistrationTime` time NOT NULL,
  `patient_Address` varchar(100) NOT NULL,
  `patient_Allergy` varchar(30) NOT NULL,
  PRIMARY KEY (`patient_IC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT INTO `Patient` (`patient_IC`, `patient_Name`, `patient_Gender`, `patient_PhoneNumber`, `patient_DateOfBirth`, `patient_RegistrationDate`, `patient_RegistrationTime`, `patient_Address`, `patient_Allergy`) VALUES
('790606032007',	'Aqil Fazrul bin Umar',	'Male',	'0112747855',	'1979-06-06',	'2024-07-10',	'20:37:25',	'Tembila',	'Tiada');

DROP TABLE IF EXISTS `Payment`;
CREATE TABLE `Payment` (
  `payment_IdPayment` int(5) NOT NULL AUTO_INCREMENT,
  `payment_IdTreatment` int(5) NOT NULL,
  `payment_Date` date NOT NULL,
  `payment_Time` time NOT NULL,
  `payment_Status` varchar(11) NOT NULL,
  `payment_TotalPayment` double(5,2) NOT NULL,
  PRIMARY KEY (`payment_IdPayment`),
  KEY `payment_IdTreatment` (`payment_IdTreatment`),
  CONSTRAINT `Payment_ibfk_1` FOREIGN KEY (`payment_IdTreatment`) REFERENCES `Treatment` (`treatment_IdTreatment`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;


DROP TABLE IF EXISTS `StockMedication`;
CREATE TABLE `StockMedication` (
  `stockMedication_id` int(4) NOT NULL AUTO_INCREMENT,
  `stockMedication_medicationCode` varchar(5) NOT NULL,
  `stockMedication_Quantity` int(4) NOT NULL,
  PRIMARY KEY (`stockMedication_id`),
  KEY `stockMedication_medicationCode` (`stockMedication_medicationCode`),
  CONSTRAINT `StockMedication_ibfk_1` FOREIGN KEY (`stockMedication_medicationCode`) REFERENCES `Medication` (`medication_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;


DROP TABLE IF EXISTS `Treatment`;
CREATE TABLE `Treatment` (
  `treatment_IdTreatment` int(5) NOT NULL,
  `treatment_PatientIC` varchar(12) NOT NULL,
  `treatment_Date` date NOT NULL,
  `treatment_Time` time NOT NULL,
  `treatment_Illness` varchar(50) NOT NULL,
  `treatment_EmployeeIC` varchar(12) NOT NULL,
  PRIMARY KEY (`treatment_IdTreatment`),
  KEY `treatment_EmployeeIC` (`treatment_EmployeeIC`),
  KEY `treatment_PatientIC` (`treatment_PatientIC`),
  CONSTRAINT `Treatment_ibfk_1` FOREIGN KEY (`treatment_EmployeeIC`) REFERENCES `Employee` (`employee_IC`),
  CONSTRAINT `Treatment_ibfk_2` FOREIGN KEY (`treatment_PatientIC`) REFERENCES `Patient` (`patient_IC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;


-- 2024-07-15 13:01:13
