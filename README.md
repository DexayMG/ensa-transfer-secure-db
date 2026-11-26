# Secure Distributed Database: Student Transfer Requests between ENSA

Educational prototype (fictional data): SQL Server Linked Servers between ENSA sites,
with access control, confidentiality, integrity/audit and supervision.

## My part: ENSA Tanger (Student 1, access control)
`DB_ENSA_Tanger`: tables, logins/users/roles, GRANT/DENY, Row-Level Security,
stored procedures, access tests. Scripts in `tanger/`, run in numeric order.

## Run
See `docs/SETUP_WINDOWS.md`. Optional Docker setup: `docker/README.md`.

## Team
| Member | Part | Folder |
|--------|------|--------|
| (me) | Tanger: access control | `tanger/` |
| (name) | Berrechid: confidentiality | `imports/berrechid/` |
| (name) | El Jadida: integrity & audit | `imports/eljadida/` |
| (name) | Central: Linked Servers | `imports/central/` |

## Limitations
Educational prototype, lab passwords, not production-ready.
