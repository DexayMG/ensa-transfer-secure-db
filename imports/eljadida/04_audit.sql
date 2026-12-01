/* =====================================================================
   ENSA El Jadida - 04: SQL Server Audit
   Source: documentation step 5.
   PREREQUISITE: create the folder C:\Audit_ENSA_ElJadida\ first
   (SQL Server's service account needs write access to it).
   ===================================================================== */
USE master;
GO

IF NOT EXISTS (SELECT 1 FROM sys.server_audits WHERE name = N'Audit_ENSA_ElJadida')
    CREATE SERVER AUDIT Audit_ENSA_ElJadida
    TO FILE (FILEPATH = 'C:\Audit_ENSA_ElJadida\');
GO
ALTER SERVER AUDIT Audit_ENSA_ElJadida WITH (STATE = ON);
GO

USE DB_ENSA_ElJadida;
GO

IF NOT EXISTS (SELECT 1 FROM sys.database_audit_specifications
               WHERE name = N'AuditSpec_ENSA_ElJadida')
    CREATE DATABASE AUDIT SPECIFICATION AuditSpec_ENSA_ElJadida
    FOR SERVER AUDIT Audit_ENSA_ElJadida
    ADD (SELECT ON dbo.ETUDIANT BY public),
    ADD (INSERT ON dbo.ETUDIANT BY public),
    ADD (UPDATE ON dbo.ETUDIANT BY public),
    ADD (DELETE ON dbo.ETUDIANT BY public),
    ADD (SELECT ON dbo.DEMANDE_TRANSFERT BY public),
    ADD (INSERT ON dbo.DEMANDE_TRANSFERT BY public),
    ADD (UPDATE ON dbo.DEMANDE_TRANSFERT BY public),
    ADD (DELETE ON dbo.DEMANDE_TRANSFERT BY public)
    WITH (STATE = ON);
GO
