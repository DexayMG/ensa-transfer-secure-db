EXECUTE AS LOGIN = 'Login_Responsable_Tanger';
DELETE FROM DB_ENSA_Tanger.dbo.DEMANDES_RECUES
WHERE IdReception = 1; -- refusé
REVERT;