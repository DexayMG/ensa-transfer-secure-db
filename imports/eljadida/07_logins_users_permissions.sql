/* =====================================================================
   ENSA El Jadida - 07: exchange logins, users, least-privilege permissions
   The documentation created these in the SSMS dialogs
   ===================================================================== */
USE master;
GO
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = N'Login_Echange_Tanger')
    CREATE LOGIN Login_Echange_Tanger
        WITH PASSWORD = N'<PASSWORD_LOGIN_ECHANGE_TANGER>',
             CHECK_POLICY = OFF,            -- lab only
             DEFAULT_DATABASE = DB_ENSA_ElJadida;
GO
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = N'Login_Echange_Berrechid')
    CREATE LOGIN Login_Echange_Berrechid
        WITH PASSWORD = N'<PASSWORD_LOGIN_ECHANGE_BERRECHID>',
             CHECK_POLICY = OFF,            -- lab only
             DEFAULT_DATABASE = DB_ENSA_ElJadida;
GO

USE DB_ENSA_ElJadida;
GO
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'User_Echange_Tanger')
    CREATE USER User_Echange_Tanger FOR LOGIN Login_Echange_Tanger;
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'User_Echange_Berrechid')
    CREATE USER User_Echange_Berrechid FOR LOGIN Login_Echange_Berrechid;
GO

GRANT SELECT, INSERT, UPDATE ON dbo.DEMANDE_TRANSFERT TO User_Echange_Tanger;
GRANT SELECT, INSERT         ON dbo.DEMANDE_TRANSFERT TO User_Echange_Berrechid;
GO

-- Check
SELECT dp.name AS UserName, p.permission_name, p.state_desc,
       OBJECT_NAME(p.major_id) AS ObjectName
FROM sys.database_permissions AS p
JOIN sys.database_principals  AS dp ON dp.principal_id = p.grantee_principal_id
WHERE dp.name LIKE N'User_Echange_%';
GO
