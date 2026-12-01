/* =====================================================================
   ENSA El Jadida - 05: generate and read audit events
   Source: documentation step 6. Needs 04_audit.sql first.
   NOTE: the UPDATE changes the demo request status to 'En cours'
   (and the trigger from 03 logs it in HISTORIQUE_DEMANDE).
   ===================================================================== */
USE DB_ENSA_ElJadida;
GO

-- Generate events
SELECT * FROM dbo.ETUDIANT;
UPDATE dbo.DEMANDE_TRANSFERT
SET Statut = 'En cours'
WHERE IdDemande = 1;
GO

-- Read the audit file
SELECT
    event_time, action_id, succeeded,
    server_principal_name, database_principal_name,
    database_name, schema_name, object_name,
    statement, client_ip
FROM sys.fn_get_audit_file(
    'C:\Audit_ENSA_ElJadida\*.sqlaudit', DEFAULT, DEFAULT
);
GO
