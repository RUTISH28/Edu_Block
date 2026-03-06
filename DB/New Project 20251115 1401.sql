-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.5.34


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema edu_block
--

CREATE DATABASE IF NOT EXISTS edu_block;
USE edu_block;

--
-- Definition of table `college_register`
--

DROP TABLE IF EXISTS `college_register`;
CREATE TABLE `college_register` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `college_name` varchar(100) DEFAULT NULL,
  `college_code` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `address` text,
  `affiliation` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `college_register`
--

/*!40000 ALTER TABLE `college_register` DISABLE KEYS */;
/*!40000 ALTER TABLE `college_register` ENABLE KEYS */;


--
-- Definition of table `company_register`
--

DROP TABLE IF EXISTS `company_register`;
CREATE TABLE `company_register` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(150) DEFAULT NULL,
  `company_code` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `address` text,
  `industry` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `company_register`
--

/*!40000 ALTER TABLE `company_register` DISABLE KEYS */;
/*!40000 ALTER TABLE `company_register` ENABLE KEYS */;


--
-- Definition of table `company_verification_results`
--

DROP TABLE IF EXISTS `company_verification_results`;
CREATE TABLE `company_verification_results` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `request_id` int(11) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `student_name` varchar(100) DEFAULT NULL,
  `student_email` varchar(100) DEFAULT NULL,
  `uni_roll_no` varchar(50) DEFAULT NULL,
  `institution` varchar(100) DEFAULT NULL,
  `branch` varchar(50) DEFAULT NULL,
  `passedout_yr` varchar(20) DEFAULT NULL,
  `college_id` int(11) DEFAULT NULL,
  `college_email` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `company_email` varchar(100) DEFAULT NULL,
  `doc_type` varchar(100) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `hash_value` varchar(255) DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `doc_id` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `company_verification_results`
--

/*!40000 ALTER TABLE `company_verification_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `company_verification_results` ENABLE KEYS */;


--
-- Definition of table `doc_requesting_mail`
--

DROP TABLE IF EXISTS `doc_requesting_mail`;
CREATE TABLE `doc_requesting_mail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) DEFAULT NULL,
  `student_name` varchar(100) DEFAULT NULL,
  `student_email` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `company_email` varchar(100) DEFAULT NULL,
  `doc_type` varchar(100) DEFAULT NULL,
  `requested_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `doc_id` varchar(45) NOT NULL,
  `hash_value` varchar(450) NOT NULL,
  `status` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doc_requesting_mail`
--

/*!40000 ALTER TABLE `doc_requesting_mail` DISABLE KEYS */;
/*!40000 ALTER TABLE `doc_requesting_mail` ENABLE KEYS */;


--
-- Definition of table `student_documents`
--

DROP TABLE IF EXISTS `student_documents`;
CREATE TABLE `student_documents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uni_roll_no` varchar(50) DEFAULT NULL,
  `student_name` varchar(150) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `institution` varchar(200) DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL,
  `passedout_yr` varchar(10) DEFAULT NULL,
  `doc_type` varchar(100) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `hash_value` varchar(512) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `student_id` varchar(45) NOT NULL,
  `college_id` varchar(45) NOT NULL,
  `college_email` varchar(45) NOT NULL,
  `qr_bytes` longblob NOT NULL,
  `cid_value` varchar(455) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student_documents`
--

/*!40000 ALTER TABLE `student_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_documents` ENABLE KEYS */;


--
-- Definition of table `student_qr_responses`
--

DROP TABLE IF EXISTS `student_qr_responses`;
CREATE TABLE `student_qr_responses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_email` varchar(100) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `company_email` varchar(100) NOT NULL,
  `company_name` varchar(100) NOT NULL,
  `doc_type` varchar(100) NOT NULL,
  `hash_value` varchar(255) NOT NULL,
  `qr_code` longblob NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `doc_id` varchar(45) NOT NULL,
  `student_id` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student_qr_responses`
--

/*!40000 ALTER TABLE `student_qr_responses` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_qr_responses` ENABLE KEYS */;


--
-- Definition of table `student_register`
--

DROP TABLE IF EXISTS `student_register`;
CREATE TABLE `student_register` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `institution` varchar(150) DEFAULT NULL,
  `passedout_yr` varchar(45) NOT NULL,
  `branch` varchar(45) NOT NULL,
  `uni_num` varchar(45) NOT NULL,
  `mobile_num` varchar(45) NOT NULL,
  `profile_image` longblob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student_register`
--

/*!40000 ALTER TABLE `student_register` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_register` ENABLE KEYS */;


--
-- Definition of table `verification_requests`
--

DROP TABLE IF EXISTS `verification_requests`;
CREATE TABLE `verification_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) DEFAULT NULL,
  `student_name` varchar(100) DEFAULT NULL,
  `student_email` varchar(100) DEFAULT NULL,
  `uni_roll_no` varchar(50) DEFAULT NULL,
  `institution` varchar(100) DEFAULT NULL,
  `branch` varchar(50) DEFAULT NULL,
  `passedout_yr` varchar(10) DEFAULT NULL,
  `college_id` int(11) DEFAULT NULL,
  `college_email` varchar(100) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `company_email` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `requested_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `doc_type` varchar(45) NOT NULL,
  `doc_id` varchar(45) NOT NULL,
  `status2` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `verification_requests`
--

/*!40000 ALTER TABLE `verification_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `verification_requests` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
