/*
SQLyog Community v8.71 
MySQL - 5.5.30 : Database - mjwb04
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`mjwb04` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `mjwb04`;

/*Table structure for table `bookings` */

DROP TABLE IF EXISTS `bookings`;

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL AUTO_INCREMENT,
  `flight_id` int(11) DEFAULT NULL,
  `flight_name` varchar(255) DEFAULT NULL,
  `source` varchar(255) DEFAULT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `departure` varchar(255) DEFAULT NULL,
  `arrival` varchar(255) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `departure_date` date DEFAULT NULL,
  `passenger_id` varchar(255) DEFAULT NULL,
  `tickets` int(11) DEFAULT NULL,
  `Status` varchar(255) DEFAULT NULL,
  `seats` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

/*Data for the table `bookings` */

insert  into `bookings`(`booking_id`,`flight_id`,`flight_name`,`source`,`destination`,`departure`,`arrival`,`cost`,`departure_date`,`passenger_id`,`tickets`,`Status`,`seats`) values (1,51168,'Test Airline','Hyderabad','NewDelhi','16:45:00','18:30:00','1200.00','2026-04-30','venu@example.com',1,'Confirmed','C2'),(2,2769,'Indigo','Hyderabad','Delhi','16:55:00','19:00:00','2000.00','2026-04-30','venu@example.com',1,'Confirmed','D3'),(3,2769,'Indigo','Hyderabad','Delhi','16:55:00','19:00:00','2000.00','2026-04-30','venu@example.com',1,'Confirmed','H2'),(4,73545,'Test Airline','Hyderabad','Guntur','17:55:00','19:53:00','25000.00','2026-04-30','venu@example.com',1,'Confirmed','D2'),(5,96595,'Demo Air','Chennai','Coimbatore','16:15:00','17:30:00','5000.00','2026-05-01','tester@example.com',2,'Cancelled','C2,B2'),(6,96595,'Demo Air','Chennai','Coimbatore','16:15:00','17:30:00','7500.00','2026-05-01','tester@example.com',3,'Confirmed','C3,C2,C1'),(7,4235,'Demo Air','Chennai','Coimbatore','13:39:00','16:40:00','7600.00','2026-05-02','tester@example.com',2,'Confirmed','D2,D3');

/*Table structure for table `flights` */

DROP TABLE IF EXISTS `flights`;

CREATE TABLE `flights` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `flightId` int(100) DEFAULT NULL,
  `flight_name` varchar(100) DEFAULT NULL,
  `source` varchar(100) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `departure` time DEFAULT NULL,
  `arrival` time DEFAULT NULL,
  `flight_date` date DEFAULT NULL,
  `SeatsCapacity` int(255) DEFAULT NULL,
  `Seat_cost` int(100) DEFAULT NULL,
  `Available_seats` int(255) DEFAULT NULL,
  `locked_seats` int(11) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `flights` */

insert  into `flights`(`id`,`flightId`,`flight_name`,`source`,`destination`,`departure`,`arrival`,`flight_date`,`SeatsCapacity`,`Seat_cost`,`Available_seats`,`locked_seats`) values (3,21487,'Indigo','Hyderabad','Delhi','15:00:00','19:30:00','2026-05-02',12,3300,12,0);
-- Feel free to add more sample flights here for local testing.

/*Table structure for table `passenger` */

DROP TABLE IF EXISTS `passenger`;

CREATE TABLE `passenger` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fullname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `passport` varchar(20) DEFAULT NULL,
  `creditcard` varchar(20) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `passenger` */

insert  into `passenger`(`id`,`fullname`,`email`,`phone`,`gender`,`passport`,`creditcard`,`password`) values (1,'Venu','venu@example.com','9999999999','Male','TESTPASSPORT01','0000000000000000','test1234'),(2,'Test User','tester@example.com','8888888888','Male','TESTPASSPORT02','1111111111111111','test1234');

/*Table structure for table `seat_booking` */

DROP TABLE IF EXISTS `seat_booking`;

CREATE TABLE `seat_booking` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `flight_id` int(11) DEFAULT NULL,
  `seat_no` varchar(10) DEFAULT NULL,
  `passenger_id` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `seat_booking` */

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
