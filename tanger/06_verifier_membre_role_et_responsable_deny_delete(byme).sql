-- Vérifier les membres des rôles 
SELECT r.name AS RoleName, m.name AS UserName 
FROM sys.database_role_members drm 
JOIN sys.database_principals r 
ON drm.role_principal_id=r.principal_id
JOIN sys.database_principals m 
ON drm.member_principal_id=m.principal_id; 
GO

-- Simuler le responsable et vérifier le refus de suppression 
EXECUTE AS LOGIN = 'Login_Responsable_Casa';
SELECT * FROM DB_ENSA_Tanger.dbo.DEMANDES_RECUES; 
DELETE FROM DB_ENSA_Tanger.dbo.DEMANDES_RECUES 
WHERE IdReception=1; 
REVERT; 
GO