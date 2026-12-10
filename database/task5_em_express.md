
# Task 5 – Enterprise Manager Express Configuration

## 1. Project Information

| Item | Details |
|---|---|
| Project Name | BeanTrack – Smart Cafe Operations and Inventory Management System |
| Student Name | Kacyeye Igihozo Jane |
| Student ID | 20251SEN127 |
| Group | B |
| Course | INSY 8311 – Database Development with PL/SQL |
| Oracle Version | Oracle Database 21c |
| PDB Name | B_20251SEN127_JANE_BEAN_DB |
| Admin Username | JANE_ADMIN |

## 2. Objective

The objective of this task was to configure Oracle Enterprise Manager Express for the BeanTrack Pluggable Database (PDB), access it through an HTTPS connection, and view the database tablespaces.

## 3. HTTPS Port Configuration

The HTTPS port was configured using the last two digits of the student ID.

- Student ID: 20251SEN127
- Required port: 5527
- Protocol: HTTPS

The following command was executed while connected to the BeanTrack PDB as SYSDBA:

```sql
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5527);
```

The command executed successfully.

### Port Verification

The following query was used to confirm the HTTPS port:

```sql
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT()
FROM DUAL;
```

**Verification result:** 5527

## 4. Oracle Listener Verification

The Oracle listener was checked using:

```cmd
lsnrctl status
```

The listener output confirmed:

- The secure TCP (TCPS) endpoint was available on port 5527.
- HTTP presentation was enabled for the endpoint.
- The BeanTrack PDB service was registered.
- The BeanTrack PDB instance status was READY.

## 5. Enterprise Manager Express Access

Enterprise Manager Express was accessed using the following URL:

https://localhost:5527/em

The login was completed successfully using the database administrator account.

| Item | Result |
|---|---|
| EM Express URL | https://localhost:5527/em |
| HTTPS Port | 5527 |
| Admin Username | JANE_ADMIN |
| PDB | B_20251SEN127_JANE_BEAN_DB |
| Access Status | Successful |

A browser certificate warning appeared during the initial connection because the local Oracle certificate was not recognized by the browser. Access was continued for the local database installation.

## 6. Tablespaces

The following tablespaces were configured for BeanTrack:

| Tablespace | Purpose | Initial Size | Maximum Size |
|---|---|---:|---:|
| BEAN_DATA | Stores database data | 100 MB | 1 GB |
| BEAN_IDX | Stores indexes | 50 MB | 500 MB |
| BEAN_TEMP | Temporary database operations | 50 MB | 500 MB |

Autoextend was enabled for all three tablespaces.

The tablespaces were configured and verified through SQL*Plus. Their details were also viewed through Enterprise Manager Express.

## 7. Date and Time

- **Completion Date:** 10 December 2026
- **Completion Time:** [Enter actual completion time]
- **Time Zone:** Central Africa Time (CAT, UTC+2)
- **HTTPS Port:** 5527
## 8. Screenshots and Evidence

The following screenshots provide evidence of the completed task:

| Screenshot | Description |
|---|---|
| task5_em_dashboard.png | Enterprise Manager Express dashboard showing the BeanTrack PDB and administrator username. |
| task5_tablespaces.png | Tablespaces page showing the BeanTrack tablespaces. |

Screenshots are stored in the repository's `screenshots/` directory.

## 9. Challenges Encountered

During configuration, the browser initially returned an ERR_CONNECTION_REFUSED error.

The HTTPS port was initially not configured for the BeanTrack PDB. The port returned 0 when checked.

The issue was resolved by configuring HTTPS port 5527 using DBMS_XDB_CONFIG.SETHTTPSPORT.

The Oracle listener was then checked, and its output confirmed the secure endpoint and BeanTrack PDB service registration.

A browser certificate warning also appeared during the first successful connection. The local installation was accessed after proceeding through the browser warning.

## 10. Conclusion

Enterprise Manager Express was successfully configured and accessed for the BeanTrack Pluggable Database.

The HTTPS connection used port 5527, and the administrator account was able to access the management interface.

The BeanTrack tablespaces were also available for viewing through Enterprise Manager Express.

**Task 5 was completed successfully.**
