/* =====================================================================
   ENSA El Jadida - 02: demo data (fictional)
   Source: documentation step 3. Guarded so it can be re-run safely.
   ===================================================================== */
USE DB_ENSA_ElJadida;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.ETUDIANT)
INSERT INTO dbo.ETUDIANT
    (CNE, Nom, Prenom, Email, Filiere, AnneeEtude)
VALUES
    ('CNE001','Ahmed','Amine','ahmed@example.com','CCN',3),
    ('CNE002','Sara','Karim','sara@example.com','GI',2),
    ('CNE003','Youssef','Ali','youssef@example.com','CCN',4);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.DEMANDE_TRANSFERT)
INSERT INTO dbo.DEMANDE_TRANSFERT
    (IdEtudiant, ENSA_Origine, ENSA_Destination, Motif)
VALUES
    (1, 'ENSA El Jadida', 'ENSA Tanger',
     'Demande de transfert pour raisons personnelles');
GO

SELECT * FROM dbo.ETUDIANT;
SELECT * FROM dbo.DEMANDE_TRANSFERT;
GO
