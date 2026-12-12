
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Provides controlled test dates for calendar restriction testing.
*/

CREATE OR REPLACE PACKAGE PKG_BEANTRACK_TEST_CLOCK AS

    PROCEDURE SET_TEST_DATE(P_DATE IN DATE);

    PROCEDURE CLEAR_TEST_DATE;

    FUNCTION GET_TEST_DATE RETURN DATE;

END PKG_BEANTRACK_TEST_CLOCK;
/

CREATE OR REPLACE PACKAGE BODY PKG_BEANTRACK_TEST_CLOCK AS

    PROCEDURE SET_TEST_DATE(P_DATE IN DATE)
    IS
    BEGIN
        IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'JANE_ADMIN' THEN
            RAISE_APPLICATION_ERROR(
                -20090,
                'Test clock access denied.'
            );
        END IF;

        DELETE FROM BEANTRACK_TEST_CONTEXT
        WHERE SESSION_USER_NAME =
              SYS_CONTEXT('USERENV', 'SESSION_USER');

        INSERT INTO BEANTRACK_TEST_CONTEXT (
            SESSION_USER_NAME,
            TEST_DATE
        )
        VALUES (
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            P_DATE
        );

        COMMIT;
    END SET_TEST_DATE;


    PROCEDURE CLEAR_TEST_DATE
    IS
    BEGIN
        IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'JANE_ADMIN' THEN
            RAISE_APPLICATION_ERROR(
                -20090,
                'Test clock access denied.'
            );
        END IF;

        DELETE FROM BEANTRACK_TEST_CONTEXT
        WHERE SESSION_USER_NAME =
              SYS_CONTEXT('USERENV', 'SESSION_USER');

        COMMIT;
    END CLEAR_TEST_DATE;


    FUNCTION GET_TEST_DATE RETURN DATE
    IS
        V_TEST_DATE DATE;
    BEGIN
        IF SYS_CONTEXT('USERENV', 'SESSION_USER') <> 'JANE_ADMIN' THEN
            RETURN SYSDATE;
        END IF;

        SELECT TEST_DATE
        INTO V_TEST_DATE
        FROM BEANTRACK_TEST_CONTEXT
        WHERE SESSION_USER_NAME =
              SYS_CONTEXT('USERENV', 'SESSION_USER');

        RETURN V_TEST_DATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN SYSDATE;
    END GET_TEST_DATE;

END PKG_BEANTRACK_TEST_CLOCK;
/
