-- =====================================================
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack
-- Phase: VI - Holiday Management
-- =====================================================

CREATE TABLE HOLIDAYS (
    HOLIDAY_ID NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    HOLIDAY_DATE DATE NOT NULL UNIQUE,
    HOLIDAY_NAME VARCHAR2(150) NOT NULL,
    COUNTRY VARCHAR2(80) DEFAULT 'Rwanda',
    CREATED_AT TIMESTAMP DEFAULT SYSTIMESTAMP
);
