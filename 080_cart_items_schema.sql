CREATE TABLE IF NOT EXISTS `cart_items` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Cart item primary key',
  `cart_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced carts.id',
  `vinyl_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced vinyls.id',
  `quantity` INT UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Requested quantity',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Creation time',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Last update time',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cart_items_cart_vinyl` (`cart_id`, `vinyl_id`),
  KEY `idx_cart_items_vinyl_id` (`vinyl_id`),
  CONSTRAINT `fk_cart_items_cart` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cart_items_vinyl` FOREIGN KEY (`vinyl_id`) REFERENCES `vinyls` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_cart_items_quantity` CHECK (`quantity` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Current selected items in a user cart';
