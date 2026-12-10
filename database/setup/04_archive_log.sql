
-- =====================================================
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Script: 04_archive_log.sql
-- Purpose: Check and configure archive logging
-- =====================================================

-- Connect as SYSDBA
CONNECT / AS SYSDBA

-- Check the archive log mode before configuration
ARCHIVE LOG LIST;

SELECT LOG_MODE
FROM V$DATABASE;

/*
ARCHIVE LOGGING EXPLANATION

ARCHIVELOG mode is configured at the Container Database (CDB) level.
All Pluggable Databases (PDBs) within the CDB share this setting.
Therefore, archive logging cannot be enabled for only one PDB.
Changing this setting requires SYSDBA privileges and restarting the CDB.
*/

-- Enable ARCHIVELOG mode on the local installation
-- The following commands were executed successfully.

SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
ALTER DATABASE ARCHIVELOG;
ALTER DATABASE OPEN;

-- Verify the final archive log mode
ARCHIVE LOG LIST;

SELECT LOG_MODE
FROM V$DATABASE;
