
-- =====================================================
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack
-- Phase: VI - Date Restriction Function
-- Description: Checks whether employee operations are
-- allowed based on weekdays and registered holidays.
-- =====================================================

CREATE OR REPLACE FUNCTION FN_CHECK_EMPLOYEE_RESTRICTION (
    P_CHECK_DATE IN DATE
)
RETURN VARCHAR2
IS
    V_HOLIDAY_COUNT NUMBER;
    V_DAY_NUMBER NUMBER;
BEGIN
    -- Check whether the date is a registered public holiday.
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(P_CHECK_DATE);

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'DENIED_HOLIDAY';
    END IF;

    -- Calculate ISO weekday (Monday = 0, Sunday = 6).
    V_DAY_NUMBER := TRUNC(P_CHECK_DATE)
                    - TRUNC(P_CHECK_DATE, 'IW');

    -- Monday to Friday are restricted.
    IF V_DAY_NUMBER BETWEEN 0 AND 4 THEN
        RETURN 'DENIED_WEEKDAY';
    ELSE
        RETURN 'ALLOWED_WEEKEND';
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20082,
            'Date restriction check failed: ' || SQLERRM
        );
END;
/
