# ENSA El Jadida: imported work

Author: Nail (Student 3, integrity & audit). Source: `ENSA_ElJadida_steps.pdf`.
Scripts are numbered; run them in order (each is re-runnable unless noted).

| # | Script | What it does |
|---|--------|--------------|
| 01 | `01_create_db_tables.sql` | DB_ENSA_ElJadida + ETUDIANT, DEMANDE_TRANSFERT, HISTORIQUE_DEMANDE |
| 02 | `02_demo_data.sql` | 3 fictional students + 1 demo request |
| 03 | `03_trigger_historique.sql` | Trigger logging every status change |
| 04 | `04_audit.sql` | Server audit + database audit specification |
| 05 | `05_audit_read_events.sql` | Generate and read audit events |
| 06 | `06_backup_verify.sql` | Backup, VERIFYONLY, FILELISTONLY |
| 07 | `07_logins_users_permissions.sql` | Exchange logins/users, least privilege (reconstructed) |
| 08 | `08_linked_servers.sql` | Linked servers Tanger / Centrale / Berrechid with TLS (reconstructed) |
| 09 | `09_transmission_tanger.sql` | Send the request to Tanger |
| 10 | `10_notify_central.sql` | Log the exchange on the Central server |

## Prerequisites
- Folders `C:\Audit_ENSA_ElJadida\` (before 04) and `C:\ENSA\Backup\` (before 06).
- Tanger's `DEMANDES_RECUES` table and Central's `SUIVI_ECHANGES` table must exist.

## Things to verify with Nail
- 07 and 08 were done in SSMS dialogs, so they are rebuilt from screenshots.
  Ask him to confirm them with *Script > Script Action to New Query Window*.
- All passwords and some host names are `<PLACEHOLDERS>`: fill in locally, never commit.

## Evidence
Put the PDF and screenshots in `docs/` only after hiding personal details
(email address, machine name, IPs).
