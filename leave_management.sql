-- phpMyAdmin SQL Dump
-- version 4.7.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 29, 2025 at 01:51 PM
-- Server version: 10.1.25-MariaDB
-- PHP Version: 7.1.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `leave_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_login`
--

CREATE TABLE `admin_login` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_login`
--

INSERT INTO `admin_login` (`username`, `password`) VALUES
('pmg', '123');

-- --------------------------------------------------------

--
-- Table structure for table `apply_leave`
--

CREATE TABLE `apply_leave` (
  `id` int(11) NOT NULL,
  `employee_id` varchar(50) NOT NULL,
  `employee_name` varchar(50) NOT NULL,
  `leave_type` varchar(50) NOT NULL,
  `reason_type` varchar(50) NOT NULL,
  `From_date` date NOT NULL,
  `to_date` date NOT NULL,
  `reason` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `apply_leave`
--

INSERT INTO `apply_leave` (`id`, `employee_id`, `employee_name`, `leave_type`, `reason_type`, `From_date`, `to_date`, `reason`, `status`) VALUES
(2, '50', 'sinchana', 'One Day Leave', '', '2025-07-30', '2025-07-30', 'Headache', 'approved'),
(3, '06', 'Bharath', 'Short Leave', 'casual', '2025-07-28', '2025-07-30', 'cough,Fever', 'approved'),
(4, '37', 'Prashanth', 'Short Leave', 'casual', '2025-07-26', '2025-07-27', 'Casual\r\n', 'approved'),
(5, '06', 'Bharath', 'One Day Leave', 'sick', '2025-07-26', '2025-07-26', 'Emergency ', 'rejected'),
(6, '06', 'Bharath', 'Short Leave', 'casual', '2025-07-29', '2025-07-31', 'Marriage ', 'approved'),
(7, '50', 'sinchana', 'One Day Leave', 'sick', '2025-07-29', '2025-07-29', 'fever', 'approved'),
(8, '49', 'Sheela', 'Short Leave', 'casual', '2025-08-02', '2025-08-03', 'Casual', 'approved'),
(9, '06', 'Bharath', 'Short Leave', 'casual', '2025-08-13', '2025-08-15', 'Sick ', 'approved'),
(10, '06', 'Bharath', 'Short Leave', 'casual', '2025-08-13', '2025-08-15', 'Sick ', 'approved'),
(11, '06', 'Bharath', 'Short Leave', 'sick', '2025-09-18', '2025-09-20', 'Fever', 'approved'),
(12, '06', 'Bharath', 'Short Leave', 'casual', '2025-10-03', '2025-10-04', 'Festival\r\n', 'pending'),
(13, '50', 'sinchana', 'Long Leave', 'emergency', '2025-10-08', '2025-10-11', '-', 'pending'),
(14, '06', 'Bharath', 'One Day Leave', 'sick', '2025-10-16', '2025-10-18', 'qwer', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `employee_id` varchar(50) DEFAULT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `check_in` time DEFAULT NULL,
  `check_out` time DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `employee_name`, `date`, `check_in`, `check_out`, `status`) VALUES
(1, '06', 'Bharath', '2025-07-28', '16:16:37', '16:17:04', 'Late'),
(2, '50', 'sinchana', '2025-07-28', '16:48:48', '16:49:06', 'Absent'),
(3, '50', 'sinchana', '2025-07-29', '21:37:44', '21:38:07', 'Absent'),
(4, '06', 'Bharath', '2025-07-30', '15:33:48', '15:34:05', 'Absent'),
(5, '49', 'Sheela', '2025-07-31', '15:49:50', '15:49:58', 'Absent'),
(6, '06', 'Bharath', '2025-08-06', '18:59:16', '19:06:36', 'Absent'),
(7, '06', 'Bharath', '2025-08-07', '17:43:00', '17:43:53', 'Absent'),
(8, '06', 'Bharath', '2025-08-12', '18:05:35', NULL, 'Absent'),
(9, '50', 'sinchana', '2025-08-14', '18:20:41', '18:56:52', 'Absent'),
(10, '06', 'Bharath', '2025-08-19', '18:53:57', '18:54:03', 'Absent'),
(11, '06', 'Bharath', '2025-09-01', '18:08:41', NULL, 'Absent'),
(12, '06', 'Bharath', '2025-09-08', '18:55:22', NULL, 'Absent'),
(13, '06', 'Bharath', '2025-09-09', '18:20:14', '18:51:15', 'Absent'),
(14, '50', 'sinchana', '2025-09-17', '19:17:35', '19:26:57', 'Absent'),
(15, '06', 'Bharath', '2025-09-29', '18:00:26', '18:24:07', 'Absent'),
(16, '50', 'sinchana', '2025-10-06', '18:23:19', NULL, 'Absent'),
(17, '06', 'Bharath', '2025-10-06', '18:23:24', NULL, 'Absent'),
(18, '36', 'Nagashri', '2025-10-13', '15:19:58', NULL, 'Absent'),
(19, '06', 'Bharath', '2025-10-14', '18:36:46', '18:43:21', 'Absent'),
(20, '06', 'Bharath', '2025-10-27', '18:04:10', '18:04:58', 'Absent'),
(21, '06', 'Bharath', '2025-10-29', '18:01:57', NULL, 'Absent'),
(22, '50', 'sinchana', '2025-10-29', '18:02:03', NULL, 'Absent');

-- --------------------------------------------------------

--
-- Table structure for table `employee_register`
--

CREATE TABLE `employee_register` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `employee_name` varchar(50) NOT NULL,
  `dob` date NOT NULL,
  `email` varchar(50) NOT NULL,
  `phoneno` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `leave_balance` int(11) DEFAULT '15'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employee_register`
--

INSERT INTO `employee_register` (`id`, `employee_id`, `employee_name`, `dob`, `email`, `phoneno`, `password`, `leave_balance`) VALUES
(1, 6, 'Bharath', '2004-11-14', 'bharath@gmail.com', '9876543210', '123', 3),
(2, 50, 'sinchana', '2003-08-22', 'sinchana@gmail.com', '8765432190', '123', 10),
(3, 37, 'Prashanth', '2004-07-03', 'prashanthmshiralagi@gmail.com', '654321890', '123', 10),
(4, 49, 'Sheela', '2004-04-12', 'sheela@gmail.com', '8765432190', '123', 13),
(5, 4, 'Ashwin', '2004-04-30', 'ashwin@gmail.com', '9876543210', '123', 15),
(6, 36, 'Nagashri', '2004-03-29', 'sajjannagashri@gmail.com', '9876543210', '1234', 15);

-- --------------------------------------------------------

--
-- Table structure for table `employee_salary`
--

CREATE TABLE `employee_salary` (
  `employee_id` int(11) DEFAULT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phoneno` varchar(15) DEFAULT NULL,
  `total_working_days` int(11) DEFAULT NULL,
  `days_present` int(11) DEFAULT NULL,
  `days_on_leave` int(11) DEFAULT NULL,
  `leave_without_pay` int(11) DEFAULT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `hra` decimal(10,2) DEFAULT NULL,
  `da` decimal(10,2) DEFAULT NULL,
  `pf_deduction` decimal(10,2) DEFAULT NULL,
  `bonus_amount` decimal(10,2) DEFAULT NULL,
  `total_salary` decimal(10,2) DEFAULT NULL,
  `salary_in_words` text,
  `month` varchar(10) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `net_salary` double DEFAULT NULL,
  `generated_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employee_salary`
--

INSERT INTO `employee_salary` (`employee_id`, `employee_name`, `dob`, `email`, `phoneno`, `total_working_days`, `days_present`, `days_on_leave`, `leave_without_pay`, `basic_salary`, `hra`, `da`, `pf_deduction`, `bonus_amount`, `total_salary`, `salary_in_words`, `month`, `year`, `net_salary`, `generated_at`) VALUES
(6, 'Bharath', '2004-11-15', 'bharathkshet@gmail.com', '8765432044', 30, 25, 5, 0, '35000.00', '3000.00', '2500.00', '4860.00', '500.00', '36140.00', 'Thirty-Six Thousand One Hundred Forty Only', 'July', 2025, 36140, '2025-07-30 16:00:44'),
(6, 'Bharath', '2004-11-14', 'bharathkshet@gmail.com', '9876543210', 0, 0, 0, 0, '35000.00', '5000.00', '2500.00', '5100.00', '100.00', '37500.00', 'Thirty Seven Thousand Five Hundred Only', 'August', 2025, 37500, '2025-08-12 18:09:44'),
(50, 'sinchana', '2003-08-22', 'sinchana@123', '8765432190', 0, 0, 0, 0, '35000.00', '5000.00', '4000.00', '5280.00', '0.00', '38720.00', 'Thirty Eight Thousand Seven Hundred Twenty Only', 'August', 2025, 38720, '2025-08-14 18:19:01'),
(50, 'sinchana', '2003-08-22', 'sinchana@123', '9876543210', 1, 0, 0, 1, '40000.00', '12000.00', '5000.00', '6840.00', '0.00', '50160.00', 'Fifty Thousand One Hundred Sixty Only', 'August', 2025, 50160, '2025-08-21 18:23:16'),
(6, 'Bharath', '2004-11-15', 'bharath@gmail.com', '9876543210', 0, 0, 0, 0, '35000.00', '4000.00', '3500.00', '5100.00', '0.00', '37400.00', 'Thirty Seven Thousand Four Hundred Only', 'September', 2025, 37400, '2025-09-10 19:01:12'),
(6, 'Bharath', '2025-10-27', 'bharathkshet@gmail.com', '9876543210', 0, 0, 0, 0, '30000.00', '5000.00', '6000.00', '4920.00', '0.00', '36080.00', 'Thirty Six Thousand Eighty Only', 'October', 2025, 36080, '2025-10-27 18:18:23');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `event_date` date NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `event_date`, `title`, `category`) VALUES
(1, '2025-11-01', 'Karnataka Rajyotsava', 'Holiday'),
(2, '2025-11-14', 'Childern\'s Day', 'Other');

-- --------------------------------------------------------

--
-- Table structure for table `leave_cancellation_requests`
--

CREATE TABLE `leave_cancellation_requests` (
  `id` int(11) NOT NULL,
  `employee_id` varchar(50) DEFAULT NULL,
  `leave_id` varchar(50) DEFAULT NULL,
  `reason` text,
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `leave_cancellation_requests`
--

INSERT INTO `leave_cancellation_requests` (`id`, `employee_id`, `leave_id`, `reason`, `status`) VALUES
(1, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(2, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(3, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(4, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(5, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(6, '06', '3', 'Employee requested leave cancellation', 'Approved'),
(7, '06', '10', 'Employee requested leave cancellation', 'Approved'),
(8, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(9, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(10, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(11, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(12, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(13, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(14, '06', '5', 'Employee requested leave cancellation', 'Approved'),
(15, '50', '13', 'Employee requested leave cancellation', 'Pending'),
(16, '06', '12', 'Employee requested leave cancellation', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `total_employees`
--

CREATE TABLE `total_employees` (
  `employee_id` varchar(50) NOT NULL,
  `employee_name` varchar(50) NOT NULL,
  `dob` date NOT NULL,
  `email` varchar(50) NOT NULL,
  `phoneno` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `apply_leave`
--
ALTER TABLE `apply_leave`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_register`
--
ALTER TABLE `employee_register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_cancellation_requests`
--
ALTER TABLE `leave_cancellation_requests`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `apply_leave`
--
ALTER TABLE `apply_leave`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
--
-- AUTO_INCREMENT for table `employee_register`
--
ALTER TABLE `employee_register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `leave_cancellation_requests`
--
ALTER TABLE `leave_cancellation_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
