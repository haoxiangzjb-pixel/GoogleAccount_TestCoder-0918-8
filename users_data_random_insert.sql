INSERT INTO users (id, username, email, role, last_login, is_verified) VALUES 
(1, 'admin_role_user', 'admin@example.com', 'administrator', CURRENT_TIMESTAMP, TRUE),
(2, 'moderator_role_user', 'moderator@example.com', 'moderator', CURRENT_TIMESTAMP, TRUE),
(3, 'standard_role_user', 'user@example.com', 'user', CURRENT_TIMESTAMP, FALSE);