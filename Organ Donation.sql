-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2024 at 02:58 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eladena`
--

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `DoctorID` varchar(5) NOT NULL,
  `DoctorName` varchar(25) DEFAULT NULL,
  `PhoneNumber` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`DoctorID`, `DoctorName`, `PhoneNumber`) VALUES
('B001', 'Dr.Shashika', '0719213105'),
('B002', 'Dr.Gayan', '0741235451'),
('B003', 'Dr.Kalpani', '0784593673'),
('B004', 'Dr.Priyanthi', '0724356841'),
('B005', 'Dr.Sunera', '0707102389');

-- --------------------------------------------------------

--
-- Table structure for table `donor`
--

CREATE TABLE `donor` (
  `DonorID` varchar(5) NOT NULL,
  `Reason_of_Donation` varchar(25) DEFAULT NULL,
  `OrganDoneted` varchar(10) DEFAULT NULL,
  `PatientID` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donor`
--

INSERT INTO `donor` (`DonorID`, `Reason_of_Donation`, `OrganDoneted`, `PatientID`) VALUES
('D001', 'Brain Dead', 'Kidney', 'P001'),
('D002', 'Accident Victim', 'Heart', 'P002'),
('D003', 'Accident Victim', 'Lungs', 'P003'),
('D004', 'Voluntary', 'Lives', 'P004'),
('D005', 'Living Donor', 'Pancrease', 'P005');

-- --------------------------------------------------------

--
-- Table structure for table `organavailable`
--

CREATE TABLE `organavailable` (
  `OrganID` varchar(5) NOT NULL,
  `DonorId` varchar(5) DEFAULT NULL,
  `OrganName` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organavailable`
--

INSERT INTO `organavailable` (`OrganID`, `DonorId`, `OrganName`) VALUES
('001', 'D001', 'Kidney'),
('002', 'D002', 'Heart'),
('003', 'D003', 'Lungs'),
('004', 'D004', 'Liver'),
('005', 'D005', 'Pancreas');

-- --------------------------------------------------------

--
-- Table structure for table `organization`
--

CREATE TABLE `organization` (
  `OrganizationID` varchar(5) NOT NULL,
  `OrganizationName` varchar(20) DEFAULT NULL,
  `Location` varchar(20) DEFAULT NULL,
  `GovernmentApproved` varchar(5) DEFAULT NULL,
  `DonorID` varchar(5) DEFAULT NULL,
  `DoctorID` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organization`
--

INSERT INTO `organization` (`OrganizationID`, `OrganizationName`, `Location`, `GovernmentApproved`, `DonorID`, `DoctorID`) VALUES
('A01', 'Hashan', 'Embilipitiya', 'Yes', 'D001', 'B001'),
('A02', 'Roshan', 'Kolonna', 'Yes', 'D002', 'B002'),
('A03', 'Nishani', 'Ratnapura', 'Yes', 'D003', 'B003'),
('A04', 'Sumudu', 'Kahawaththa', 'Yes', 'D004', 'B004'),
('A05', 'Nihal', 'Godakawela', 'Yes', 'D005', 'B005');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `PatientID` varchar(5) NOT NULL,
  `Reason_of_Procurement` varchar(25) DEFAULT NULL,
  `OrganRequired` varchar(10) DEFAULT NULL,
  `OrganID` varchar(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`PatientID`, `Reason_of_Procurement`, `OrganRequired`, `OrganID`) VALUES
('P001', 'Kidney Failure', 'Kidney', '001'),
('P002', 'Heart Failure', 'Heart', '002'),
('P003', 'Respiratory Disease', 'Lungs', '003'),
('P004', 'Alcohol Damage', 'Liver', '004'),
('P005', 'Diabetes Type1', 'Pancreas', '005');

-- --------------------------------------------------------

--
-- Table structure for table `phonenumber`
--

CREATE TABLE `phonenumber` (
  `OrganizationID` varchar(5) NOT NULL,
  `PhoneNumber 1` varchar(10) DEFAULT NULL,
  `PhoneNumber 2` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `phonenumber`
--

INSERT INTO `phonenumber` (`OrganizationID`, `PhoneNumber 1`, `PhoneNumber 2`) VALUES
('A01', '0778943157', '0713157896'),
('A02', '0718855221', '0756678315'),
('A03', '0712689478', '0743958483'),
('A04', '0743215960', '0702030101'),
('A05', '0782139873', '0705948321');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`DoctorID`);

--
-- Indexes for table `donor`
--
ALTER TABLE `donor`
  ADD PRIMARY KEY (`DonorID`),
  ADD KEY `PatientID` (`PatientID`);

--
-- Indexes for table `organavailable`
--
ALTER TABLE `organavailable`
  ADD PRIMARY KEY (`OrganID`);

--
-- Indexes for table `organization`
--
ALTER TABLE `organization`
  ADD PRIMARY KEY (`OrganizationID`),
  ADD KEY `DonorID` (`DonorID`),
  ADD KEY `DoctorID` (`DoctorID`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`PatientID`),
  ADD KEY `OrganID` (`OrganID`);

--
-- Indexes for table `phonenumber`
--
ALTER TABLE `phonenumber`
  ADD PRIMARY KEY (`OrganizationID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `donor`
--
ALTER TABLE `donor`
  ADD CONSTRAINT `donor_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`);

--
-- Constraints for table `organization`
--
ALTER TABLE `organization`
  ADD CONSTRAINT `organization_ibfk_1` FOREIGN KEY (`DonorID`) REFERENCES `donor` (`DonorID`),
  ADD CONSTRAINT `organization_ibfk_2` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`);

--
-- Constraints for table `patient`
--
ALTER TABLE `patient`
  ADD CONSTRAINT `patient_ibfk_1` FOREIGN KEY (`OrganID`) REFERENCES `organavailable` (`OrganID`);

--
-- Constraints for table `phonenumber`
--
ALTER TABLE `phonenumber`
  ADD CONSTRAINT `phonenumber_ibfk_1` FOREIGN KEY (`OrganizationID`) REFERENCES `organization` (`OrganizationID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
