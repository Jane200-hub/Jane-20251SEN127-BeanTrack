
-- =====================================================
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Script: 05_verify.sql
-- Purpose: Verify BeanTrack database configuration
-- =====================================================

SET PAGESIZE 100
SET LINESIZE 180
SET FEEDBACK ON

-- =====================================================
-- 1. VERIFY PDB EXISTS AND IS OPEN
-- =====================================================

CONNECT / AS SYSDBA

SELECT NAME, OPEN_MODE
FROM V$PDBS
WHERE NAME = 'B_20251SEN127_JANE_BEAN_DB';

-- =====================================================
-- 2. VERIFY ADMIN USER TABLESPACE SETTINGS
-- =====================================================

ALTER SESSION SET CONTAINER = B_20251SEN127_JANE_BEAN_DB;

SELECT USERNAME,
       DEFAULT_TABLESPACE,
       TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'JANE_ADMIN';

-- =====================================================
-- 3. VERIFY PERMANENT TABLESPACES
-- =====================================================

SELECT TABLESPACE_NAME,
       BYTES/1024/1024 AS SIZE_MB,
       AUTOEXTENSIBLE,
       MAXBYTES/1024/1024 AS MAX_SIZE_MB
FROM DBA_DATA_FILES
WHERE TABLESPACE_NAME IN ('BEAN_DATA', 'BEAN_IDX')
ORDER BY TABLESPACE_NAME;

-- =====================================================
-- 4. VERIFY TEMPORARY TABLESPACE
-- =====================================================

SELECT TABLESPACE_NAME,
       BYTES/1024/1024 AS SIZE_MB,
       AUTOEXTENSIBLE,
       MAXBYTES/1024/1024 AS MAX_SIZE_MB
FROM DBA_TEMP_FILES
WHERE TABLESPACE_NAME = 'BEAN_TEMP';

-- =====================================================
-- 5. VERIFY ADMIN USER QUOTAS
-- =====================================================

SELECT USERNAME,
       TABLESPACE_NAME,
       MAX_BYTES
FROM DBA_TS_QUOTAS
WHERE USERNAME = 'JANE_ADMIN'
ORDER BY TABLESPACE_NAME;

-- =====================================================
-- 6. VERIFY ARCHIVE LOG MODE
-- =====================================================

ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT LOG_MODE
FROM V$DATABASE;

-- =====================================================
-- END OF VERIFICATION SCRIPT
-- =====================================================
