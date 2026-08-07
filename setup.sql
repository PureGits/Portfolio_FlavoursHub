-- MASTER Database Setup Script for Flavour's Hub - Gamification 3.0
-- Reworked for ease of use: Passwords are now stored in PLAIN TEXT for easy reference.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;
START TRANSACTION;
SET time_zone = "+00:00";

-- 1. Database Creation
CREATE DATABASE IF NOT EXISTS `flavourshubdb`;
USE `flavourshubdb`;

-- --------------------------------------------------------

-- 2. Create Users Table
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `points` int(11) DEFAULT 0,
  `badge` varchar(50) DEFAULT 'Newbie',
  `avatar_url` varchar(255) DEFAULT NULL,
  `role` enum('customer', 'admin') DEFAULT 'customer',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 3. Create Reward Items Table
DROP TABLE IF EXISTS `reward_items`;
CREATE TABLE `reward_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `points_cost` int(11) NOT NULL,
  `image_url` varchar(255),
  `category` varchar(50) DEFAULT 'general',
  `stock` int(11) DEFAULT 100,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 4. Create Redemptions Table
DROP TABLE IF EXISTS `redemptions`;
CREATE TABLE `redemptions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `reward_item_id` int(11) NOT NULL,
  `points_spent` int(11) NOT NULL,
  `voucher_code` varchar(50) DEFAULT NULL,
  `status` enum('pending','completed','cancelled','used') DEFAULT 'pending',
  `redeemed_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE,
  FOREIGN KEY (`reward_item_id`) REFERENCES `reward_items`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 5. Create Cart Orders Table
DROP TABLE IF EXISTS `cart_orders`;
CREATE TABLE `cart_orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `food_name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `status` enum('pending','confirmed','cancelled','completed') NOT NULL DEFAULT 'pending',
  `img` varchar(255) DEFAULT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 5b. Create Menu Items Table
DROP TABLE IF EXISTS `menu_items`;
CREATE TABLE `menu_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `points` int(11) DEFAULT 0,
  `img` varchar(255),
  `available` tinyint(1) DEFAULT 1,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 5c. Create Settings Table
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `key_name` varchar(50) PRIMARY KEY,
  `val` varchar(255),
  `updated_at` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `settings` (`key_name`, `val`) VALUES ('maintenance_mode', '0');

-- --------------------------------------------------------

-- 6. Create Contacts/Feedback Table
DROP TABLE IF EXISTS `contacts`;
CREATE TABLE `contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `rating` int(11) DEFAULT 0,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

-- 7. Seed Data (PLAINTEXT PASSWORDS)

-- Admin Account
INSERT INTO `users` (`username`, `email`, `password`, `role`, `badge`, `points`) VALUES 
('The Architect', 'admin@flavour.com', 'admin123', 'admin', 'Food God', 1000);

-- Initial Reward Items
INSERT INTO `reward_items` (`name`, `description`, `points_cost`, `image_url`, `category`) VALUES 
('Bear Plushie', 'A cute fluffy bear plushie limited edition.', 25, 'assets/img/rewards/plushie1.png', 'plushie'),
('RM10 Digital Voucher', 'Instant RM10 discount on your next order.', 50, 'assets/img/rewards/voucher10.jpg', 'voucher'),
('Flavour Tumblr', 'Insulated premium heat-branded tumblr.', 60, 'assets/img/rewards/tumblr1.png', 'merch'),
('Enamel Pin', 'Legendary Flame icon metal pin.', 10, 'assets/img/rewards/pin1.png', 'accessory'),
('VIP Badge Sticker', 'Physical holographic sticker of your current rank.', 15, 'assets/img/rewards/sticker1.png', 'merch'),
('RM5 First Timer', 'Special discount for newcomers.', 20, 'assets/img/rewards/voucher5.png', 'voucher');

-- Initial Menu Items (Full Restore)
INSERT INTO `menu_items` (`name`, `category`, `price`, `points`, `img`) VALUES 
('El Classico', 'burgers', 12.50, 10, 'assets/img/bimg1.png'),
('Cheezzy', 'burgers', 14.00, 12, 'assets/img/bimg2.png'),
('Double D', 'burgers', 18.50, 15, 'assets/img/bimg3.png'),
('Veggie Karen', 'burgers', 11.00, 8, 'assets/img/bimg4.png'), dds55q
('Spicy Acy', 'burgers', 13.50, 11, 'assets/img/bimg5.png'),
('El Classico', 'pizzas', 15.00, 10, 'assets/img/pimg1.png'),
('Suppepperoni', 'pizzas', 17.50, 14, 'assets/img/pimg2.png'),
('ChisiCheezy', 'pizzas', 16.00, 15, 'assets/img/pimg3.png'),
('Flaming Pitzas', 'pizzas', 19.50, 16, 'assets/img/pimg4.png'),
('Supra Cheesy', 'pizzas', 16.50, 12, 'assets/img/pimg5.png'),
('El Carbonara', 'pastas', 16.00, 12, 'assets/img/paimg3.png'),
('El Spicy', 'pastas', 15.50, 14, 'assets/img/paimg2.png'),
('El Bakso', 'pastas', 14.50, 11, 'assets/img/paimg1.png'),
('Elio Olio', 'pastas', 13.00, 10, 'assets/img/paimg4.png'),
('El Tom n Yam', 'pastas', 18.00, 13, 'assets/img/paimg5.png'),
('Espresso', 'coffee', 6.00, 5, 'assets/img/coffe1.png'),
('Latte', 'coffee', 10.50, 7, 'assets/img/coffe2.png'),
('Cappuccino', 'coffee', 10.50, 7, 'assets/img/coffe3.png'),
('Mocha', 'coffee', 11.00, 8, 'assets/img/coffe4.png'),
('Americano', 'coffee', 8.00, 6, 'assets/img/coffe5.png'),
('Caramel Frappe', 'frappe', 13.50, 9, 'assets/img/frappe1.png'),
('Mocha Frappe', 'frappe', 13.50, 9, 'assets/img/frappe2.png'),
('Vanilla Frappe', 'frappe', 12.50, 9, 'assets/img/frappe3.png'),
('Choco Chip', 'frappe', 14.00, 10, 'assets/img/frappe4.png'),
('Strawberry', 'frappe', 13.00, 9, 'assets/img/frappe5.png'),
('Mango Smoothie', 'fruity', 11.50, 8, 'assets/img/fruity1.png'),
('Berry Blast', 'fruity', 12.00, 8, 'assets/img/fruity2.png'),
('Citrus Splash', 'fruity', 10.00, 7, 'assets/img/fruity3.png'),
('Kiwi Kick', 'fruity', 11.50, 8, 'assets/img/fruity4.png'),
('Peach Perfect', 'fruity', 11.00, 7, 'assets/img/fruity5.png'),
('Vanilla Scoop', 'ice_cream', 5.00, 5, 'assets/img/ice1.png'),
('Chocolate Fudge', 'ice_cream', 6.50, 6, 'assets/img/ice2.png'),
('Strawberry Sundae', 'ice_cream', 8.00, 7, 'assets/img/ice3.png'),
('Mint Choco', 'ice_cream', 6.50, 6, 'assets/img/ice4.png'),
('Cookie Dough', 'ice_cream', 7.50, 7, 'assets/img/ice5.png'),
('Cheese Cake', 'cakes', 12.00, 10, 'assets/img/cake1.png'),
('Choco Lava', 'cakes', 14.50, 12, 'assets/img/cake2.png'),
('Red Velvet', 'cakes', 13.00, 11, 'assets/img/cake3.png'),
('Tiramisu', 'cakes', 14.00, 12, 'assets/img/cake4.png'),
('Matcha Slice', 'cakes', 13.50, 11, 'assets/img/cake5.png'),
('Mango Bingsu', 'bingsu', 18.00, 15, 'assets/img/bing1.png'),
('Choco Bingsu', 'bingsu', 18.50, 15, 'assets/img/bing2.png'),
('Berry Bingsu', 'bingsu', 17.00, 14, 'assets/img/bing3.png'),
('Matcha Bingsu', 'bingsu', 17.50, 14, 'assets/img/bing4.png'),
('Caramel Bingsu', 'bingsu', 18.00, 15, 'assets/img/bing5.png'),
('Croissant', 'pastries', 7.00, 6, 'assets/img/pas1.png'),
('Danish', 'pastries', 8.50, 7, 'assets/img/pas2.png'),
('Muffin', 'pastries', 6.00, 5, 'assets/img/pas3.png'),
('Donut', 'pastries', 5.00, 4, 'assets/img/pas4.png'),
('Eclair', 'pastries', 8.00, 7, 'assets/img/pas5.png');

-- Dummy Users for Leaderboard
INSERT INTO `users` (`username`, `email`, `password`, `role`, `badge`, `points`) VALUES 
('GordonRamsay_v2', 'gordon@chef.com', 'user123', 'customer', 'Connoisseur', 850),
('BurgerKingpin', 'king@burger.com', 'user123', 'customer', 'Flavor Explorer', 420),
('PizzaPaladin', 'paladin@pizza.com', 'user123', 'customer', 'Meal Enthusiast', 215);

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
