/* =====================================================================
   ENSA El Jadida - 09: transmit the transfer request to ENSA Tanger
   Source: documentation step 8. Needs 08_linked_servers.sql.
   Tanger's DEMANDES_RECUES must have exactly these columns:
     IdDemandeOrigine, ENSA_Origine, ENSA_Destination, CNE, Nom, Prenom,
     Filiere, AnneeEtude, Motif, DateDemande, Statut
   ===================================================================== */
USE DB_ENSA_ElJadida;
GO

-- 1. Check the source request before sending
SELECT d.IdDemande, e.CNE, e.Nom, e.Prenom,
       d.ENSA_Origine, d.ENSA_Destination, d.Statut
FROM dbo.DEMANDE_TRANSFERT AS d
JOIN dbo.ETUDIANT AS e ON e.IdEtudiant = d.IdEtudiant
WHERE d.IdDemande = 1;
GO

-- 2. Insert into Tanger (skipped if the request was already sent)
--    COLLATE is needed because the two servers may use different collations
--    (seen in the screenshot of the original run).
INSERT INTO [ENSA-TANGER].[DB_ENSA_Tanger].dbo.DEMANDES_RECUES
(
    IdDemandeOrigine, ENSA_Origine, ENSA_Destination,
    CNE, Nom, Prenom, Filiere, AnneeEtude,
    Motif, DateDemande, Statut
)
SELECT
    d.IdDemande, d.ENSA_Origine, d.ENSA_Destination,
    e.CNE, e.Nom, e.Prenom, e.Filiere, e.AnneeEtude,
    d.Motif, d.DateDemande, 'Transmise'
FROM DB_ENSA_ElJadida.dbo.DEMANDE_TRANSFERT AS d
JOIN DB_ENSA_ElJadida.dbo.ETUDIANT AS e
    ON e.IdEtudiant = d.IdEtudiant
WHERE d.IdDemande = 1
  AND d.ENSA_Destination = 'ENSA Tanger'
  AND NOT EXISTS (
        SELECT 1
        FROM [ENSA-TANGER].[DB_ENSA_Tanger].dbo.DEMANDES_RECUES AS r
        WHERE r.IdDemandeOrigine = d.IdDemande
          AND r.ENSA_Origine COLLATE SQL_Latin1_General_CP1_CI_AS = d.ENSA_Origine
  );
GO

-- 3. Mark the request as sent locally (the trigger logs the change)
UPDATE DB_ENSA_ElJadida.dbo.DEMANDE_TRANSFERT
SET Statut = 'Transmise'
WHERE IdDemande = 1;
GO

-- 4. Check
SELECT * FROM [ENSA-TANGER].[DB_ENSA_Tanger].[dbo].[DEMANDES_RECUES];
SELECT * FROM dbo.HISTORIQUE_DEMANDE;
GO
