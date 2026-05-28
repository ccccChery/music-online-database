CREATE TABLE IF NOT EXISTS `users_roles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Assignment primary key',
  `user_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced users.id',
  `role_id` BIGINT UNSIGNED NOT NULL COMMENT 'Referenced roles.id',
  `assigned_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Assignment time',
  `assigned_by_admin_id` BIGINT UNSIGNED DEFAULT NULL COMMENT 'Admin who assigned the role, null for system default assignment',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_roles_user_role` (`user_id`, `role_id`),
  KEY `idx_users_roles_role_id` (`role_id`),
  KEY `idx_users_roles_assigned_by_admin_id` (`assigned_by_admin_id`),
  CONSTRAINT `fk_users_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_users_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_users_roles_assigned_admin` FOREIGN KEY (`assigned_by_admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Final granted roles for user accounts';
