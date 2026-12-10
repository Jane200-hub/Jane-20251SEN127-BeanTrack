
-- =====================================================
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Script: 03_tablespaces.sql
-- Purpose: Create and configure BeanTrack tablespaces
-- =====================================================

-- Connect as SYSDBA
CONNECT / AS SYSDBA

-- Switch to the BeanTrack PDB
ALTER SESSION SET CONTAINER = b_20251sen127_jane_bean_db;

-- Create permanent data tablespace
CREATE TABLESPACE bean_data
DATAFILE SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create permanent index tablespace
CREATE TABLESPACE bean_idx
DATAFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create temporary tablespace
CREATE TEMPORARY TABLESPACE bean_temp
TEMPFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set PDB default tablespaces
ALTER DATABASE DEFAULT TABLESPACE bean_data;
ALTER DATABASE DEFAULT TEMPORARY TABLESPACE bean_temp;

-- Set administrator default tablespaces
ALTER USER jane_admin DEFAULT TABLESPACE bean_data;
ALTER USER jane_admin TEMPORARY TABLESPACE bean_temp;

-- Grant unlimited quotas
ALTER USER jane_admin QUOTA UNLIMITED ON bean_data;
ALTER USER jane_admin QUOTA UNLIMITED ON bean_idx;
