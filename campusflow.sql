-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2024 at 03:27 PM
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
-- Database: `campusflow`
--

-- --------------------------------------------------------

--
-- Table structure for table `addnotice`
--

CREATE TABLE `addnotice` (
  `id` int(11) NOT NULL,
  `title` varchar(20) NOT NULL,
  `description` text NOT NULL,
  `img` varchar(150) NOT NULL,
  `department` varchar(30) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `mobile` varchar(30) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `gmail` varchar(50) NOT NULL,
  `password` varchar(20) NOT NULL,
  `role` varchar(10) NOT NULL,
  `img` varchar(150) NOT NULL,
  `user_id` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `mobile`, `user_name`, `gmail`, `password`, `role`, `img`, `user_id`) VALUES
(6, '9965656561', 'bhartbhai', 'admin@gmail.com', 'admin', 'admin', 'media/Professors/bhart.jpg', '65'),
(16, '7862924997', 'rushi maru', 'rushi@gmail.com', 'student@4997', 'student', 'media/student/rushi.avif', '52'),
(17, '6359440694', 'kishan vaghani', 'kishan@gmail.com', 'student@0694', 'student', 'media/student/kishan.png', '53'),
(18, '9965656561', 'bhartbhai shah', 'bhart@gmail.com', 'staff@6561', 'staff', 'media/Professors/bhart.jpg', '65'),
(19, '9928296017', 'shureshbhai solanki', 'shuresh@gmail.com', 'staff@6017', 'staff', 'media/Professors/shruesh.jpg', '67'),
(20, '7048688671', 'pranav vadhel', 'pranav@gmail.com', 'student@8671', 'student', 'media/student/pranav.jpg', '54'),
(21, '9856401836', 'poojan trivadi', 'poojan@gmail.com', 'student@1836', 'student', 'media/student/poojan.webp', '55'),
(22, '7056410251', 'yash satiya', 'yash@gmail.com', 'student@0251', 'student', 'media/student/yash.webp', '56'),
(23, '7052641025', 'jayeshbhai soni', 'jayesh@gmail.com', 'staff@1025', 'staff', 'media/Professors/jaysh.jpg', '69'),
(24, '7574767172', 'dharmeshbhai rathod', 'Dharmesh@gmail.com', 'staff@7172', 'staff', 'media/Professors/dharmesh.jpg', '70');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `id` int(11) NOT NULL,
  `img` varchar(150) NOT NULL,
  `dept_name` varchar(7) NOT NULL,
  `year` int(20) NOT NULL,
  `fees` int(10) NOT NULL,
  `HOD` varchar(30) NOT NULL,
  `no_of_students` int(4) NOT NULL,
  `brief` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`id`, `img`, `dept_name`, `year`, `fees`, `HOD`, `no_of_students`, `brief`) VALUES
(15, 'media/department/bsc.it', 'Bsc.it', 3, 66000, 'pareshbhai', 60, '\"BScIT\" typically stands for Bachelor of Science i'),
(16, 'media/department/BCA.jpeg', 'BCA', 3, 70000, 'Kalpeshbhai ', 350, 'The Bachelor of Computer Applications (BCA) is a t'),
(20, 'media/department/bcom.jpg', 'B.com', 3, 50000, 'Niyatiben dave', 60, 'Bachelor of Commerce (BCom) is a three-year undergraduate program designed to provide students with a strong foundation in business and commerce. The curriculum typically includes core subjects such a'),
(24, 'media/department/mahashivratri.jpg', 'MCA', 2, 50000, 'pareshbhai', 60, 'kishan');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `id` int(11) NOT NULL,
  `title` varchar(30) NOT NULL,
  `img` varchar(150) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `description` text NOT NULL,
  `department` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`id`, `title`, `img`, `date`, `description`, `department`) VALUES
(17, 'Dance Club', 'media/notice/dance.jpg', '2024-03-07', 'Join us for an unforgettable evening of enchanting rhythm and captivating movements at \"Rhythmic Fusion: A Dance Spectacle.\" This extraordinary dance event promises to be a celebration of diverse dance styles, bringing together talented performers from various genres to create a mesmerizing fusion of movement and music.', 'Bcom');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `message` varchar(250) NOT NULL,
  `gmail` varchar(30) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `subject` varchar(30) NOT NULL,
  `img` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `message`, `gmail`, `mobile`, `subject`, `img`) VALUES
(29, 'kishan', 'Attending CampusFlow  was a transformative journey marked by exceptional faculty support and a rigorous yet relevant curriculum. The nurturing environment fostered personal growth, academic excellence, and community engagement, enabling me to pursue ', 'kishan@gmail.com', '6359440694', 'Web Design', 'media/kishan.png');

-- --------------------------------------------------------

--
-- Table structure for table `fees`
--

CREATE TABLE `fees` (
  `id` int(11) NOT NULL,
  `roll_no` int(10) NOT NULL,
  `name` varchar(50) NOT NULL,
  `department` varchar(10) NOT NULL,
  `city` varchar(20) NOT NULL,
  `number` varchar(14) NOT NULL,
  `status` varchar(15) NOT NULL,
  `amount` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fees`
--

INSERT INTO `fees` (`id`, `roll_no`, `name`, `department`, `city`, `number`, `status`, `amount`) VALUES
(23, 2122184, 'kishan Dave', 'BCA', 'city1111', '6359440694jbas', 'pending', 66000),
(24, 2122314, 'rushi maru', 'BCA', 'bhavnager', '7862924997', 'pending', 66000),
(25, 2122184, 'kishan vaghani', 'BCA', 'bhavnager', '6359440694', 'pending', 66000),
(26, 2122183, 'pranav vadhel', 'BCA', 'bhavnager', '7048688671', 'pending', 66000),
(27, 2122181, 'poojan trivadi', 'BCA', 'bhavnager', '9856401836', 'pending', 66000),
(28, 2122201, 'yash satiya', 'BCA', 'bhavnager', '7056410251', 'pending', 66000);

-- --------------------------------------------------------

--
-- Table structure for table `matrials`
--

CREATE TABLE `matrials` (
  `id` int(11) NOT NULL,
  `department` varchar(10) NOT NULL,
  `title` varchar(20) NOT NULL,
  `subject` varchar(20) NOT NULL,
  `teacher` varchar(30) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `assignment` varchar(150) NOT NULL,
  `sem` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `matrials`
--

INSERT INTO `matrials` (`id`, `department`, `title`, `subject`, `teacher`, `date`, `assignment`, `sem`) VALUES
(17, 'BCA', 'assignment-1', 'DCN', 'shureshbhai', '2024-03-15', 'media/matrial/campusflow (1).sql', 'sem 1'),
(18, 'B.com', 'S.E unit-2', 'S.E', 'bhartbhai', '2024-03-15', 'media/matrial/campusflow (1).sql', 'sem 6');

-- --------------------------------------------------------

--
-- Table structure for table `period`
--

CREATE TABLE `period` (
  `id` int(11) NOT NULL,
  `img` varchar(250) NOT NULL,
  `department` varchar(30) NOT NULL,
  `sem` varchar(30) NOT NULL,
  `teacher` varchar(50) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `period`
--

INSERT INTO `period` (`id`, `img`, `department`, `sem`, `teacher`, `date`) VALUES
(5, 'media/time_table/time-2.png', 'Bsc.it', 'sem 1', '1', '2024-04-08'),
(6, 'media/time_table/time-1.jpg', 'BCA', 'sem 3', '1', '2024-04-08'),
(7, 'media/time_table/time-2.png', 'Bsc.it', 'sem 1', '1', '2024-04-08'),
(8, 'media/time_table/time-2.png', 'MCA', 'sem 1', '1', '2024-04-08');

-- --------------------------------------------------------

--
-- Table structure for table `result`
--

CREATE TABLE `result` (
  `id` int(11) NOT NULL,
  `department` varchar(10) NOT NULL,
  `title` varchar(20) NOT NULL,
  `subject` varchar(20) NOT NULL,
  `teacher` varchar(30) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `assignment` varchar(150) NOT NULL,
  `sem` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `result`
--

INSERT INTO `result` (`id`, `department`, `title`, `subject`, `teacher`, `date`, `assignment`, `sem`) VALUES
(17, 'BCA', 'BCA sem 2 (2061)', '-', '1 ', '2024-04-08', 'media/result/PL SQL ASSIGNMENT-2 - solution.pdf', 'sem 3'),
(18, 'BCA', 'MCA(2061)', 'S.E', '1 ', '2024-04-08', 'media/result/Progress Reort 3 _rushi.pdf', 'sem 4');

-- --------------------------------------------------------

--
-- Table structure for table `sem`
--

CREATE TABLE `sem` (
  `id` int(10) NOT NULL,
  `name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sem`
--

INSERT INTO `sem` (`id`, `name`) VALUES
(1, 'sem 1'),
(2, 'sem 2'),
(3, 'sem 3'),
(4, 'sem 4'),
(5, 'sem 5'),
(6, 'sem 6'),
(7, 'sem 7'),
(8, 'sem 8');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `first_name` varchar(25) NOT NULL,
  `last_name` varchar(25) NOT NULL,
  `student_phone` varchar(14) NOT NULL,
  `DOB` varchar(20) NOT NULL,
  `age` int(3) NOT NULL,
  `gender` varchar(7) NOT NULL,
  `department` varchar(10) NOT NULL,
  `sem` varchar(11) NOT NULL,
  `email` varchar(30) NOT NULL,
  `roll_no` int(7) NOT NULL,
  `class` varchar(1) NOT NULL,
  `admission_no` int(10) NOT NULL,
  `admission_date` varchar(20) NOT NULL,
  `academic_year` int(10) NOT NULL,
  `current_address` varchar(100) NOT NULL,
  `permanent_address` varchar(100) NOT NULL,
  `city` varchar(10) NOT NULL,
  `father_name` varchar(30) NOT NULL,
  `father_mobile` varchar(14) NOT NULL,
  `father_occupation` varchar(20) NOT NULL,
  `mother_name` varchar(30) NOT NULL,
  `mother_mobile` varchar(14) NOT NULL,
  `cast` varchar(10) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `fess_status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `first_name`, `last_name`, `student_phone`, `DOB`, `age`, `gender`, `department`, `sem`, `email`, `roll_no`, `class`, `admission_no`, `admission_date`, `academic_year`, `current_address`, `permanent_address`, `city`, `father_name`, `father_mobile`, `father_occupation`, `mother_name`, `mother_mobile`, `cast`, `photo`, `fess_status`) VALUES
(52, 'rushi', 'maru', '7862924997', 'Wednesday 07 April 2', 21, 'Male', 'BCA', '6', 'rushi@gmail.com', 2122314, 'E', 101, 'Thursday 08 April 20', 2021, 'kaliyabid', 'kaliyabid', 'bhavnager', 'dharmendrabhai', '9712111663', 'labour work', 'heenaben', '9712111663', 'Luhar', 'media/student/rushi.avif', ''),
(53, 'kishan', 'vaghani', '6359440694', 'Thursday 17 June 200', 20, 'Male', 'MCA', '4', 'kishan@gmail.com', 2122184, 'C', 102, 'Thursday 08 April 20', 2021, 'kaliyabid', 'kaliyabid', 'bhavnager', 'vipulbhai', '9428640194', 'Dimond worker', 'shilabhen', '8200667081', 'Patel', 'media/student/kishan.png', ''),
(54, 'pranav', 'vadhel', '7048688671', 'Saturday 29 May 2004', 20, 'Male', 'B.com', '6', 'pranav@gmail.com', 2122183, 'C', 103, 'Thursday 08 April 20', 2021, 'bhartnagar', 'bhartnagar', 'bhavnager', 'dilipbhai', '9875641032', 'clothes', 'hiraben', '9728364510', 'Darji', 'media/student/pranav.jpg', ''),
(55, 'poojan', 'trivadi', '9856401836', 'Friday 08 October 20', 20, 'Male', 'BCA', '4', 'poojan@gmail.com', 2122181, 'A', 104, 'Thursday 08 April 20', 2021, 'hilldrive', 'hilldrive', 'bhavnager', 'mehulbhai', '8564825741', 'I.T company', 'mayuriben', '8524102563', 'brahman', 'media/student/poojan.webp', ''),
(56, 'yash', 'satiya', '7056410251', 'Sunday 18 January 20', 21, 'Male', 'BCA', '4', 'yash@gmail.com', 2122201, 'D', 105, 'Thursday 08 April 20', 2021, 'kaliyabid', 'kaliyabid', 'bhavnager', 'dharmeshbhai', '8547521026', 'job', 'rinaben', '8587415250', 'bharvad', 'media/student/yash.webp', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_attendance`
--

CREATE TABLE `tbl_attendance` (
  `id` int(11) NOT NULL,
  `roll` int(11) NOT NULL,
  `attend` varchar(255) NOT NULL,
  `att_time` date NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_attendance`
--

INSERT INTO `tbl_attendance` (`id`, `roll`, `attend`, `att_time`) VALUES
(67, 2122314, 'present', '2024-04-08'),
(66, 2122184, 'absent', '2024-04-08'),
(65, 2122183, 'present', '2024-04-08'),
(64, 2122181, 'absent', '2024-04-08'),
(63, 2122201, 'present', '2024-04-08'),
(68, 101, '', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_student`
--

CREATE TABLE `tbl_student` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `roll` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_student`
--

INSERT INTO `tbl_student` (`id`, `name`, `roll`) VALUES
(17, 'yash satiya', 2122201),
(16, 'poojan trivadi', 2122181),
(15, 'pranav vadhel', 2122183),
(14, 'kishan vaghani', 2122184),
(13, 'rushi maru', 2122314),
(18, 'jone', 101);

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `id` int(11) NOT NULL,
  `first_name` varchar(25) NOT NULL,
  `last_name` varchar(25) NOT NULL,
  `phone` varchar(14) NOT NULL,
  `DOB` varchar(30) NOT NULL,
  `age` int(3) NOT NULL,
  `gender` varchar(7) NOT NULL,
  `department` varchar(10) NOT NULL,
  `email` varchar(30) NOT NULL,
  `salary` int(8) NOT NULL,
  `DOB_joining` varchar(20) NOT NULL,
  `address` varchar(100) NOT NULL,
  `subject` varchar(10) NOT NULL,
  `photo` varchar(160) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`id`, `first_name`, `last_name`, `phone`, `DOB`, `age`, `gender`, `department`, `email`, `salary`, `DOB_joining`, `address`, `subject`, `photo`) VALUES
(65, 'bhartbhai', 'shah', '9965656561', 'Saturday 08 April 2000 - 10:07', 24, 'Male', 'B.com', 'bhart@gmail.com', 40000, 'Friday 08 April 2022', 'bhartnagar', 'S.E', 'media/Professors/bhart.jpg'),
(66, 'shureshbhai', 'solanki', '9928296017', 'Wednesday 08 April 1998 - 10:2', 26, 'Male', 'BCA', 'shuresh@gmail.com', 50000, 'Saturday 08 February', 'sardarnagr', 'DCN', 'media/Professors/shruesh.jpg'),
(68, 'jayeshbhai', 'soni', '7052641025', 'Saturday 08 April 1995 - 10:43', 29, 'Male', 'BCA', 'jayesh@gmail.com', 44000, 'Saturday 08 April 20', 'kaliyabid', 'Animation', 'media/Professors/jaysh.jpg'),
(70, 'dharmeshbhai', 'rathod', '7574767172', 'Friday 08 April 1994 - 14:10', 30, 'Male', 'BCA', 'Dharmesh@gmail.com', 30000, 'Thursday 08 April 20', 'hilldrive', 'OS', 'media/Professors/dharmesh.jpg'),
(72, 'kishan', 'Dave', '+91 6359440694', 'Saturday 27 April 2024 - 16:36', 34, 'Male', 'BCA', 'niravdave@gmail.com', 63000, 'Monday 08 April 2024', 'kaliyabid', 'S.E', 'media/Professors/driver 1.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `time_tables`
--

CREATE TABLE `time_tables` (
  `id` int(11) NOT NULL,
  `img` varchar(250) NOT NULL,
  `department` varchar(30) NOT NULL,
  `sem` varchar(30) NOT NULL,
  `teacher` varchar(50) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `time_tables`
--

INSERT INTO `time_tables` (`id`, `img`, `department`, `sem`, `teacher`, `date`) VALUES
(5, 'media/time_table/time-2.png', 'Bsc.it', 'sem 2', '1', '2024-04-08');

-- --------------------------------------------------------

--
-- Table structure for table `transport`
--

CREATE TABLE `transport` (
  `id` int(11) NOT NULL,
  `image` varchar(150) NOT NULL,
  `driver_name` varchar(50) NOT NULL,
  `mobile` varchar(14) NOT NULL,
  `license_no` varchar(20) NOT NULL,
  `vehical_no` varchar(15) NOT NULL,
  `route_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transport`
--

INSERT INTO `transport` (`id`, `image`, `driver_name`, `mobile`, `license_no`, `vehical_no`, `route_name`) VALUES
(15, 'media/transport/driver 1.jpg', 'rameshbhai soni', '7048686870', 'TN99 2121214455', 'gj4-ig-2002', 'kaliyabid'),
(16, 'media/transport/driver2.avif', 'dhruvbhai rathod', '8548757402', 'TN99 2121214466', 'gj4-ig-1010', 'bhartnagar'),
(17, 'media/transport/driver3.jpg', 'dineshbhai rathod', '6545854857', 'TN99 2121214457', 'gj4-EE-55', 'vijyrajnagar');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addnotice`
--
ALTER TABLE `addnotice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fees`
--
ALTER TABLE `fees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `matrials`
--
ALTER TABLE `matrials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `period`
--
ALTER TABLE `period`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sem`
--
ALTER TABLE `sem`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_attendance`
--
ALTER TABLE `tbl_attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_student`
--
ALTER TABLE `tbl_student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `time_tables`
--
ALTER TABLE `time_tables`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transport`
--
ALTER TABLE `transport`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addnotice`
--
ALTER TABLE `addnotice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `event`
--
ALTER TABLE `event`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `fees`
--
ALTER TABLE `fees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `matrials`
--
ALTER TABLE `matrials`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `period`
--
ALTER TABLE `period`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `result`
--
ALTER TABLE `result`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `sem`
--
ALTER TABLE `sem`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `tbl_attendance`
--
ALTER TABLE `tbl_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `tbl_student`
--
ALTER TABLE `tbl_student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `teacher`
--
ALTER TABLE `teacher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `time_tables`
--
ALTER TABLE `time_tables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `transport`
--
ALTER TABLE `transport`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
