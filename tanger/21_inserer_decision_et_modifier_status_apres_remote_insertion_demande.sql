INSERT INTO dbo.DECISION_TRANSFERT
(IdReception, Decision, Commentaire)
VALUES (1, 'Acceptee', 'Dossier accepté après étude');
GO
UPDATE dbo.DEMANDES_RECUES
SET Statut='Acceptee'
WHERE IdReception=1;
GO