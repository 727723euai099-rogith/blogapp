-- Clear all data from H2 database
DELETE FROM user_roles;
DELETE FROM users;
DELETE FROM comments;
DELETE FROM reports;
DELETE FROM blogs;

-- Reset auto-increment sequences
ALTER TABLE users ALTER COLUMN id RESTART WITH 1;
ALTER TABLE blogs ALTER COLUMN id RESTART WITH 1;
ALTER TABLE comments ALTER COLUMN id RESTART WITH 1;
ALTER TABLE reports ALTER COLUMN id RESTART WITH 1;