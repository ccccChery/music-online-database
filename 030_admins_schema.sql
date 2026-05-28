CREATE TABLE IF NOT EXISTS `admins` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Admin primary key',
  `admin_username` VARCHAR(50) NOT NULL COMMENT 'Unique admin login name',
  `email` VARCHAR(100) DEFAULT NULL COMMENT 'Admin email address',
  `password_hash` VARCHAR(255) NOT NULL COMMENT 'Hashed password value',
  `display_name` VARCHAR(100) NOT NULL COMMENT 'Admin display name',
  `account_status` VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' COMMENT 'ACTIVE or SUSPENDED',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Creation time',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Last update time',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_admins_admin_username` (`admin_username`),
  UNIQUE KEY `uk_admins_email` (`email`),
  KEY `idx_admins_account_status` (`account_status`),
  CONSTRAINT `chk_admins_account_status` CHECK (`account_status` IN ('ACTIVE', 'SUSPENDED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Platform administrator accounts';
