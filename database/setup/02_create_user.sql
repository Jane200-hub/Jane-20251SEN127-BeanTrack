
-- =====================================================
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Script: 02_create_user.sql
-- Purpose: Configure the BeanTrack database administrator
-- =====================================================

-- Connect as SYSDBA
CONNECT / AS SYSDBA

-- Switch to the BeanTrack PDB
ALTER SESSION SET CONTAINER = b_20251sen127_jane_bean_db;

-- Create the administrator account
CREATE USER jane_admin IDENTIFIED BY "Jane";

-- Grant DBA privileges
GRANT DBA TO jane_admin;

-- Set the account's default tablespaces
ALTER USER jane_admin DEFAULT TABLESPACE bean_data;
ALTER USER jane_admin TEMPORARY TABLESPACE bean_temp;

-- Grant unlimited quotas on the required tablespaces
ALTER USER jane_admin QUOTA UNLIMITED ON bean_data;
ALTER USER jane_admin QUOTA UNLIMITED ON bean_idx;
