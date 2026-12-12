-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: MySQL-8.4:3306
-- Время создания: Дек 10 2026 г., 19:57
-- Версия сервера: 8.4.8
-- Версия PHP: 8.4.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `electronic_shop`
--

-- --------------------------------------------------------

--
-- Структура таблицы `assortment`
--

CREATE TABLE `assortment` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(64) NOT NULL,
  `stock` int UNSIGNED NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `id_suppliers` int UNSIGNED NOT NULL,
  `category` varchar(64) NOT NULL DEFAULT 'Прочее'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `assortment`
--

INSERT INTO `assortment` (`id`, `name`, `stock`, `price`, `id_suppliers`, `category`) VALUES
(1, 'Смартфон Samsung Galaxy S24', 20, 49990.00, 1, 'Смартфоны'),
(2, 'Ноутбук Lenovo IdeaPad 5', 15, 64990.00, 3, 'Ноутбуки'),
(3, 'Наушники Sony WH-1000XM5', 30, 29990.00, 2, 'Аудио'),
(4, 'Телевизор LG 55\" OLED', 8, 79990.00, 4, 'Телевизоры'),
(5, 'Планшет Apple iPad Air', 12, 59990.00, 5, 'Планшеты'),
(6, 'Умные часы Apple Watch S9', 25, 34990.00, 6, 'Гаджеты'),
(7, 'Фотоаппарат Canon EOS R50', 6, 89990.00, 7, 'Фото');

-- --------------------------------------------------------

--
-- Структура таблицы `customers`
--

CREATE TABLE `customers` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(64) NOT NULL,
  `surname` varchar(64) NOT NULL,
  `patronymic` varchar(64) DEFAULT NULL,
  `telephone_number` varchar(20) NOT NULL,
  `email` varchar(64) DEFAULT NULL,
  `address` varchar(128) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `customers`
--

INSERT INTO `customers` (`id`, `name`, `surname`, `patronymic`, `telephone_number`, `email`, `address`) VALUES
(1, 'Иван', 'Петров', 'Сергеевич', '+79021110001', 'petrov@mail.ru', 'г. Москва, ул. Тверская, 1'),
(2, 'Анна', 'Николаева', 'Ивановна', '+79022220002', 'nikolaeva@mail.ru', 'г. Москва, ул. Арбат, 5'),
(3, 'Павел', 'Орлов', 'Дмитриевич', '+79023330003', 'orlov@mail.ru', 'г. Москва, ул. Пречистенка, 10'),
(4, 'Татьяна', 'Зайцева', 'Алексеевна', '+79024440004', 'zaytseva@mail.ru', 'г. Москва, ул. Смоленская, 3'),
(5, 'Роман', 'Лебедев', 'Олегович', '+79025550005', 'lebedev@mail.ru', 'г. Москва, ул. Пятницкая, 8'),
(6, 'Ксения', 'Соловьёва', 'Петровна', '+79026660006', 'soloveva@mail.ru', 'г. Москва, ул. Балчуг, 4'),
(7, 'Максим', 'Фёдоров', 'Валерьевич', '+79027770007', 'fedorov@mail.ru', 'г. Москва, ул. Остоженка, 6');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` int UNSIGNED NOT NULL,
  `id_customer` int UNSIGNED NOT NULL,
  `id_worker` int UNSIGNED NOT NULL,
  `order_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('новый','в обработке','оплачен','отправлен','завершён','отменён') NOT NULL DEFAULT 'новый',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `id_customer`, `id_worker`, `order_date`, `status`, `total_amount`) VALUES
(1, 1, 2, '2026-11-01 10:15:00', 'завершён', 79980.00),
(2, 2, 3, '2026-11-03 12:40:00', 'оплачен', 64990.00),
(3, 3, 1, '2026-11-05 09:05:00', 'завершён', 139980.00),
(4, 4, 2, '2026-11-08 14:20:00', 'отправлен', 69980.00),
(5, 5, 7, '2026-11-10 16:30:00', 'завершён', 89990.00),
(6, 6, 3, '2026-11-12 11:00:00', 'новый', 29990.00),
(7, 7, 1, '2026-11-15 18:45:00', 'завершён', 124980.00);

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `id` int UNSIGNED NOT NULL,
  `id_order` int UNSIGNED NOT NULL,
  `id_product` int UNSIGNED NOT NULL,
  `quantity` int UNSIGNED NOT NULL DEFAULT '1',
  `price_at_order` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`id`, `id_order`, `id_product`, `quantity`, `price_at_order`) VALUES
(1, 1, 1, 1, 49990.00),
(2, 1, 3, 1, 29990.00),
(3, 2, 2, 1, 64990.00),
(4, 3, 4, 1, 79990.00),
(5, 3, 5, 1, 59990.00),
(6, 4, 6, 2, 34990.00),
(7, 5, 7, 1, 89990.00),
(8, 6, 3, 1, 29990.00),
(9, 7, 2, 1, 64990.00),
(10, 7, 5, 1, 59990.00);

-- --------------------------------------------------------

--
-- Структура таблицы `receipt`
--

CREATE TABLE `receipt` (
  `id` int UNSIGNED NOT NULL,
  `id_order` int UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('наличные','карта','перевод') NOT NULL DEFAULT 'карта',
  `issued_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `receipt`
--

INSERT INTO `receipt` (`id`, `id_order`, `total_amount`, `payment_method`, `issued_at`) VALUES
(1, 1, 79980.00, 'карта', '2026-12-10 17:24:55'),
(2, 2, 64990.00, 'наличные', '2026-12-10 17:24:55'),
(3, 3, 139980.00, 'карта', '2026-12-10 17:24:55'),
(4, 4, 69980.00, 'карта', '2026-12-10 17:24:55'),
(5, 5, 89990.00, 'перевод', '2026-12-10 17:24:55'),
(6, 6, 29990.00, 'наличные', '2026-12-10 17:24:55'),
(7, 7, 124980.00, 'карта', '2026-12-10 17:24:55');

-- --------------------------------------------------------

--
-- Структура таблицы `salary`
--

CREATE TABLE `salary` (
  `id` int UNSIGNED NOT NULL,
  `id_worker` int UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `bonus` decimal(10,2) NOT NULL DEFAULT '0.00',
  `payment_date` date NOT NULL,
  `period` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `salary`
--

INSERT INTO `salary` (`id`, `id_worker`, `amount`, `bonus`, `payment_date`, `period`) VALUES
(1, 1, 120000.00, 30000.00, '2026-11-30', '2026-11'),
(2, 2, 70000.00, 10000.00, '2026-11-30', '2026-11'),
(3, 3, 70000.00, 5000.00, '2026-11-30', '2026-11'),
(4, 4, 50000.00, 3000.00, '2026-11-30', '2026-11'),
(5, 5, 50000.00, 3000.00, '2026-11-30', '2026-11'),
(6, 6, 45000.00, 2000.00, '2026-11-30', '2026-11'),
(7, 7, 70000.00, 7000.00, '2026-11-30', '2026-11');

-- --------------------------------------------------------

--
-- Структура таблицы `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(64) NOT NULL,
  `telephone_number` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `telephone_number`) VALUES
(1, 'ООО \"ТехноСнаб\"', '+79001110001'),
(2, 'ИП Сидоров А.А.', '+79002220002'),
(3, 'ООО \"Электроника Плюс\"', '+79003330003'),
(4, 'АО \"ГлобалТех\"', '+79004440004'),
(5, 'ООО \"МегаДистрибьютор\"', '+79005550005'),
(6, 'ИП Козлов В.В.', '+79006660006'),
(7, 'ООО \"ИмпортЭлектро\"', '+79007770007');

-- --------------------------------------------------------

--
-- Структура таблицы `worker`
--

CREATE TABLE `worker` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(64) NOT NULL,
  `surname` varchar(64) NOT NULL,
  `patronymic` varchar(64) DEFAULT NULL,
  `telephone_number` varchar(20) NOT NULL,
  `bank_account` varchar(34) NOT NULL,
  `address` varchar(64) NOT NULL,
  `role` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `worker`
--

INSERT INTO `worker` (`id`, `name`, `surname`, `patronymic`, `telephone_number`, `bank_account`, `address`, `role`) VALUES
(1, 'Алексей', 'Иванов', 'Петрович', '+79011110001', '40817810000000000001', 'г. Москва, ул. Ленина, 1', 'директор'),
(2, 'Мария', 'Смирнова', 'Олеговна', '+79012220002', '40817810000000000002', 'г. Москва, ул. Пушкина, 5', 'менеджер'),
(3, 'Дмитрий', 'Кузнецов', 'Сергеевич', '+79013330003', '40817810000000000003', 'г. Москва, ул. Гагарина, 3', 'менеджер'),
(4, 'Елена', 'Попова', 'Игоревна', '+79014440004', '40817810000000000004', 'г. Москва, ул. Мира, 10', 'кассир'),
(5, 'Сергей', 'Волков', 'Андреевич', '+79015550005', '40817810000000000005', 'г. Москва, ул. Садовая, 7', 'кассир'),
(6, 'Ольга', 'Соколова', 'Дмитриевна', '+79016660006', '40817810000000000006', 'г. Москва, ул. Лесная, 2', 'кладовщик'),
(7, 'Андрей', 'Морозов', 'Владимирович', '+79017770007', '40817810000000000007', 'г. Москва, ул. Новая, 9', 'менеджер');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `assortment`
--
ALTER TABLE `assortment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_suppliers` (`id_suppliers`);

--
-- Индексы таблицы `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_customer` (`id_customer`),
  ADD KEY `id_worker` (`id_worker`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_product` (`id_product`);

--
-- Индексы таблицы `receipt`
--
ALTER TABLE `receipt`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_receipt_order` (`id_order`);

--
-- Индексы таблицы `salary`
--
ALTER TABLE `salary`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_worker` (`id_worker`);

--
-- Индексы таблицы `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `worker`
--
ALTER TABLE `worker`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `assortment`
--
ALTER TABLE `assortment`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблицы `receipt`
--
ALTER TABLE `receipt`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `salary`
--
ALTER TABLE `salary`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `worker`
--
ALTER TABLE `worker`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `assortment`
--
ALTER TABLE `assortment`
  ADD CONSTRAINT `assortment_ibfk_1` FOREIGN KEY (`id_suppliers`) REFERENCES `suppliers` (`id`);

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_customer`) REFERENCES `customers` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`id_worker`) REFERENCES `worker` (`id`) ON DELETE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `assortment` (`id`) ON DELETE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `receipt`
--
ALTER TABLE `receipt`
  ADD CONSTRAINT `receipt_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `salary`
--
ALTER TABLE `salary`
  ADD CONSTRAINT `salary_ibfk_1` FOREIGN KEY (`id_worker`) REFERENCES `worker` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
