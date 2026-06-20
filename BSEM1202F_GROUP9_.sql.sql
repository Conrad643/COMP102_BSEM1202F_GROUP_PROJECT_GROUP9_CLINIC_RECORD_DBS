-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2026 at 07:02 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `clinicrecordsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_date` datetime NOT NULL,
  `purpose` varchar(200) NOT NULL,
  `status` enum('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `purpose`, `status`) VALUES
(1, 1, 1, '2026-06-20 09:00:00', 'Routine checkup', 'Completed'),
(2, 2, 2, '2026-06-20 10:30:00', 'Child vaccination', 'Completed'),
(3, 3, 3, '2026-06-21 08:15:00', 'Abdominal pain', 'Scheduled'),
(4, 4, 4, '2026-06-21 11:00:00', 'Prenatal visit', 'Scheduled'),
(5, 5, 5, '2026-06-22 09:45:00', 'Heart follow-up', 'Completed'),
(7, 7, 7, '2026-06-23 08:30:00', 'Headache & dizziness', 'Scheduled'),
(8, 8, 8, '2026-06-23 10:15:00', 'Eye examination', 'Completed'),
(9, 9, 9, '2026-06-24 09:00:00', 'Knee pain', 'Scheduled'),
(10, 10, 10, '2026-06-24 13:30:00', 'Tooth extraction', 'Completed'),
(11, 11, 11, '2026-06-25 08:45:00', 'Stress & anxiety', 'Scheduled'),
(12, 12, 12, '2026-06-25 11:30:00', 'Diet planning', 'Completed'),
(13, 13, 13, '2026-06-26 09:15:00', 'Fever & cough', 'Scheduled'),
(14, 14, 14, '2026-06-26 14:30:00', 'Flu vaccination', 'Completed'),
(15, 15, 15, '2026-06-27 08:00:00', 'Malaria test', 'Scheduled'),
(16, 16, 16, '2026-06-27 10:45:00', 'General checkup', 'Completed'),
(17, 17, 17, '2026-06-28 09:30:00', 'X-ray review', 'Scheduled'),
(18, 18, 18, '2026-06-28 13:15:00', 'Blood disorder check', 'Completed'),
(19, 19, 19, '2026-06-29 08:20:00', 'Asthma control', 'Scheduled'),
(20, 20, 20, '2026-06-29 11:00:00', 'Diabetes follow-up', 'Completed'),
(21, 21, 21, '2026-06-30 09:00:00', 'Urinary issue', 'Scheduled'),
(22, 22, 22, '2026-06-30 14:15:00', 'Joint pain', 'Completed'),
(23, 23, 1, '2026-07-01 08:45:00', 'Blood pressure check', 'Scheduled'),
(24, 24, 2, '2026-07-01 10:30:00', 'Child fever', 'Scheduled'),
(25, 25, 3, '2026-07-02 09:15:00', 'Stomach ache', 'Scheduled');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `specialization` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `hire_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `first_name`, `last_name`, `specialization`, `phone`, `email`, `hire_date`) VALUES
(1, 'John', 'Smith', 'General Medicine', '23278100001', 'john.smith@clinic.sl', '2018-01-10'),
(2, 'Sarah', 'Williams', 'Pediatrics', '23278100002', 'sarah.w@clinic.sl', '2019-03-15'),
(3, 'David', 'Johnson', 'Surgery', '23278100003', 'david.j@clinic.sl', '2017-06-20'),
(4, 'Grace', 'Davies', 'Gynecology', '23278100004', 'grace.d@clinic.sl', '2020-09-05'),
(5, 'Peter', 'Morgan', 'Cardiology', '23278100005', 'peter.m@clinic.sl', '2016-11-12'),
(6, 'Alice', 'Thomas', 'Dermatology', '23278100006', 'alice.t@clinic.sl', '2021-02-28'),
(7, 'Paul', 'Moore', 'Neurology', '23278100007', 'paul.m@clinic.sl', '2018-07-19'),
(8, 'Ruth', 'White', 'Ophthalmology', '23278100008', 'ruth.w@clinic.sl', '2019-10-03'),
(9, 'Mark', 'Harris', 'Orthopedics', '23278100009', 'mark.h@clinic.sl', '2017-04-22'),
(10, 'Esther', 'Martin', 'Dentistry', '23278100010', 'esther.m@clinic.sl', '2022-01-17'),
(11, 'George', 'Thompson', 'Psychiatry', '23278100011', 'george.t@clinic.sl', '2016-08-30'),
(12, 'Judith', 'Garcia', 'Nutrition', '23278100012', 'judith.g@clinic.sl', '2020-05-11'),
(13, 'Michael', 'Martinez', 'Emergency Care', '23278100013', 'michael.m@clinic.sl', '2018-12-01'),
(14, 'Elizabeth', 'Robinson', 'Immunology', '23278100014', 'elizabeth.r@clinic.sl', '2019-06-25'),
(15, 'Daniel', 'Clark', 'Infectious Diseases', '23278100015', 'daniel.c@clinic.sl', '2017-09-14'),
(16, 'Rebecca', 'Rodriguez', 'Family Medicine', '23278100016', 'rebecca.r@clinic.sl', '2021-03-08'),
(17, 'Andrew', 'Lewis', 'Radiology', '23278100017', 'andrew.l@clinic.sl', '2016-10-21'),
(18, 'Patricia', 'Lee', 'Hematology', '23278100018', 'patricia.l@clinic.sl', '2020-07-02'),
(19, 'Richard', 'Walker', 'Pulmonology', '23278100019', 'richard.w@clinic.sl', '2018-02-15'),
(20, 'Margaret', 'Hall', 'Endocrinology', '23278100020', 'margaret.h@clinic.sl', '2019-11-09'),
(21, 'Thomas', 'Allen', 'Urology', '23278100021', 'thomas.a@clinic.sl', '2017-05-27'),
(22, 'Nancy', 'Young', 'Rheumatology', '23278100022', 'nancy.y@clinic.sl', '2022-04-19');

-- --------------------------------------------------------

--
-- Table structure for table `medicalrecords`
--

CREATE TABLE `medicalrecords` (
  `record_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `diagnosis` text NOT NULL,
  `treatment` text NOT NULL,
  `prescription` varchar(255) DEFAULT NULL,
  `visit_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medicalrecords`
--

INSERT INTO `medicalrecords` (`record_id`, `patient_id`, `doctor_id`, `diagnosis`, `treatment`, `prescription`, `visit_date`) VALUES
(1, 1, 1, 'High blood pressure', 'Rest & low-salt diet', 'Amlodipine 5mg daily', '2026-06-15'),
(2, 2, 2, 'Normal growth', 'Regular feeding', 'Multivitamin syrup', '2026-06-16'),
(3, 3, 3, 'Gastritis', 'Antacids & avoid spicy food', 'Omeprazole 20mg', '2026-06-17'),
(4, 4, 4, 'Healthy pregnancy', 'Prenatal vitamins', 'Folic acid 400mcg', '2026-06-18'),
(5, 5, 5, 'Mild arrhythmia', 'Reduce caffeine', 'Beta-blocker', '2026-06-19'),
(6, 6, 6, 'Allergic dermatitis', 'Avoid allergen', 'Hydrocortisone cream', '2026-06-14'),
(7, 7, 7, 'Migraine', 'Rest in dark room', 'Paracetamol + Ibuprofen', '2026-06-13'),
(8, 8, 8, 'Mild myopia', 'Corrective glasses', 'Eye drops if dry', '2026-06-12'),
(9, 9, 9, 'Osteoarthritis', 'Physiotherapy', 'Glucosamine', '2026-06-11'),
(10, 10, 10, 'Tooth decay', 'Filling done', 'Painkillers as needed', '2026-06-10'),
(11, 11, 11, 'Generalized anxiety', 'Counseling', 'Lorazepam (short term)', '2026-06-09'),
(12, 12, 12, 'Overweight', 'Calorie control & exercise', 'Diet plan sheet', '2026-06-08'),
(13, 13, 13, 'Viral fever', 'Hydration & rest', 'Paracetamol 500mg', '2026-06-07'),
(14, 14, 14, 'Healthy immune system', 'Regular exercise', 'No medication needed', '2026-06-06'),
(15, 15, 15, 'Uncomplicated malaria', 'Full course of meds', 'Artemether-Lumefantrine', '2026-06-05'),
(16, 16, 16, 'Normal health', 'Annual checkup next year', 'None', '2026-06-04'),
(17, 17, 17, 'No fracture seen', 'Rest injured area', 'Anti-inflammatory', '2026-06-03'),
(18, 18, 18, 'Mild anemia', 'Iron-rich diet', 'Ferrous sulfate', '2026-06-02'),
(19, 19, 19, 'Mild asthma', 'Avoid dust/smoke', 'Salbutamol inhaler', '2026-06-01'),
(20, 20, 20, 'Controlled diabetes', 'Low-sugar diet', 'Metformin 500mg', '2026-05-31'),
(21, 21, 21, 'Urinary tract infection', 'Increase water intake', 'Ciprofloxacin', '2026-05-30'),
(22, 22, 22, 'Rheumatism', 'Warm compresses', 'Naproxen', '2026-05-29');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `registration_date` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `first_name`, `last_name`, `date_of_birth`, `gender`, `phone`, `address`, `registration_date`) VALUES
(1, 'Abdul', 'Kamara', '1980-03-12', 'Male', '23276999999', 'Freetown, Central', '2026-06-19'),
(2, 'Mariama', 'Bangura', '1992-07-22', 'Female', '23276123402', 'Freetown, East', '2026-06-19'),
(3, 'Ibrahim', 'Sesay', '1975-11-05', 'Male', '23276123403', 'Bo Town', '2026-06-19'),
(4, 'Hawa', 'Conteh', '1988-02-18', 'Female', '23276123404', 'Kenema', '2026-06-19'),
(5, 'Mohamed', 'Turay', '1995-09-30', 'Male', '23276123405', 'Makeni', '2026-06-19'),
(6, 'Sylvia', 'Kallon', '1983-05-14', 'Female', '23276123406', 'Freetown, West', '2026-06-19'),
(7, 'Alusine', 'Jalloh', '1979-12-01', 'Male', '23276123407', 'Port Loko', '2026-06-19'),
(8, 'Fatmata', 'Koroma', '1990-04-25', 'Female', '23276123408', 'Koidu', '2026-06-19'),
(9, 'Samuel', 'Musa', '1985-08-09', 'Male', '23276123409', 'Moyamba', '2026-06-19'),
(10, 'Isatu', 'Sillah', '1993-01-17', 'Female', '23276123410', 'Kambia', '2026-06-19'),
(11, 'Kelfala', 'Fofana', '1978-06-28', 'Male', '23276123411', 'Tonkolili', '2026-06-19'),
(12, 'Mabinty', 'Dumbuya', '1991-10-03', 'Female', '23276123412', 'Pujehun', '2026-06-19'),
(13, 'Joseph', 'Cole', '1982-03-20', 'Male', '23276123413', 'Bombali', '2026-06-19'),
(14, 'Zainab', 'Barrie', '1994-07-11', 'Female', '23276123414', 'Koinadugu', '2026-06-19'),
(15, 'Amara', 'Bah', '1976-11-29', 'Male', '23276123415', 'Falaba', '2026-06-19'),
(16, 'Sia', 'Lansana', '1987-02-05', 'Female', '23276123416', 'Karene', '2026-06-19'),
(17, 'Emmanuel', 'Johnson', '1996-09-12', 'Male', '23276123417', 'Western Rural', '2026-06-19'),
(18, 'Mamie', 'Kamara', '1981-05-27', 'Female', '23276123418', 'Freetown, Central', '2026-06-19'),
(19, 'Osman', 'Sankoh', '1977-12-15', 'Male', '23276123419', 'Bo Town', '2026-06-19'),
(20, 'Adama', 'Mansaray', '1992-04-08', 'Female', '23276123420', 'Kenema', '2026-06-19'),
(21, 'James', 'Bangura', '1984-08-22', 'Male', '23276123421', 'Makeni', '2026-06-19'),
(22, 'Yabom', 'Sesay', '1990-01-30', 'Female', '23276123422', 'Port Loko', '2026-06-19'),
(23, 'Sorie', 'Conteh', '1979-06-14', 'Male', '23276123423', 'Koidu', '2026-06-19'),
(24, 'Jeneba', 'Turay', '1993-10-19', 'Female', '23276123424', 'Moyamba', '2026-06-19'),
(25, 'Bai', 'Kallon', '1986-03-07', 'Male', '23276123425', 'Kambia', '2026-06-19');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `role` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `salary` decimal(10,2) NOT NULL CHECK (`salary` > 0),
  `join_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `first_name`, `last_name`, `role`, `phone`, `salary`, `join_date`) VALUES
(1, 'Kadiatu', 'Kamara', 'Receptionist', '23277200001', 350.00, '2020-01-15'),
(2, 'Mohamed', 'Bangura', 'Lab Technician', '23277200002', 450.00, '2019-03-20'),
(3, 'Fatmata', 'Sesay', 'Nurse', '23277200003', 500.00, '2018-06-10'),
(4, 'Alusine', 'Conteh', 'Pharmacist', '23277200004', 550.00, '2017-09-05'),
(5, 'Mariama', 'Turay', 'Records Clerk', '23277200005', 320.00, '2021-02-28'),
(6, 'Ibrahim', 'Kallon', 'Cleaner', '23277200006', 220.00, '2022-05-14'),
(7, 'Hawa', 'Jalloh', 'Nurse', '23277200007', 500.00, '2018-11-22'),
(8, 'Samuel', 'Koroma', 'Security', '23277200008', 250.00, '2020-04-09'),
(9, 'Isatu', 'Musa', 'Lab Assistant', '23277200009', 380.00, '2019-07-18'),
(10, 'Kelfala', 'Sillah', 'Driver', '23277200010', 280.00, '2021-10-03'),
(11, 'Sylvia', 'Fofana', 'Admin Assistant', '23277200011', 360.00, '2020-08-25'),
(12, 'Joseph', 'Dumbuya', 'IT Support', '23277200012', 480.00, '2017-12-12'),
(13, 'Zainab', 'Cole', 'Midwife', '23277200013', 520.00, '2018-03-30'),
(14, 'Amara', 'Barrie', 'Cashier', '23277200014', 340.00, '2022-01-19'),
(15, 'Sia', 'Bah', 'Nurse', '23277200015', 500.00, '2019-06-08'),
(16, 'Emmanuel', 'Lansana', 'Maintenance', '23277200016', 260.00, '2021-09-14'),
(17, 'Mamie', 'Johnson', 'Records Manager', '23277200017', 420.00, '2017-05-22'),
(18, 'Osman', 'Kamara', 'Security', '23277200018', 250.00, '2020-11-05'),
(19, 'Adama', 'Sankoh', 'Pharmacist Assistant', '23277200019', 390.00, '2018-08-17'),
(20, 'James', 'Mansaray', 'Receptionist', '23277200020', 350.00, '2022-03-29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `medicalrecords`
--
ALTER TABLE `medicalrecords`
  ADD PRIMARY KEY (`record_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `medicalrecords`
--
ALTER TABLE `medicalrecords`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE;

--
-- Constraints for table `medicalrecords`
--
ALTER TABLE `medicalrecords`
  ADD CONSTRAINT `medicalrecords_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicalrecords_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
