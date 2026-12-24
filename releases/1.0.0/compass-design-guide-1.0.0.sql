-- Compass Design Guide 1.0.0: tables and fictional sample rows (MariaDB / MySQL)

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_PROJECT`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_PROJECT` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `PROJECT_NAME` varchar(255) DEFAULT NULL,
  `PROJECT_CODE` varchar(10) DEFAULT NULL,
  `DESCRIPTION` varchar(2000) DEFAULT NULL,
  `DEPARTMENT` varchar(255) DEFAULT NULL,
  `LEAD_NAME` varchar(255) DEFAULT NULL,
  `DUE_DATE` date DEFAULT NULL,
  `STATUS_ID` int(11) DEFAULT NULL,
  `STATUS_REASON` varchar(1000) DEFAULT NULL,
  `CREATED_BY` varchar(255) DEFAULT NULL,
  `CREATED_ON` datetime(6) DEFAULT NULL,
  `MODIFIED_BY` varchar(255) DEFAULT NULL,
  `MODIFIED_ON` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UK_e7sqecpq6q8hqadxfc6k1ypf` (`PROJECT_CODE`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `CDG_SAMPLE_PROJECT`
--

INSERT INTO `CDG_SAMPLE_PROJECT` (`ID`, `PROJECT_NAME`, `PROJECT_CODE`, `DESCRIPTION`, `DEPARTMENT`, `LEAD_NAME`, `DUE_DATE`, `STATUS_ID`, `STATUS_REASON`, `CREATED_BY`, `CREATED_ON`, `MODIFIED_BY`, `MODIFIED_ON`) VALUES
(1, 'Records Digitization', 'RDIG', 'Scan and index the paper archive so that staff can search it from their desks.', 'Operations', 'Jordan Lee', '2027-03-31', 2, NULL, NULL, '2026-09-02 14:10:00.000000', NULL, '2026-12-18 15:20:00.000000'),
(2, 'Visitor Badge Renewal', 'VBR', 'Let regular visitors renew a badge online before they arrive.', 'Facilities', 'Sam Rivera', '2027-01-15', 2, NULL, NULL, '2026-09-10 13:00:00.000000', NULL, '2026-12-17 18:05:00.000000'),
(3, 'Grant Intake Portal', 'GIP', 'One place for applicants to submit a grant request and follow it.', 'Programs', 'Priya Nair', '2027-05-28', 1, NULL, NULL, '2026-12-01 16:45:00.000000', NULL, '2026-12-16 14:30:00.000000'),
(4, 'Fleet Maintenance Tracker', 'FMT', 'Plan vehicle services and see which ones are overdue.', 'Operations', 'Chris Morgan', '2026-12-11', 2, NULL, NULL, '2026-07-21 12:15:00.000000', NULL, '2026-12-15 20:10:00.000000'),
(5, 'Training Catalog Refresh', 'TCR', 'Bring course descriptions up to date and retire old courses.', 'Human Resources', 'Alex Kim', '2027-02-26', 3, 'Waiting for the new course list.', NULL, '2026-08-04 15:30:00.000000', NULL, '2026-12-14 16:00:00.000000'),
(6, 'Space Reservation', 'SPR', 'Book rooms and desks and free the ones that nobody uses.', 'Facilities', 'Taylor Brooks', '2026-11-30', 4, NULL, NULL, '2026-05-12 13:40:00.000000', NULL, '2026-12-02 19:25:00.000000'),
(7, 'Policy Library', 'PLIB', 'Keep approved policies in one place with an owner and a review date.', 'Legal', 'Morgan Diaz', '2027-04-16', 2, NULL, NULL, '2026-10-06 14:55:00.000000', NULL, '2026-12-12 17:35:00.000000'),
(8, 'Contractor Onboarding', 'CONB', 'Collect papers and access requests before the first day.', 'Human Resources', 'Robin Patel', '2027-01-29', 2, 'The first group of contractors starts in January.', NULL, '2026-11-18 18:20:00.000000', NULL, '2026-12-24 16:07:35.520000'),
(9, 'Inventory Count', 'INVC', 'Count equipment twice a year with a phone and a barcode.', 'Operations', 'Casey Nguyen', '2026-10-30', 4, NULL, NULL, '2026-04-08 12:30:00.000000', NULL, '2026-11-04 15:50:00.000000'),
(10, 'Community Event Calendar', 'CEC', 'Publish events and collect sign-ups.', 'Programs', 'Jamie Ortiz', '2027-06-18', 3, 'The program team is choosing a new lead.', NULL, '2026-10-20 17:10:00.000000', NULL, '2026-12-09 14:45:00.000000'),
(11, 'Records Request Desk', 'RRD', 'Answer requests for records within the promised time.', 'Legal', 'Drew Campbell', '2027-02-12', 2, NULL, NULL, '2026-08-27 13:25:00.000000', NULL, '2026-12-08 16:40:00.000000'),
(12, 'Energy Use Dashboard', 'EUD', 'Show energy use by building and month.', 'Facilities', 'Avery Chen', '2027-07-30', 1, NULL, NULL, '2026-12-07 19:00:00.000000', NULL, '2026-12-07 19:00:00.000000'),
(13, 'Mail Room Scanning', 'MRS', 'Scan incoming letters and send each one to the right inbox.', 'Operations', 'Reese Walker', '2027-09-10', 1, NULL, NULL, '2026-12-24 16:07:38.740000', NULL, '2026-12-24 16:19:19.290000');

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_PROJECT_EVENT_HISTORY`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_PROJECT_EVENT_HISTORY` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TIMESTAMP` datetime(6) DEFAULT NULL,
  `USER` varchar(255) DEFAULT NULL,
  `EVENT_TYPE_ID` int(11) DEFAULT NULL,
  `AUTOMATION_TYPE_ID` int(11) DEFAULT NULL,
  `COMMENT` varchar(4000) DEFAULT NULL,
  `RECORD_ID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `CDG_SAMPLE_PROJECT_EVENT_HISTORY`
--

INSERT INTO `CDG_SAMPLE_PROJECT_EVENT_HISTORY` (`ID`, `TIMESTAMP`, `USER`, `EVENT_TYPE_ID`, `AUTOMATION_TYPE_ID`, `COMMENT`, `RECORD_ID`) VALUES
(1, '2026-12-24 16:07:35.520000', 'Administrator', 3, 1, 'The first group of contractors starts in January.', 8),
(2, '2026-12-24 16:07:38.740000', 'Administrator', 1, 1, 'Created Mail Room Scanning', 13),
(3, '2026-12-24 16:19:19.290000', 'Administrator', 2, 1, 'Changed the details of Mail Room Scanning', 13);

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_PROJECT_EVENT_TYPE`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_PROJECT_EVENT_TYPE` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `EVENT_NAME` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `CDG_SAMPLE_PROJECT_EVENT_TYPE`
--

INSERT INTO `CDG_SAMPLE_PROJECT_EVENT_TYPE` (`ID`, `EVENT_NAME`) VALUES
(1, 'Created Project'),
(2, 'Changed Details'),
(3, 'Changed Status');

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_PROJECT_REPLY_THREAD`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_PROJECT_REPLY_THREAD` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `USER` varchar(255) DEFAULT NULL,
  `REPLY` varchar(4000) DEFAULT NULL,
  `TIMESTAMP` datetime(6) DEFAULT NULL,
  `EVENT_ID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_PROJECT_SUBSCRIBER`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_PROJECT_SUBSCRIBER` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `USER` varchar(255) DEFAULT NULL,
  `RECORD_ID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `CDG_SAMPLE_STATUS`
--

CREATE TABLE IF NOT EXISTS `CDG_SAMPLE_STATUS` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `LABEL` varchar(255) DEFAULT NULL,
  `SORT_ORDER` int(11) DEFAULT NULL,
  `IS_ACTIVE` bit(1) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `CDG_SAMPLE_STATUS`
--

INSERT INTO `CDG_SAMPLE_STATUS` (`ID`, `LABEL`, `SORT_ORDER`, `IS_ACTIVE`) VALUES
(1, 'Draft', 1, b'1'),
(2, 'Active', 2, b'1'),
(3, 'Paused', 3, b'1'),
(4, 'Complete', 4, b'1');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
