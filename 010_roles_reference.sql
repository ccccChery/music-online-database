CREATE TABLE IF NOT EXISTS `roles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Role primary key',
  `role_key` VARCHAR(50) NOT NULL COMMENT 'Role code used by the application',
  `role_name` VARCHAR(100) NOT NULL COMMENT 'Human readable role name',
  `description` VARCHAR(255) DEFAULT NULL COMMENT 'Role description',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Creation time',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Last update time',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_roles_role_key` (`role_key`),
  UNIQUE KEY `uk_roles_role_name` (`role_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='User-side role definitions';

INSERT INTO `roles` (`role_key`, `role_name`, `description`)
VALUES
  ('ROLE_USER', 'User', 'Default registered customer role'),
  ('ROLE_RETAILER', 'Retailer', 'Approved seller role with listing permissions')
ON DUPLICATE KEY UPDATE
  `role_name` = VALUES(`role_name`),
  `description` = VALUES(`description`),
  `updated_at` = CURRENT_TIMESTAMP;
