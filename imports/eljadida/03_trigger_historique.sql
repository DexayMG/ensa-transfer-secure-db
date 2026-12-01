/* =====================================================================
   ENSA El Jadida - 03: history trigger (integrity / traceability)
   Logs every status change of DEMANDE_TRANSFERT into HISTORIQUE_DEMANDE.
   Source: documentation step 4.
   ===================================================================== */
USE DB_ENSA_ElJadida;
GO

CREATE OR ALTER TRIGGER dbo.TRG_Historique_Demande
ON dbo.DEMANDE_TRANSFERT
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Statut)
    BEGIN
        INSERT INTO dbo.HISTORIQUE_DEMANDE
            (IdDemande, AncienStatut, NouveauStatut, ModifiePar)
        SELECT i.IdDemande, d.Statut, i.Statut, ORIGINAL_LOGIN()
        FROM inserted AS i
        INNER JOIN deleted AS d ON d.IdDemande = i.IdDemande
        WHERE ISNULL(i.Statut,'') <> ISNULL(d.Statut,'');
    END
END;
GO

/* ---- Test (commented out so re-running the file does not change data) ----
UPDATE dbo.DEMANDE_TRANSFERT
SET Statut = 'Transmise'
WHERE IdDemande = 1;
GO
SELECT * FROM dbo.HISTORIQUE_DEMANDE;
GO
*/
