-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 12 2026 г., 12:51
-- Версия сервера: 8.0.30
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `частн мед клиника`
--

-- --------------------------------------------------------

--
-- Структура таблицы `appointment`
--

CREATE TABLE `appointment` (
  `id` bigint UNSIGNED NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `medical_record_id` int DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `diagnosis_id` int DEFAULT NULL,
  `recommendations` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Дамп данных таблицы `appointment`
--

INSERT INTO `appointment` (`id`, `patient_id`, `doctor_id`, `medical_record_id`, `appointment_date`, `total_amount`, `diagnosis_id`, `recommendations`, `created_at`) VALUES
(1, 1, 1, 1, '2026-05-10', '1500.00', 1, 'Пить больше тёплой жидкости, постельный режим', '2026-05-12 09:48:25'),
(2, 2, 2, 2, '2026-05-11', '2300.00', 2, 'Контроль давления, диета с ограничением соли', '2026-05-12 09:48:25'),
(3, 3, 3, 3, '2026-05-12', '1800.00', 3, 'Избегать стрессов, лёгкие анальгетики', '2026-05-12 09:48:25'),
(4, 4, 1, 4, '2026-05-01', '1200.00', 4, 'Диета, приём назначенных препаратов', '2026-05-12 09:48:25'),
(5, 5, 4, 5, '2026-05-15', '2500.00', 5, 'ЛФК, исключить подъём тяжестей', '2026-05-12 09:48:25');

-- --------------------------------------------------------

--
-- Структура таблицы `appointment_service`
--

CREATE TABLE `appointment_service` (
  `appointment_id` int NOT NULL,
  `service_id` int NOT NULL,
  `quantity` int DEFAULT '1'
) ;

--
-- Дамп данных таблицы `appointment_service`
--

INSERT INTO `appointment_service` (`appointment_id`, `service_id`, `quantity`) VALUES
(1, 1, 1),
(2, 2, 1),
(2, 3, 1),
(2, 6, 1),
(3, 5, 1),
(4, 2, 1),
(5, 4, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `diagnosis`
--

CREATE TABLE `diagnosis` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `diagnosis`
--

INSERT INTO `diagnosis` (`id`, `code`, `name`) VALUES
(1, 'J06.9', 'Острая респираторная инфекция верхних дыхательных путей неуточнённая'),
(2, 'I10', 'Эссенциальная (первичная) гипертензия'),
(3, 'G44.2', 'Головная боль напряжения'),
(4, 'K29.7', 'Гастрит неуточнённый'),
(5, 'M54.5', 'Боль в поясничной области');

-- --------------------------------------------------------

--
-- Структура таблицы `doctor`
--

CREATE TABLE `doctor` (
  `id` bigint UNSIGNED NOT NULL,
  `personal_number` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `specialization` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `experience_years` int DEFAULT NULL
) ;

--
-- Дамп данных таблицы `doctor`
--

INSERT INTO `doctor` (`id`, `personal_number`, `full_name`, `specialization`, `experience_years`) VALUES
(1, 'D123', 'Смирнова Ольга Владимировна', 'Терапевт', 12),
(2, 'D456', 'Кузнецов Андрей Петрович', 'Кардиолог', 8),
(3, 'D789', 'Васильева Екатерина Игоревна', 'Невролог', 5),
(4, 'D101', 'Павлов Сергей Николаевич', 'Хирург', 15);

-- --------------------------------------------------------

--
-- Структура таблицы `medical_record`
--

CREATE TABLE `medical_record` (
  `id` bigint UNSIGNED NOT NULL,
  `patient_id` int NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `conclusion` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `medical_record`
--

INSERT INTO `medical_record` (`id`, `patient_id`, `status`, `conclusion`, `created_at`) VALUES
(1, 1, 'активна', 'Хронических заболеваний не выявлено', '2026-05-12 09:47:22'),
(2, 2, 'активна', 'Требуется наблюдение у кардиолога', '2026-05-12 09:47:22'),
(3, 3, 'активна', 'Аллергия на пенициллин', '2026-05-12 09:47:22'),
(4, 4, 'закрыта', 'Здоров, снят с учёта', '2026-05-12 09:47:22'),
(5, 5, 'активна', 'Требуется дообследование', '2026-05-12 09:47:22');

-- --------------------------------------------------------

--
-- Структура таблицы `patient`
--

CREATE TABLE `patient` (
  `id` bigint UNSIGNED NOT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `birth_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `patient`
--

INSERT INTO `patient` (`id`, `full_name`, `phone`, `birth_date`) VALUES
(1, 'Иванов Иван Иванович', '+7-999-123-4567', '1985-03-15'),
(2, 'Петрова Мария Сергеевна', '+7-999-234-5678', '1992-07-22'),
(3, 'Сидоров Алексей Викторович', '+7-999-345-6789', '1978-11-02'),
(4, 'Козлова Елена Андреевна', '+7-999-456-7890', '2000-05-10'),
(5, 'Морозов Дмитрий Павлович', '+7-999-567-8901', '1995-09-30');

-- --------------------------------------------------------

--
-- Структура таблицы `payment`
--

CREATE TABLE `payment` (
  `id` bigint UNSIGNED NOT NULL,
  `appointment_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_period` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

--
-- Дамп данных таблицы `payment`
--

INSERT INTO `payment` (`id`, `appointment_id`, `amount`, `payment_date`, `payment_period`) VALUES
(1, 1, '1500.00', '2026-05-10', 'полная оплата'),
(2, 2, '2300.00', '2026-05-11', 'полная оплата'),
(3, 3, '1800.00', '2026-05-14', 'предоплата 100%'),
(4, 4, '600.00', '2026-05-02', 'частичная (50%)'),
(5, 5, '0.00', '2026-05-15', 'отсрочка платежа');

-- --------------------------------------------------------

--
-- Структура таблицы `service`
--

CREATE TABLE `service` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) NOT NULL
) ;

--
-- Дамп данных таблицы `service`
--

INSERT INTO `service` (`id`, `name`, `price`) VALUES
(1, 'Первичный приём терапевта', '1500.00'),
(2, 'Повторный приём', '1200.00'),
(3, 'ЭКГ', '800.00'),
(4, 'УЗИ брюшной полости', '2500.00'),
(5, 'Консультация невролога', '1800.00'),
(6, 'Забор крови из вены', '300.00');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `idx_appointment_patient` (`patient_id`),
  ADD KEY `idx_appointment_doctor` (`doctor_id`),
  ADD KEY `idx_appointment_date` (`appointment_date`);

--
-- Индексы таблицы `appointment_service`
--
ALTER TABLE `appointment_service`
  ADD PRIMARY KEY (`appointment_id`,`service_id`);

--
-- Индексы таблицы `diagnosis`
--
ALTER TABLE `diagnosis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Индексы таблицы `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `personal_number` (`personal_number`);

--
-- Индексы таблицы `medical_record`
--
ALTER TABLE `medical_record`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `patient_id` (`patient_id`);

--
-- Индексы таблицы `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Индексы таблицы `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD UNIQUE KEY `appointment_id` (`appointment_id`),
  ADD KEY `idx_payment_date` (`payment_date`);

--
-- Индексы таблицы `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `appointment`
--
ALTER TABLE `appointment`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `diagnosis`
--
ALTER TABLE `diagnosis`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `doctor`
--
ALTER TABLE `doctor`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `medical_record`
--
ALTER TABLE `medical_record`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `patient`
--
ALTER TABLE `patient`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `payment`
--
ALTER TABLE `payment`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `service`
--
ALTER TABLE `service`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
