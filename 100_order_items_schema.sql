CREATE TABLE IF NOT EXISTS `order_items` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Order item primary key',
  `order_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced orders.id',
  `vinyl_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced vinyl listing id at purchase time',
  `vinyl_title_snapshot` VARCHAR(200) NOT NULL COMMENT 'Listing title snapshot',
  `artist_name_snapshot` VARCHAR(150) NOT NULL COMMENT 'Artist snapshot',
  `unit_price_snapshot` DECIMAL(10,2) NOT NULL COMMENT 'Unit price snapshot',
  `quantity` INT UNSIGNED NOT NULL COMMENT 'Purchased quantity',
  `line_total_amount` DECIMAL(10,2) NOT NULL COMMENT 'Line total snapshot',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Creation time',
  PRIMARY KEY (`id`),
  KEY `idx_order_items_order_id` (`order_id`),
  KEY `idx_order_items_vinyl_id` (`vinyl_id`),
  CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_vinyl` FOREIGN KEY (`vinyl_id`) REFERENCES `vinyls` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_order_items_unit_price_snapshot` CHECK (`unit_price_snapshot` >= 0),
  CONSTRAINT `chk_order_items_quantity` CHECK (`quantity` > 0),
  CONSTRAINT `chk_order_items_line_total_amount` CHECK (`line_total_amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Submitted order line snapshots';
