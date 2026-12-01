--Test pédagogique dans une session dédiée
EXEC sys.sp_set_session_context @key=N'IdEtudiant', @value=2;
SELECT  FROM dbo.DEMANDE_TRANSFERT;