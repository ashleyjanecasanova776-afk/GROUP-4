-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql100.infinityfree.com
-- Generation Time: Apr 27, 2026 at 11:47 PM
-- Server version: 11.4.10-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;



CREATE TABLE `categories` (
  `cat_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `type` enum('Income','Expense') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `categories` (`cat_id`, `category_name`, `type`) VALUES
(1, 'Salary Payment', 'Income'),
(2, 'Office Supplies', 'Expense'),
(3, 'Travel/Transpo', 'Expense'),
(4, 'Bonus', 'Income'),
(5, 'Cash Advance', 'Expense'),
(6, 'Late/Tardiness Penalty', 'Expense'),
(7, 'Uniform Deduction', 'Expense'),
(8, 'Equipment Damage', 'Expense'),
(9, 'SSS Contribution', 'Expense'),
(10, 'PhilHealth Contribution', 'Expense'),
(11, 'Pag-IBIG Contribution', 'Expense'),
(12, 'Meal Deduction', 'Expense'),
(13, 'Tools & Supplies', 'Expense'),
(14, 'Office Reimbursement', 'Expense');



CREATE TABLE `transactions` (
  `trans_id` int(11) NOT NULL,
  `cat_id` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `employee_name` varchar(100) NOT NULL,
  `date_recorded` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


INSERT INTO `transactions` (`trans_id`, `cat_id`, `amount`, `employee_name`, `date_recorded`) VALUES
(43, 4, '100000000.00', 'ADMIN', '2026-04-23 07:00:00'),
(44, 1, '123.00', 'Ashley Jane Casanova', '2026-04-26 07:00:00');



CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'employee'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



INSERT INTO `users` (`user_id`, `fullname`, `username`, `password`, `role`) VALUES
(1, 'ADMIN', 'admin', 'admin123', 'admin'),
(3, 'CHRISTIAN JOSHUA VILLAMOR', 'CHRISTIAN VILLAMOR', '111111', 'employee'),
(12, 'Jhunrose', 'jhunrosemlumbo@gmail.com', 'Jrose123.', 'employee'),
(14, 'Ashley Jane Casanova', 'ashleyjanecasanova776@gmail.com', 'ash1234', 'employee'),
(15, 'Qwertyuiop', 'qwertyuiop@gmail.com', '12345', 'employee'),
(16, 'Jrose', 'jroseplaying288@gmail.com', 'Jrose288', 'employee'),
(17, 'ash', 'ashleyjanecasanova217@gmail.com', 'asli1234', 'employee'),
(18, 'john lester', 'onelester@gmail.com', '123456', 'employee'),
(19, 'BABYLYN LOMIBAO', 'fabiababylyn@gmail.com', 'BABY123', 'employee'),
(20, 'HARDEY ESPIRITU', 'hardeyespiritu16@gmail.com', 'POGIDAW', 'employee'),
(22, 'GELWIN SOBERANO', 'GELWINSOBERANO@gmail.com', 'GA123', 'employee'),
(23, 'Denmark Oliva', 'denmarkoliva5@gmail.com', '123456', 'employee');


ALTER TABLE `categories`
  ADD PRIMARY KEY (`cat_id`);

ALTER TABLE `transactions`
  ADD PRIMARY KEY (`trans_id`),
  ADD KEY `cat_id` (`cat_id`);


ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

ALTER TABLE `categories`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;


ALTER TABLE `transactions`
  MODIFY `trans_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;


ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`cat_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
