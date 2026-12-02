-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 02:01 PM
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
-- Database: `finalcoursework`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `avatar_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `email`, `password`, `created_at`, `avatar_path`) VALUES
(1, 'Victor', 'victor@review.local', '$2y$10$JTSZBeX4IXwdeU3k0yVcLubxIcMJaCrOWg/Y6sI4ZHmzj/T5H2nrG', '2026-10-21 03:41:29', 'images/avatars/cfd42690800f127e3e20343f1a770e3c.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conversations`
--

INSERT INTO `conversations` (`id`, `subject`, `created_at`) VALUES
(13, 'Make an Account', '2026-04-08 18:13:16'),
(19, 'Make an Account', '2026-04-08 18:52:32'),
(21, 'Make an Account', '2026-04-12 14:05:49'),
(26, 'Add Film', '2026-04-14 07:28:48'),
(27, 'NEW MOVIE 🐦‍🔥🐦‍🔥', '2026-04-14 10:05:00'),
(28, 'Add Film', '2026-04-14 18:55:20'),
(29, 'A Request for a Movie', '2026-04-15 19:39:22'),
(30, 'NEW MOVIE 🐦‍🔥🐦‍🔥', '2026-04-15 19:54:41'),
(31, 'A Request for a Movie', '2026-04-24 03:48:03'),
(32, 'NEW MOVIE 🐦‍🔥🐦‍🔥', '2026-04-24 03:51:09'),
(33, 'NEW MOPVIE', '2026-05-15 06:26:06'),
(34, 'Add new film', '2026-11-02 15:48:26'),
(40, 'Renew', '2026-11-12 10:13:40'),
(41, 'I need you ', '2026-11-28 19:33:11'),
(42, 'Good for you', '2026-11-28 19:34:00'),
(44, 'Add new film', '2026-12-02 02:41:32'),
(45, 'Add new film', '2026-12-02 12:26:53');

-- --------------------------------------------------------

--
-- Table structure for table `directors`
--

CREATE TABLE `directors` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `directors`
--

INSERT INTO `directors` (`id`, `name`) VALUES
(2, 'Anthony Russo, Joe Russo'),
(4, 'Brett Ratner'),
(3, 'Christopher Nolan'),
(12, 'David Fincher'),
(9, 'Gavin O\'Connor'),
(11, 'George Tillman Jr.'),
(1, 'James Cameron'),
(8, 'Marc Webb'),
(10, 'Martin Scorsese'),
(6, 'Peter Jackson'),
(5, 'Sylvester Stallone'),
(7, 'Todd Phillips');

-- --------------------------------------------------------

--
-- Table structure for table `film`
--

CREATE TABLE `film` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `released_year` year(4) NOT NULL DEFAULT 2012,
  `created_at` datetime DEFAULT current_timestamp(),
  `genre_id` int(11) NOT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `director_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `film`
--

INSERT INTO `film` (`id`, `title`, `released_year`, `created_at`, `genre_id`, `poster`, `description`, `director_id`) VALUES
(1, 'Inception', '2010', '2026-03-06 17:25:45', 3, 'images/Inception.jpg', 'Dom Cobb is a skilled thief and the absolute best in the dangerous art of extraction: stealing valuable secrets from deep within the subconscious during the dream state. Cobb rare ability has made him a coveted player in the treacherous world of corporate espionage, but it has also made him an international fugitive. Now offered a chance at redemption, Cobb and his team must pull off the impossible: inception. Instead of stealing an idea, they must plant one into the mind of a corporate heir, all while Cobb battles the manifestations of his own tragic past that threaten the mission.', 3),
(2, 'Interstellar', '2014', '2026-03-06 17:25:45', 3, 'images/Interstellar.jpg', 'In a future where Earth is being ravaged by blight and dust storms, humanity is on the brink of extinction. Cooper, a former NASA pilot turned farmer, is recruited for a secret mission to find a new home for the human race among the stars. Leaving behind his family, Cooper leads a team of scientists through a newly discovered wormhole near Saturn. As they explore alien worlds where time moves differently due to gravitational time dilation, Cooper must balance the weight of humanity survival against the deep longing to return to his daughter, Murph.', 3),
(3, 'The Dark Knight', '2008', '2026-03-06 17:25:45', 2, 'images/The_Dark_Knight.jpg', 'Batman raises the stakes in his war on crime in Gotham City, working alongside Lieutenant Jim Gordon and District Attorney Harvey Dent to dismantle the remaining criminal organizations. The partnership proves effective until they find themselves prey to a reign of chaos unleashed by a rising criminal mastermind known as The Joker. This theatrical villain seeks to prove that anyone can be corrupted and that order is a fragile illusion, forcing Batman to confront the thin line between heroism and vigilantism as the city descends into anarchy.', 3),
(5, 'Titanic', '1997', '2026-03-06 17:25:45', 4, 'images/Titanic.jpg', 'Rose DeWitt Bukater is a 17-year-old high-society girl who feels trapped by the stifling expectations of her class and an impending forced marriage. On the maiden voyage of the R.M.S. Titanic, she meets Jack Dawson, a free-spirited, working-class artist. Despite their drastically different backgrounds, a passionate romance blossoms between them. Their forbidden love story unfolds against the backdrop of the \"unsinkable\" ship tragic encounter with a massive iceberg, turning a journey of luxury into a desperate struggle for survival.', 1),
(6, 'Rush Hour', '1998', '2026-03-13 14:31:08', 1, 'images/Rush_Hour.jpg', 'When the daughter of a Chinese diplomat is kidnapped in Los Angeles, Hong Kong top police inspector, Lee, is sent to help the investigation. The FBI, wanting no outside interference, assigns a loud-mouthed, rebellious LAPD detective named James Carter to \"babysit\" Lee and keep him away from the case. The two couldnt be more different, but after a series of hilarious misunderstandings and high-octane action, they realize they must work together to outsmart the kidnappers and uncover a vast criminal conspiracy.', 4),
(13, 'Avengers: Endgame', '2019', '2026-04-04 20:26:09', 2, 'images/Avengers_Endgame.jpg', 'Picking up after the cataclysmic events of Avengers: Infinity War, the universe is in ruins as half of all life has been erased by the Mad Titan, Thanos. The surviving heroes remain scattered and defeated, grieving the loss of their friends and families. However, a glimmer of hope arises when Scott Lang returns from the Quantum Realm, suggesting a desperate plan to travel back through time and retrieve the Infinity Stones. The Avengers must reunite, overcome their internal conflicts, and mount one final, time-spanning heist that leads to an earth-shattering final battle to restore balance to the universe.', 2),
(14, 'Rocky IV', '1985', '2026-04-10 15:34:15', 7, 'images/Rocky_IV.jpg', 'Rocky Balboa faces a devastating personal loss when his friend Apollo Creed is killed in the ring by Ivan Drago, a cold and powerhouse boxer from the Soviet Union. Driven by grief and patriotism, Rocky agrees to a non-sanctioned fight against Drago on Christmas Day in Russia. While Drago trains with state-of-the-art technology, Rocky retreats to the snowy Siberian wilderness to train using primitive methods. The match becomes a symbolic battle of the Cold War, testing Rocky physical limits and indomitable spirit.', 5),
(20, 'The Hobbit: The Battle of the Five Armies', '2014', '2026-04-10 15:57:51', 6, 'images/The_Hobbit.jpg', 'Having reclaimed their homeland from the Dragon Smaug, the Company of Dwarves has unwittingly unleashed a deadly force. As Smaug rains fire down upon Lake-town, Thorin Oakenshield becomes obsessed with his reclaimed treasure, sacrificing friendship and honor to hoard it. Meanwhile, the Wizard Gandalf discovers that the great enemy Sauron has sent legions of Orcs to attack the Lonely Mountain. The races of Dwarves, Elves, and Men must decide whether to unite or be destroyed in an epic battle for the fate of Middle-earth.', 6),
(25, 'The Joker', '2019', '2026-04-11 19:04:23', 5, 'images/Joker.jpg', 'Arthur Fleck, a party clown and a failed stand-up comedian, leads an impoverished life with his ailing mother. However, when society shuns him and brands him as a freak, he decides to embrace the life of chaos in Gotham City.', 7),
(26, 'The Amazing Spiderman', '2012', '2026-04-11 19:08:05', 2, 'images/The_Amazing_Spiderman.jpg', 'After Peter Parker is bitten by a genetically altered spider, he gains newfound, spider-like powers and ventures out to save the city from the machinations of a mysterious reptilian foe.', 8),
(27, 'Warrior', '2011', '2026-04-14 14:20:30', 7, 'images/Warrior.jpg', 'The youngest son of an alcoholic former boxer returns home, where he\'s trained by his father for competition in a mixed martial arts tournament - a path that puts the fighter on a collision course with his estranged, older brother.', 9),
(30, 'Big George Foreman', '2023', '2026-04-16 03:29:26', 7, 'images/Big_George_Foreman.jpg', 'Fueled by an impoverished childhood, George Foreman channeled his anger into becoming an Olympic Gold medalist and World Heavyweight Champion, followed by a near-death experience that took him from the boxing ring to the pulpit.', 11),
(34, 'Avengers: Doomsday', '2026', '2026-11-02 23:39:53', 2, 'images/Doomsday.jpg', 'Heroes from three different worlds must unite when they\'re thrust together to confront a catastrophic danger that could destroy everything they know.', 2),
(37, 'Fight Club', '1999', '2026-12-01 15:50:38', 5, 'images/posters/e8aa985329f11179114bcfc7ba82cef0.jpg', 'An insomniac office worker and a devil-may-care soap maker form an underground fight club that evolves into much more.', 12);

-- --------------------------------------------------------

--
-- Table structure for table `film_stars`
--

CREATE TABLE `film_stars` (
  `film_id` int(11) NOT NULL,
  `star_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `film_stars`
--

INSERT INTO `film_stars` (`film_id`, `star_id`) VALUES
(1, 11),
(1, 12),
(1, 13),
(1, 31),
(1, 32),
(1, 33),
(2, 14),
(2, 15),
(2, 16),
(2, 34),
(2, 35),
(3, 17),
(3, 18),
(3, 19),
(3, 36),
(3, 37),
(3, 38),
(5, 11),
(5, 20),
(5, 21),
(5, 39),
(5, 40),
(6, 1),
(6, 2),
(6, 3),
(6, 4),
(13, 8),
(13, 9),
(13, 10),
(13, 28),
(13, 29),
(13, 30),
(14, 22),
(14, 23),
(14, 41),
(14, 42),
(14, 43),
(20, 24),
(20, 25),
(20, 44),
(20, 45),
(20, 46),
(20, 48),
(20, 50),
(25, 53),
(25, 54),
(25, 55),
(25, 56),
(25, 57),
(25, 58),
(26, 59),
(26, 60),
(27, 31),
(27, 61),
(27, 62),
(30, 67),
(30, 68),
(30, 69),
(30, 70),
(30, 71),
(34, 8),
(34, 10),
(34, 28),
(34, 75),
(37, 72),
(37, 73),
(37, 74);

-- --------------------------------------------------------

--
-- Table structure for table `genre`
--

CREATE TABLE `genre` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genre`
--

INSERT INTO `genre` (`id`, `name`) VALUES
(1, 'Comedy'),
(2, 'Action'),
(3, 'Science Fiction'),
(4, 'Romance'),
(5, 'Crime'),
(6, 'Fantasy'),
(7, 'Sport'),
(8, 'Drama');

-- --------------------------------------------------------

--
-- Table structure for table `mails_box`
--

CREATE TABLE `mails_box` (
  `id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender` enum('reviewer','admin') NOT NULL,
  `reviewers_id` int(11) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mails_box`
--

INSERT INTO `mails_box` (`id`, `conversation_id`, `sender`, `reviewers_id`, `admin_id`, `subject`, `body`, `created_at`, `is_read`) VALUES
(32, 21, 'reviewer', 27, NULL, 'Make an Account', 'Can you help my friend make an account for him, please?', '2026-04-12 14:05:49', 1),
(33, 21, 'admin', 27, 1, 'Re: Make an Account', 'Sure', '2026-04-12 14:06:07', 1),
(35, 21, 'reviewer', 27, NULL, 'Re: Make an Account', 'Thks', '2026-04-12 14:14:44', 1),
(37, 21, 'admin', 27, 1, 'Re: Make an Account', 'You got it dude', '2026-04-12 14:21:14', 1),
(38, 21, 'admin', 27, 1, 'Re: Make an Account', 'Have a nice day!!', '2026-04-12 14:21:30', 1),
(41, 26, 'reviewer', 27, NULL, 'Add Film', 'Add Warrior', '2026-04-14 07:28:48', 1),
(42, 26, 'admin', 27, 1, 'Re: Add Film', 'Oke', '2026-04-14 07:29:13', 1),
(43, 27, 'admin', 27, 1, 'NEW MOVIE 🐦‍🔥🐦‍🔥', 'Warrior has been updated to the movie list. Make youself at home and enjoy it!!', '2026-04-14 10:05:00', 1),
(44, 28, 'reviewer', 27, NULL, 'Add Film', 'I want to see a film called Thor: Ragnarok', '2026-04-14 18:55:20', 1),
(45, 29, 'reviewer', 27, NULL, 'A Request for a Movie', 'I would love to see a new movie about passion and love', '2026-04-15 19:39:22', 1),
(46, 29, 'admin', 27, 1, 'Re: A Request for a Movie', 'Sure', '2026-04-15 19:46:55', 1),
(47, 30, 'admin', 27, 1, 'NEW MOVIE 🐦‍🔥🐦‍🔥', 'Big George Foreman is on the way! Hope you enjoy it', '2026-04-15 19:54:41', 1),
(48, 31, 'reviewer', 27, NULL, 'A Request for a Movie', 'Add Hulk', '2026-04-24 03:48:03', 1),
(49, 31, 'admin', 27, 1, 'Re: A Request for a Movie', 'Ok', '2026-04-24 03:48:41', 1),
(50, 32, 'admin', 38, 1, 'NEW MOVIE 🐦‍🔥🐦‍🔥', 'hulk is coming', '2026-04-24 03:51:09', 0),
(51, 33, 'admin', 27, 1, 'NEW MOPVIE', 'CHANI WOOJI ra phim', '2026-05-15 06:26:06', 1),
(52, 34, 'reviewer', 27, NULL, 'Add new film', 'add a new film in 2026, pls!', '2026-11-02 15:48:26', 1),
(53, 34, 'admin', 27, 1, 'Re: Add new film', 'sure', '2026-11-02 15:48:47', 1),
(60, 40, 'reviewer', 63, NULL, 'Renew', 'Add new films', '2026-11-12 10:13:40', 1),
(61, 40, 'admin', 63, 1, 'Re: Renew', 'Aight, bet', '2026-11-12 10:14:09', 1),
(62, 41, 'reviewer', 27, NULL, 'I need you ', 'Add RUsso in doomdays', '2026-11-28 19:33:11', 1),
(63, 41, 'admin', 27, 1, 'Re: I need you ', 'aigt', '2026-11-28 19:33:37', 1),
(64, 42, 'admin', 63, 1, 'Good for you', 'Marriage', '2026-11-28 19:34:00', 1),
(65, 41, 'admin', 27, 1, 'Re: I need you ', 'ok', '2026-11-28 19:39:23', 1),
(66, 41, 'admin', 27, 1, 'Re: I need you ', 'okokoko', '2026-11-28 19:39:27', 1),
(67, 41, 'reviewer', 27, NULL, 'Re: I need you ', 'ok', '2026-11-28 19:39:44', 0),
(73, 44, 'reviewer', 63, NULL, 'Add new film', 'can you add Barbie?', '2026-12-02 02:41:32', 1),
(74, 44, 'admin', 63, 1, 'Re: Add new film', 'Sure', '2026-12-02 02:41:57', 1),
(75, 45, 'reviewer', 63, NULL, 'Add new film', 'Add Oddyseus\r\n', '2026-12-02 12:26:53', 1),
(76, 45, 'admin', 63, NULL, 'Re: Add new film', 'Oke', '2026-12-02 12:30:11', 0);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset`
--

CREATE TABLE `password_reset` (
  `id` int(11) NOT NULL,
  `reviewer_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `id` int(11) NOT NULL,
  `review_text` text NOT NULL,
  `rating` int(11) NOT NULL CHECK (`rating` between 1 and 10),
  `review_date` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `reviewers_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`id`, `review_text`, `rating`, `review_date`, `reviewers_id`, `film_id`, `image_path`) VALUES
(1, 'The infinity time in space gave me the feeling i\'d never have before', 5, '2026-03-27 17:06:42', 2, 2, NULL),
(2, 'This Action Movie is one of the best DC movie ever!🔥', 5, '2026-03-27 17:06:42', 3, 3, NULL),
(4, 'What an amazing movie', 4, '2026-04-12 00:48:26', 5, 20, NULL),
(5, 'This movie had brought me to the mysterious feeling and I\'d never experienced before', 5, '2026-03-27 17:06:42', 6, 1, NULL),
(6, 'I am Batmannnn!!!', 5, '2026-03-27 17:06:42', 2, 3, NULL),
(7, 'hahaha this movie has made my day!! 🤣🤣', 5, '2026-03-27 17:06:42', 6, 6, NULL),
(14, 'Amazing choreography ', 5, '2026-04-11 14:25:02', 5, 2, NULL),
(16, 'I am a Marvel Fan, and this movie has me emotionally in tears of joy', 5, '2026-04-05 01:00:58', 4, 13, NULL),
(17, 'Boring', 1, '2026-04-05 01:54:26', 14, 1, NULL),
(22, 'As a fan of Spiderman and Andrew, he must have a trilogy for himself. This movie was too good to be abandoned 😖😖', 5, '2026-04-12 20:16:37', 21, 26, NULL),
(26, 'Crime Syndicate 🫆', 3, '2026-04-12 17:06:42', 21, 25, NULL),
(28, 'great character as a great actor like Christian Bale ', 5, '2026-04-12 20:18:01', 27, 3, NULL),
(29, 'Poor Rose 😖😖', 5, '2026-04-12 20:20:37', 3, 5, NULL),
(30, 'After this, I\'d might be crazy like him 🃏🤡🤡', 4, '2026-04-12 21:54:38', 27, 25, NULL),
(31, 'This movie has always been on my movie night, go go Rocky🥊🥊🍿🍿', 5, '2026-04-12 22:06:26', 27, 14, NULL),
(33, 'No Tony 🥹🥹', 5, '2026-04-13 22:22:31', 2, 13, NULL),
(34, 'What a great movie for a stress relief', 4, '2026-04-13 22:24:29', 6, 6, NULL),
(40, 'amazing', 4, '2026-04-24 10:50:29', 2, 30, NULL),
(41, 'Bad', 1, '2026-10-28 11:00:39', 39, 27, NULL),
(42, 'Amazing', 5, '2026-11-10 14:29:03', 27, 26, NULL),
(46, 'All Kneel to DOOOMMMM!!!', 5, '2026-11-05 01:23:07', 27, 34, NULL),
(47, 'Terrified as DOOM', 5, '2026-11-16 16:13:50', 63, 34, NULL),
(49, 'great', 5, '2026-11-23 00:18:36', 27, 13, NULL),
(52, 'That\'s your joke for Jokes', 5, '2026-12-01 15:46:15', 64, 25, 'images/review-images/b14a7668f69455e0e60c1221e0e651e4.jpg'),
(53, 'That\'s horrible as hell', 3, '2026-12-01 17:33:43', 27, 25, 'images/review-images/eb14a47705b95ba24e7b53a3266d588d.jpg'),
(54, 'First Rule: Not mention about ***** ****', 5, '2026-12-01 15:52:34', 27, 37, 'images/review-images/58099b4e11a90653f38dc962215c77ce.jpg'),
(55, 'Lovely and tragedy', 5, '2026-12-01 17:20:47', 63, 5, 'images/review-images/a1a6f84749844f438b7fef9d95c4fe15.jpg'),
(56, 'Good movie', 5, '2026-12-02 19:46:30', 63, 27, 'images/review-images/31f423f060d8c3025e10aef7c9edd879.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `reviewers`
--

CREATE TABLE `reviewers` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `password_hash` varchar(255) DEFAULT NULL,
  `is_banned` tinyint(1) NOT NULL DEFAULT 0,
  `ban_message` text DEFAULT NULL,
  `banned_at` datetime DEFAULT NULL,
  `avatar_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviewers`
--

INSERT INTO `reviewers` (`id`, `username`, `phone_number`, `email`, `created_at`, `password_hash`, `is_banned`, `ban_message`, `banned_at`, `avatar_path`) VALUES
(1, 'Alice Nguyennn', '0901234567', 'alice@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(2, 'Brian Tran', '0902345678', 'brian@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(3, 'Charlie Pham', '0903456789', 'charlie@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(4, 'David Le', '0904567890', 'david@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(5, 'Emma Vu', '0905678901', 'emma@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(6, 'Frank Hoang', '0906789012', 'frank@gmail.com', '2026-03-06 17:28:51', NULL, 0, NULL, NULL, NULL),
(14, 'Victor Lam', '09659055941', 'victor123@gmail.com', '2026-04-05 01:46:05', NULL, 0, NULL, NULL, NULL),
(15, 'Jason Todd', '0834567812', 'jason@gmail.com', '2026-04-05 01:55:28', NULL, 0, NULL, NULL, NULL),
(21, 'Bao Willy', '1234567890', 'willy@gmail.com', '2026-04-07 17:28:00', NULL, 0, NULL, NULL, NULL),
(27, 'Dave Tran', '0337127828', 'dave@gmail.com', '2026-04-11 23:51:59', '$2y$10$Sslo6jWiP1vGLgaV39AikOfX0rbv1i3pO3W/6j9gz/Z20BSafZIIO', 0, NULL, NULL, 'images/avatars/f709c8faacdb14506bc24aff27adf02b.jpg'),
(36, 'Victor', '0965905941', 'victor@gmail.com', '2026-04-16 21:53:03', NULL, 0, NULL, NULL, NULL),
(38, 'Hoàng samson', '1111111111', 'samson@gmail.com', '2026-04-24 10:50:02', NULL, 0, NULL, NULL, NULL),
(39, 'Tommy', '1234567890', 'tommy@gmail.com', '2026-10-28 10:56:24', NULL, 0, NULL, NULL, NULL),
(56, 'Phuc', '2345678901', 'phuc@gmail.com', '2026-11-04 11:44:05', '$2y$10$5LOGIZjrAlrBPCw/./fNCeUL8qYuS.WYx4hi16o7oUU0BT/Fjfw.6', 0, NULL, NULL, NULL),
(57, 'Phuc Nguyen', '0990917865', 'Phuc3g@gmail.com', '2026-11-04 18:15:37', '$2y$10$1grgoaiJUloS5I8qcrJoQeuVTozIvBPAJbSHoB8vRf..p/f3/.Lie', 0, NULL, NULL, NULL),
(58, 'Phuc Le', '0789123456', 'billyphucle@gmail.com', '2026-11-05 00:53:47', '$2y$10$2g8wF.4XXA83AUXJ7NBqLuaa/DbfylBtsgigzgV7U3Pdw/BP43Wc6', 0, NULL, NULL, NULL),
(60, 'Tommy Shelby', '0987654789', 'Tamthanlan@gre.ac.uk', '2026-11-11 09:45:10', '$2y$10$SE6lAvZDPqu89F/NiQysRuRj9AugcMgnkFVR/Nx08wl3djTlIxvYq', 1, 'Banned because you\'re humiliating', '2026-11-11 10:50:32', NULL),
(61, 'Phat Dao', '1234567891', 'phat@gmail.com', '2026-11-11 12:22:43', '$2y$10$rDAOW0/7SAd7XdnXJCxy/.ecY/TS8MeTB8jp3tF7PHaJNYWLAcMTW', 0, NULL, NULL, NULL),
(63, 'GhHan', '0337127829', 'giahanliz@gre.ac.uk', '2026-11-12 17:08:36', '$2y$10$w2szJGzFpQFqkRMwJLLD1uqXrYBnJDujfVlBShwYKiU89rGQ/73O2', 0, NULL, NULL, 'images/avatars/unknown avatar.jpg'),
(64, 'Natele', '0786124432', 'Nguyen@gmail.com', '2026-12-01 00:33:47', '$2y$10$vbxDm7CdktSlDr12YkM3J.ah07fZIvoWmPIZYHXPH0qs6GC.nx3jm', 1, 'Humiliating Principles', '2026-12-02 18:58:06', 'images/avatars/unknown avatar.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `stars`
--

CREATE TABLE `stars` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stars`
--

INSERT INTO `stars` (`id`, `name`) VALUES
(19, 'Aaron Eckhart'),
(59, 'Andrew Garfield'),
(15, 'Anne Hathaway'),
(48, 'Benedict Cumberbatch'),
(21, 'Billy Zane'),
(72, 'Brad Pitt'),
(57, 'Brett Cullen'),
(42, 'Burt Young'),
(43, 'Carl Weathers'),
(9, 'Chris Evans'),
(28, 'Chris Hemsworth'),
(2, 'Chris Tucker'),
(17, 'Christian Bale'),
(33, 'Cillian Murphy'),
(23, 'Dolph Lundgren'),
(73, 'Edward Norton'),
(13, 'Elliot Page'),
(60, 'Emma Stone'),
(45, 'Evangeline Lilly'),
(71, 'Forest Whitaker'),
(56, 'Frances Conroy'),
(40, 'Frances Fisher'),
(36, 'Gary Oldman'),
(18, 'Heath Ledger'),
(24, 'Ian McKellen'),
(1, 'Jackie Chan'),
(50, 'James Nesbitt'),
(68, 'Jasmine Mathews'),
(30, 'Jeremy Renner'),
(16, 'Jessica Chastain'),
(53, 'Joaquin Phoenix'),
(62, 'Joel Edgerton'),
(70, 'John Magaro'),
(66, 'Jon Bernthal'),
(63, 'Jonah Hill'),
(12, 'Joseph Gordon-Levitt'),
(20, 'Kate Winslet'),
(39, 'Kathy Bates'),
(52, 'Ken Leung'),
(49, 'Ken Stott'),
(32, 'Ken Watanabe'),
(67, 'Khris Davis'),
(65, 'Kyle Chandler'),
(46, 'Lee Pace'),
(11, 'Leonardo DiCaprio'),
(47, 'Luke Evans'),
(37, 'Maggie Gyllenhaal'),
(64, 'Margot Robbie'),
(10, 'Mark Ruffalo'),
(25, 'Martin Freeman'),
(35, 'Matt Damon'),
(14, 'Matthew McConaughey'),
(74, 'Meat Loaf'),
(34, 'Michael Caine'),
(27, 'Michelle Rodriguez'),
(38, 'Morgan Freeman'),
(61, 'Nick Nolte'),
(51, 'Orlando Bloom'),
(75, 'Pedro Pascal'),
(44, 'Richard Armitage'),
(54, 'Robert De Niro'),
(8, 'Robert Downey Jr.'),
(5, 'Sam Worthington'),
(29, 'Scarlett Johansson'),
(58, 'Shea Whigham'),
(7, 'Sigourney Weaver'),
(26, 'Stephen Lang'),
(69, 'Sullivan Jones'),
(41, 'Sylvester Stallone'),
(22, 'Talia Shire'),
(31, 'Tom Hardy'),
(3, 'Tom Wilkinson'),
(4, 'Tzi Ma'),
(55, 'Zazie Beetz'),
(6, 'Zoe Saldana');

-- --------------------------------------------------------

--
-- Table structure for table `watchlist`
--

CREATE TABLE `watchlist` (
  `reviewer_id` int(11) NOT NULL,
  `film_id` int(11) NOT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `watchlist`
--

INSERT INTO `watchlist` (`reviewer_id`, `film_id`, `added_at`) VALUES
(27, 27, '2026-11-18 03:17:48'),
(27, 30, '2026-11-11 05:10:06'),
(27, 34, '2026-11-26 10:09:18'),
(63, 30, '2026-11-16 08:40:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uq_admins_email` (`email`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `directors`
--
ALTER TABLE `directors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_genre_id` (`genre_id`),
  ADD KEY `director_id` (`director_id`);

--
-- Indexes for table `film_stars`
--
ALTER TABLE `film_stars`
  ADD PRIMARY KEY (`film_id`,`star_id`),
  ADD KEY `star_id` (`star_id`);

--
-- Indexes for table `genre`
--
ALTER TABLE `genre`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mails_box`
--
ALTER TABLE `mails_box`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `reviewers_id` (`reviewers_id`),
  ADD KEY `fk_mails_box_admin` (`admin_id`);

--
-- Indexes for table `password_reset`
--
ALTER TABLE `password_reset`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_password_reset_token_hash` (`token_hash`),
  ADD KEY `idx_password_reset_reviewer` (`reviewer_id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_review_reviewers` (`reviewers_id`),
  ADD KEY `fk_review_film` (`film_id`);

--
-- Indexes for table `reviewers`
--
ALTER TABLE `reviewers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `username_2` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `stars`
--
ALTER TABLE `stars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `watchlist`
--
ALTER TABLE `watchlist`
  ADD PRIMARY KEY (`reviewer_id`,`film_id`),
  ADD KEY `idx_watchlist_film` (`film_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `directors`
--
ALTER TABLE `directors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `film`
--
ALTER TABLE `film`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `genre`
--
ALTER TABLE `genre`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `mails_box`
--
ALTER TABLE `mails_box`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `password_reset`
--
ALTER TABLE `password_reset`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `reviewers`
--
ALTER TABLE `reviewers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `stars`
--
ALTER TABLE `stars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `film`
--
ALTER TABLE `film`
  ADD CONSTRAINT `film_ibfk_1` FOREIGN KEY (`director_id`) REFERENCES `directors` (`id`),
  ADD CONSTRAINT `fk_genre_id` FOREIGN KEY (`genre_id`) REFERENCES `genre` (`id`);

--
-- Constraints for table `film_stars`
--
ALTER TABLE `film_stars`
  ADD CONSTRAINT `film_stars_ibfk_1` FOREIGN KEY (`film_id`) REFERENCES `film` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `film_stars_ibfk_2` FOREIGN KEY (`star_id`) REFERENCES `stars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mails_box`
--
ALTER TABLE `mails_box`
  ADD CONSTRAINT `fk_mails_box_admin` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `mails_box_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`),
  ADD CONSTRAINT `mails_box_ibfk_2` FOREIGN KEY (`reviewers_id`) REFERENCES `reviewers` (`id`);

--
-- Constraints for table `password_reset`
--
ALTER TABLE `password_reset`
  ADD CONSTRAINT `fk_password_reset_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `reviewers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `fk_review_film` FOREIGN KEY (`film_id`) REFERENCES `film` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_review_reviewers` FOREIGN KEY (`reviewers_id`) REFERENCES `reviewers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `watchlist`
--
ALTER TABLE `watchlist`
  ADD CONSTRAINT `fk_watchlist_film` FOREIGN KEY (`film_id`) REFERENCES `film` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_watchlist_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `reviewers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
