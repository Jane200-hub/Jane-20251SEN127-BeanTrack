
-- =====================================================
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Script: 01_create_pdb.sql
-- Purpose: Create the BeanTrack Pluggable Database
-- =====================================================

-- Create the BeanTrack PDB
CREATE PLUGGABLE DATABASE b_20251sen127_jane_bean_db
ADMIN USER jane_admin
IDENTIFIED BY "Jane";

-- Open the new PDB
ALTER PLUGGABLE DATABASE tue_20251sen127_jane_bean_db OPEN;

-- Save its open state
ALTER PLUGGABLE DATABASE tue_20251sen127_jane_bean_db SAVE STATE;
