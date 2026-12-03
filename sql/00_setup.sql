-- Olist SQL Warehouse setup
-- Target: MySQL Server 8.0+
-- Safe to re-run: does not drop or overwrite existing databases or tables.

CREATE DATABASE IF NOT EXISTS olist_warehouse
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE olist_warehouse;

SELECT DATABASE() AS current_database;
