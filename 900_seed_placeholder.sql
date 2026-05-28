START TRANSACTION;

SET @pwd_hash = 'fcf730b6d95236ecd3c9fc2d92d7b6b2bb061514961aec041d6c7a7192f592e4';

INSERT INTO `admins` (`admin_username`, `email`, `password_hash`, `display_name`, `account_status`)
VALUES
  ('admin_main', 'admin_main@music-online.local', @pwd_hash, 'Main Admin', 'ACTIVE'),
  ('admin_ops', 'admin_ops@music-online.local', @pwd_hash, 'Operations Admin', 'ACTIVE')
ON DUPLICATE KEY UPDATE
  `email` = VALUES(`email`),
  `password_hash` = VALUES(`password_hash`),
  `display_name` = VALUES(`display_name`),
  `account_status` = VALUES(`account_status`);

INSERT INTO `users` (`username`, `email`, `password_hash`, `display_name`, `phone`, `country`, `city`, `address_line1`, `postcode`, `account_status`)
VALUES
  ('buyer_amy', 'buyer_amy@music-online.local', @pwd_hash, 'Amy Turner', '1111111111', 'UK', 'London', '1 River Street', 'E1 1AA', 'ACTIVE'),
  ('buyer_noah', 'buyer_noah@music-online.local', @pwd_hash, 'Noah Brooks', '2222222222', 'USA', 'Chicago', '22 South Avenue', '60601', 'ACTIVE'),
  ('retailer_tokyo', 'retailer_tokyo@music-online.local', @pwd_hash, 'Tokyo Analog', '3333333333', 'Japan', 'Tokyo', '8 Vinyl Lane', '100-0001', 'ACTIVE'),
  ('retailer_london', 'retailer_london@music-online.local', @pwd_hash, 'Dust & Grooves', '4444444444', 'UK', 'London', '44 Crate Road', 'N1 4XY', 'ACTIVE'),
  ('applicant_mia', 'applicant_mia@music-online.local', @pwd_hash, 'Mia Carter', '5555555555', 'Canada', 'Toronto', '5 Queen Street', 'M5H 2N2', 'ACTIVE')
ON DUPLICATE KEY UPDATE
  `email` = VALUES(`email`),
  `password_hash` = VALUES(`password_hash`),
  `display_name` = VALUES(`display_name`),
  `phone` = VALUES(`phone`),
  `country` = VALUES(`country`),
  `city` = VALUES(`city`),
  `address_line1` = VALUES(`address_line1`),
  `postcode` = VALUES(`postcode`),
  `account_status` = VALUES(`account_status`);

INSERT INTO `users_roles` (`user_id`, `role_id`)
SELECT u.id, r.id
FROM `users` u
JOIN `roles` r ON r.role_key = 'ROLE_USER'
WHERE u.username IN ('buyer_amy', 'buyer_noah', 'retailer_tokyo', 'retailer_london', 'applicant_mia')
ON DUPLICATE KEY UPDATE
  `role_id` = VALUES(`role_id`);

INSERT INTO `users_roles` (`user_id`, `role_id`)
SELECT u.id, r.id
FROM `users` u
JOIN `roles` r ON r.role_key = 'ROLE_RETAILER'
WHERE u.username IN ('retailer_tokyo', 'retailer_london')
ON DUPLICATE KEY UPDATE
  `role_id` = VALUES(`role_id`);

INSERT INTO `retailer_applications` (
  `user_id`, `proposed_store_name`, `business_region`, `estimated_inventory_count`,
  `application_message`, `fee_amount_snapshot`, `fee_status`, `review_status`, `review_note`, `reviewed_by_admin_id`, `reviewed_at`
)
SELECT u.id, 'Mia Vinyl Vault', 'Canada', 45,
       'I want to sell curated jazz and alternative pressings.', 49.99, 'UNPAID', 'PENDING', NULL, NULL, NULL
FROM `users` u
WHERE u.username = 'applicant_mia'
  AND NOT EXISTS (
    SELECT 1 FROM `retailer_applications` ra
    WHERE ra.user_id = u.id AND ra.review_status = 'PENDING'
  );

SET @retailer_tokyo_id = (SELECT id FROM `users` WHERE username = 'retailer_tokyo' LIMIT 1);
SET @retailer_london_id = (SELECT id FROM `users` WHERE username = 'retailer_london' LIMIT 1);

DELETE FROM `vinyls`
WHERE `seller_user_id` IN (@retailer_tokyo_id, @retailer_london_id)
  AND `title` IN (
    'Blue Train', 'Kind of Blue', 'A Love Supreme', 'Unknown Pleasures', 'Remain in Light',
    'London Calling', 'Low', 'Pink Moon', 'Heaven or Las Vegas', 'Disintegration',
    'Dummy', 'Blackstar', 'Madvillainy', 'In Rainbows', 'To Pimp a Butterfly'
  );

INSERT INTO `vinyls` (`seller_user_id`, `artist_name`, `title`, `format_type`, `genre_name`, `condition_grade`, `release_date`, `price`, `stock_quantity`, `description`, `cover_image_url`, `listing_status`)
VALUES
  (@retailer_tokyo_id, 'John Coltrane', 'Blue Train', 'ALBUM', 'Jazz', 'VG+', '1957-09-15', 79.99, 2, 'Classic Blue Note pressing with clean playback.', 'https://example.com/blue-train.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'Miles Davis', 'Kind of Blue', 'ALBUM', 'Jazz', 'NM', '1959-08-17', 95.00, 3, 'Well-preserved copy from a Japanese collector.', 'https://example.com/kind-of-blue.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'John Coltrane', 'A Love Supreme', 'ALBUM', 'Jazz', 'VG', '1965-02-01', 68.50, 1, 'Strong listening copy with light sleeve wear.', 'https://example.com/a-love-supreme.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'Joy Division', 'Unknown Pleasures', 'ALBUM', 'Post-Punk', 'VG+', '1979-06-15', 88.00, 2, 'Factory pressing with iconic sleeve.', 'https://example.com/unknown-pleasures.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'Talking Heads', 'Remain in Light', 'ALBUM', 'Art Rock', 'VG+', '1980-10-08', 57.00, 2, 'Clean copy with energetic sound.', 'https://example.com/remain-in-light.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'Portishead', 'Dummy', 'ALBUM', 'Trip-Hop', 'NM', '1994-08-22', 72.00, 1, 'Original-style issue with excellent sleeve.', 'https://example.com/dummy.jpg', 'ACTIVE'),
  (@retailer_tokyo_id, 'David Bowie', 'Blackstar', 'ALBUM', 'Art Rock', 'NM', '2016-01-08', 65.00, 2, 'Modern pressing with sharp audio detail.', 'https://example.com/blackstar.jpg', 'ACTIVE'),
  (@retailer_london_id, 'The Clash', 'London Calling', 'ALBUM', 'Punk', 'VG', '1979-12-14', 54.99, 4, 'Double LP with visible sleeve age but solid playback.', 'https://example.com/london-calling.jpg', 'ACTIVE'),
  (@retailer_london_id, 'David Bowie', 'Low', 'ALBUM', 'Art Rock', 'VG+', '1977-01-14', 61.00, 2, 'UK pressing with bright soundstage.', 'https://example.com/low.jpg', 'ACTIVE'),
  (@retailer_london_id, 'Nick Drake', 'Pink Moon', 'ALBUM', 'Folk', 'VG+', '1972-02-25', 84.00, 1, 'Warm sounding pressing for collectors.', 'https://example.com/pink-moon.jpg', 'ACTIVE'),
  (@retailer_london_id, 'Cocteau Twins', 'Heaven or Las Vegas', 'ALBUM', 'Dream Pop', 'NM', '1990-09-17', 69.50, 2, 'Glossy sleeve and clean vinyl.', 'https://example.com/heaven-or-las-vegas.jpg', 'ACTIVE'),
  (@retailer_london_id, 'The Cure', 'Disintegration', 'ALBUM', 'Alternative', 'VG+', '1989-05-02', 73.00, 3, 'Strong copy with minor cosmetic wear.', 'https://example.com/disintegration.jpg', 'ACTIVE'),
  (@retailer_london_id, 'Madvillain', 'Madvillainy', 'ALBUM', 'Hip-Hop', 'NM', '2004-03-23', 58.50, 2, 'Sharp-sounding reissue in great condition.', 'https://example.com/madvillainy.jpg', 'ACTIVE'),
  (@retailer_london_id, 'Radiohead', 'In Rainbows', 'ALBUM', 'Alternative', 'NM', '2007-12-28', 62.00, 2, 'Carefully stored pressing with clean sleeve.', 'https://example.com/in-rainbows.jpg', 'ACTIVE'),
  (@retailer_london_id, 'Kendrick Lamar', 'To Pimp a Butterfly', 'ALBUM', 'Hip-Hop', 'NM', '2015-03-15', 59.00, 3, 'Modern double LP with wide dynamic range.', 'https://example.com/to-pimp-a-butterfly.jpg', 'ACTIVE');

COMMIT;
