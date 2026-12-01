/* =====================================================================
   ENSA El Jadida - 06: backup and verification
   Source: documentation step 7.
   PREREQUISITE: create the folder C:\ENSA\Backup first.
   ===================================================================== */
BACKUP DATABASE DB_ENSA_ElJadida
TO DISK = 'C:\ENSA\Backup\DB_ENSA_ElJadida.bak'
WITH INIT, CHECKSUM;
GO

RESTORE VERIFYONLY
FROM DISK = 'C:\ENSA\Backup\DB_ENSA_ElJadida.bak'
WITH CHECKSUM;
GO

RESTORE FILELISTONLY
FROM DISK = 'C:\ENSA\Backup\DB_ENSA_ElJadida.bak';
GO
