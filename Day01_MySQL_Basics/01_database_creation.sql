-- Day 01: MySQL Basics
-- Topic: Database Creation

SELECT VERSION();

SHOW DATABASES;

-- Initial attempt:
-- CREATE DATABASE college_db;
--
-- Error encountered:
-- Error 1007: Database already exists.
--
-- Correction:
-- Added IF NOT EXISTS to prevent the error.

CREATE DATABASE IF NOT EXISTS college_db;

SHOW DATABASES;

USE college_db;

SELECT DATABASE();