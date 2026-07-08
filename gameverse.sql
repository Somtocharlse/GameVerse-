-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 08, 2026 at 02:48 AM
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
-- Database: `gameverse`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `quantity` int(11) DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 5.0,
  `description` text DEFAULT NULL,
  `badge` varchar(50) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `games`
--

INSERT INTO `games` (`id`, `title`, `image`, `category`, `price`, `rating`, `description`, `badge`, `featured`, `created_at`) VALUES
(1, 'Grand Theft Auto V', 'gtav.jpg', 'Action', 29.99, 5.0, 'The legendary open-world crime adventure.', 'Top Seller', 1, '2026-07-06 20:28:44'),
(2, 'EA Sports FC 26', 'fifa26.jpg', 'Sports', 59.99, 4.8, 'The newest football simulation game.', 'New', 1, '2026-07-06 20:28:44'),
(3, 'PUBG', 'pubg.jpg', 'Battle Royale', 0.00, 4.7, 'Survive and become the last player standing.', 'Free', 1, '2026-07-06 20:28:44'),
(4, 'eFootball 2026', 'efootball2026.jpg', 'Sports', 0.00, 4.8, 'Experience realistic next-generation football.', 'Popular', 1, '2026-07-06 20:28:44'),
(5, 'Free Fire', 'freefire.jpg', 'Battle Royale', 0.00, 4.5, 'Fast-paced survival shooter.', 'Hot', 0, '2026-07-06 20:28:44'),
(6, 'Mortal Kombat 1', 'mortalkombat1.jpg', 'Fighting', 49.99, 4.9, 'Legendary fighting game with brutal combat.', 'New', 1, '2026-07-06 20:28:44'),
(7, 'Spider-Man 2', 'spiderman2.jpg', 'Adventure', 69.99, 5.0, 'Swing through New York and fight crime.', 'Exclusive', 1, '2026-07-06 20:28:44'),
(8, 'WWE 2K25', 'wwe2k25.jpg', 'Sports', 59.99, 4.7, 'Professional wrestling simulation.', 'Trending', 0, '2026-07-06 20:28:44'),
(9, 'Forza Horizon 5', 'forza5.jpg', 'Racing', 39.99, 4.9, 'Open-world racing adventure.', 'Top Rated', 1, '2026-07-06 20:28:44'),
(10, 'Red Dead Redemption 2', 'rdr2.jpg', 'Adventure', 39.99, 5.0, 'Epic western action adventure.', 'Classic', 1, '2026-07-06 20:28:44'),
(11, 'Cyberpunk 2077', 'cyberpunk2077.jpg', 'RPG', 49.99, 4.8, 'Explore the futuristic Night City.', 'Updated', 1, '2026-07-06 20:28:44'),
(12, 'Elden Ring', 'eldenring.jpg', 'RPG', 59.99, 5.0, 'A challenging fantasy RPG adventure.', 'Award Winner', 1, '2026-07-06 20:28:44'),
(13, 'Assassin\'s Creed Shadows', 'assassinscreed.jpg', 'Action', 69.99, 4.9, 'Become the ultimate assassin in feudal Japan.', 'Coming Soon', 1, '2026-07-06 20:28:44'),
(14, 'Call of Duty', 'callofduty.jpg', 'Shooter', 69.99, 4.7, 'Fast-paced military shooter.', 'Multiplayer', 1, '2026-07-06 20:28:44'),
(15, 'Minecraft', 'minecraft.jpg', 'Sandbox', 29.99, 5.0, 'Build anything you can imagine.', 'Best Seller', 1, '2026-07-06 20:28:44'),
(16, 'Fortnite', 'fortnite.jpg', 'Battle Royale', 0.00, 4.8, 'Battle Royale with building mechanics.', 'Free', 1, '2026-07-06 20:28:44'),
(17, 'Valorant', 'valorant.jpg', 'FPS', 0.00, 4.8, 'Competitive tactical shooter.', 'Competitive', 1, '2026-07-06 20:28:44'),
(18, 'Resident Evil 4', 're4.jpg', 'Horror', 39.99, 4.9, 'Classic survival horror masterpiece.', 'Horror', 1, '2026-07-06 20:28:44'),
(19, 'Black Myth: Wukong', 'blackmyth.jpg', 'Action RPG', 59.99, 5.0, 'Action RPG inspired by Journey to the West.', 'New', 1, '2026-07-06 20:28:44'),
(20, 'Ghost of Tsushima', 'ghost.jpg', 'Adventure', 49.99, 5.0, 'Become the Ghost and defend Tsushima Island.', 'Editor\'s Choice', 1, '2026-07-06 20:28:44');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `review` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT 'user.jpg',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password`, `profile_image`, `created_at`) VALUES
(1, '', 'peter', 'peter@gmail.com', '$2y$10$/7ydAJEe0fwH15RGWIjXRu6B.M27LqP8gdRrAzmah5c3SM6EoORGG', 'user.jpg', '2026-07-07 16:27:19');

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `game_id` (`game_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
