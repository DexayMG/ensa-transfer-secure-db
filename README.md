# Secure Distributed Database: Student Transfer Requests between ENSA

Educational prototype (fictional data): SQL Server Linked Servers between ENSA sites,
with access control, confidentiality, integrity/audit and supervision.

## My part: ENSA Tanger
`DB_ENSA_Tanger`: tables, logins/users/roles, GRANT/DENY, Row-Level Security,
stored procedures, access tests. Scripts in `tanger/`, run in numeric order.

## Run
See `docs/SETUP_WINDOWS.md`. Optional Docker setup: `docker/README.md`.

## Team
| Member | Part | Folder |
|--------|------|--------|
| Ahmed | Tanger: access control | `tanger/` |
| Hajar | Berrechid: confidentiality | `imports/berrechid/` |
| Nail | El Jadida: integrity & audit | `imports/eljadida/` |
| Assaad | Central: Linked Servers | `imports/central/` |

## Limitations
Educational prototype, lab passwords, not production-ready.
