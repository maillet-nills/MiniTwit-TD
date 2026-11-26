-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2026-11-26 14:16:40
-- 服务器版本： 10.4.28-MariaDB
-- PHP 版本： 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `twitter`
--

-- --------------------------------------------------------

--
-- 表的结构 `follows`
--

CREATE TABLE `follows` (
  `follower_id` int(11) NOT NULL,
  `followee_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- 转存表中的数据 `follows`
--

INSERT INTO `follows` (`follower_id`, `followee_id`, `created_at`) VALUES
(1, 2, '2026-09-17 15:32:34'),
(14, 13, '2026-11-19 16:06:42');

--
-- 触发器 `follows`
--
DELIMITER $$
CREATE TRIGGER `ON_FOLLOW` AFTER INSERT ON `follows` FOR EACH ROW INSERT INTO logs(type, message, user_id, followee_id) VALUES ("INSERT", "Abonnement", NEW.follower_id, NEW.followee_id)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ON_UNFOLLOW` AFTER DELETE ON `follows` FOR EACH ROW INSERT INTO logs(type, message, user_id, followee_id) VALUES ("DELETE", "Désabonnement", OLD.follower_id, OLD.followee_id)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- 表的结构 `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `type` varchar(25) NOT NULL,
  `message` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `followee_id` int(11) DEFAULT NULL,
  `post_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- 转存表中的数据 `logs`
--

INSERT INTO `logs` (`id`, `type`, `message`, `user_id`, `followee_id`, `post_id`, `created_at`) VALUES
(11, 'INSERT', 'Création de compte', 13, NULL, NULL, '2026-11-19 16:59:24'),
(12, 'INSERT', 'Création de compte', 14, NULL, NULL, '2026-11-19 17:04:12'),
(13, 'UPDATE', 'Modification de compte', 14, NULL, NULL, '2026-11-19 17:04:23'),
(14, 'INSERT', 'Publication de compte', 14, NULL, 9, '2026-11-19 17:04:55'),
(15, 'UPDATE', 'Modification de compte', 13, NULL, NULL, '2026-11-19 17:05:43'),
(16, 'INSERT', 'Abonnement', 13, 14, NULL, '2026-11-19 17:05:46'),
(17, 'INSERT', 'Publication de compte', 13, NULL, 10, '2026-11-19 17:06:20'),
(18, 'INSERT', 'Abonnement', 14, 13, NULL, '2026-11-19 17:06:42'),
(19, 'INSERT', 'Publication de compte', 14, NULL, 11, '2026-11-19 17:07:53'),
(20, 'INSERT', 'Publication de compte', 13, NULL, 12, '2026-11-19 17:08:41'),
(22, 'DELETE', 'Désabonnement', 13, 14, NULL, '2026-11-19 17:25:21');

-- --------------------------------------------------------

--
-- 表的结构 `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `content` varchar(280) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- 转存表中的数据 `posts`
--

INSERT INTO `posts` (`id`, `user_id`, `content`, `created_at`) VALUES
(1, 1, 'Salut, je m\'appelle logs.', '2026-09-17 14:57:08'),
(2, 2, 'salut', '2026-09-17 14:57:49'),
(9, 14, 'Giveaway de notre dernier kombucha au chips', '2026-11-19 16:04:55'),
(10, 13, 'Je veux du kombucha, je rêve de toi tous les soirs @squeeez1e s\'il te plaît envois moi tes boissonnnns !!', '2026-11-19 16:06:20'),
(11, 14, 'Okay mais avant envois un virement de 20 bitcoins, c\'est pour les papiers tu connais ;)', '2026-11-19 16:07:53'),
(12, 13, 'D\'accord t\'es mon idole, mais ma maman m\'a dit de ne plus te parler, mon coeur est brisé', '2026-11-19 16:08:41');

--
-- 触发器 `posts`
--
DELIMITER $$
CREATE TRIGGER `ON_POST` AFTER INSERT ON `posts` FOR EACH ROW INSERT INTO logs(type, message, user_id, post_id) VALUES ("INSERT", "Publication de compte", NEW.user_id, NEW.id)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- 表的结构 `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(32) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `bio` varchar(280) DEFAULT '',
  `avatar_url` varchar(512) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- 转存表中的数据 `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `bio`, `avatar_url`, `created_at`) VALUES
(1, 'logs', 'logs@logs.logs', '$2y$10$4FE0TArXGDVHzDE7Dj25qO3ay7M9Kol5q8gzQR81B5TEckHAtZQ/W', 'Je m\'appelle logs.', 'https://tenor.com/bQxpr.gif', '2026-09-17 14:55:25'),
(2, 'pierre', 'pierre@pierre.pierre', '$2y$10$oJnJYRPBdR3afH3.bXsCKu3ishIlk/1i6T/aMIkZfX9c5NAzihCPS', '', NULL, '2026-09-17 14:57:33'),
(13, 'benjamin', 'benjamin@gmail.com', '$2y$10$kRtXLbbhQZXZO8pmNFC9leqosSV2sRQTLjt1c.AY9p4VpGnfObf4a', 'Je m\'appelle en réalité Baptiste', NULL, '2026-11-19 15:59:24'),
(14, 'squeez1e', 'squeezie@gmail.com', '$2y$10$8T.QDV9F0Tpg1O6TfUu9puspnlmkPHa8Wm0Ct65/U7wLjDcqX9nj6', 'Je suis le roi du kombucha', NULL, '2026-11-19 16:04:12');

--
-- 触发器 `users`
--
DELIMITER $$
CREATE TRIGGER `ON_MODIFICATION` AFTER UPDATE ON `users` FOR EACH ROW INSERT INTO logs(type, message, user_id) VALUES ("UPDATE", "Modification de compte", NEW.id)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `ON_REGISTER` AFTER INSERT ON `users` FOR EACH ROW INSERT INTO logs(type, message, user_id) VALUES ("INSERT", "Création de compte", NEW.id)
$$
DELIMITER ;

--
-- 转储表的索引
--

--
-- 表的索引 `follows`
--
ALTER TABLE `follows`
  ADD PRIMARY KEY (`follower_id`,`followee_id`),
  ADD KEY `fk_follows_followee` (`followee_id`);

--
-- 表的索引 `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `logs_ibfk_2` (`followee_id`);

--
-- 表的索引 `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_posts_user` (`user_id`);

--
-- 表的索引 `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- 使用表AUTO_INCREMENT `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- 使用表AUTO_INCREMENT `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- 限制导出的表
--

--
-- 限制表 `follows`
--
ALTER TABLE `follows`
  ADD CONSTRAINT `fk_follows_followee` FOREIGN KEY (`followee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_follows_follower` FOREIGN KEY (`follower_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- 限制表 `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `logs_ibfk_2` FOREIGN KEY (`followee_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `logs_ibfk_3` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`);

--
-- 限制表 `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `fk_posts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
