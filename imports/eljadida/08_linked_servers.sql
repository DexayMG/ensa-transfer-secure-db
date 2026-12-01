/* =====================================================================
   ENSA El Jadida - 08: linked servers to Tanger, Central and Berrechid
   The documentation used the SSMS dialogs; this is a scripted equivalent. 
   To verify with Nail.
   Linked server names (as used in the other scripts):
       ENSA-TANGER, ENSA-CENTRALE, ENSA-BERRECHID
   Replace every <PLACEHOLDER>. Do NOT commit real passwords.

   TLS: Encrypt=Yes with certificate VALIDATION (TrustServerCertificate=No).
   The target server's .cer must be in LocalMachine\Root on this machine
   (Berrechid's was imported with Import-Certificate) and the data source
   name must match the certificate name (e.g. CN=ensa-berrechid).
   Lab shortcut, if a certificate is not ready:
       TrustServerCertificate=Yes  (encrypts, but does not verify identity)
   ===================================================================== */
USE master;
GO

-- ===== ENSA TANGER =====
IF EXISTS (SELECT 1 FROM sys.servers WHERE name = N'ENSA-TANGER')
    EXEC master.dbo.sp_dropserver @server = N'ENSA-TANGER', @droplogins = 'droplogins';
GO
EXEC master.dbo.sp_addlinkedserver
    @server = N'ENSA-TANGER', @srvproduct = N'',
    @provider = N'MSOLEDBSQL',
    @datasrc  = N'ensa-tanger,1433',
    @provstr  = N'Encrypt=Yes;TrustServerCertificate=No';
GO
EXEC master.dbo.sp_addlinkedsrvlogin
    @rmtsrvname = N'ENSA-TANGER', @useself = N'False', @locallogin = NULL,
    @rmtuser = N'Login_Echange_ElJadida',
    @rmtpassword = N'<PASSWORD_ELJADIDA_ON_TANGER>';
GO
EXEC master.dbo.sp_testlinkedserver N'ENSA-TANGER';
GO

-- ===== ENSA CENTRALE =====
IF EXISTS (SELECT 1 FROM sys.servers WHERE name = N'ENSA-CENTRALE')
    EXEC master.dbo.sp_dropserver @server = N'ENSA-CENTRALE', @droplogins = 'droplogins';
GO
EXEC master.dbo.sp_addlinkedserver
    @server = N'ENSA-CENTRALE', @srvproduct = N'',
    @provider = N'MSOLEDBSQL',
    @datasrc  = N'<CENTRALE_HOST_OR_IP>,1433',
    @provstr  = N'Encrypt=Yes;TrustServerCertificate=No';
GO
EXEC master.dbo.sp_addlinkedsrvlogin
    @rmtsrvname = N'ENSA-CENTRALE', @useself = N'False', @locallogin = NULL,
    @rmtuser = N'<LOGIN_ON_CENTRALE_FOR_ELJADIDA>',
    @rmtpassword = N'<PASSWORD_CENTRALE>';
GO
EXEC master.dbo.sp_testlinkedserver N'ENSA-CENTRALE';
GO

-- ===== ENSA BERRECHID (cert imported, encryption mandatory) =====
IF EXISTS (SELECT 1 FROM sys.servers WHERE name = N'ENSA-BERRECHID')
    EXEC master.dbo.sp_dropserver @server = N'ENSA-BERRECHID', @droplogins = 'droplogins';
GO
EXEC master.dbo.sp_addlinkedserver
    @server = N'ENSA-BERRECHID', @srvproduct = N'',
    @provider = N'MSOLEDBSQL',
    @datasrc  = N'ensa-berrechid,1433',
    @provstr  = N'Encrypt=Yes;TrustServerCertificate=No';
GO
EXEC master.dbo.sp_addlinkedsrvlogin
    @rmtsrvname = N'ENSA-BERRECHID', @useself = N'False', @locallogin = NULL,
    @rmtuser = N'Login_Echange_ElJadida',
    @rmtpassword = N'<PASSWORD_ELJADIDA_ON_BERRECHID>';
GO
EXEC master.dbo.sp_testlinkedserver N'ENSA-BERRECHID';
GO
