CREATE FUNCTION dbo.fn_FiltrerDemandes(@IdEtudiant INT) 
RETURNS TABLE 
WITH SCHEMABINDING 
AS 
RETURN ( 
    SELECT 1 AS resultat 
    WHERE @IdEtudiant = TRY_CONVERT(INT, SESSION_CONTEXT(N'IdEtudiant')) 
); 
GO 

CREATE SECURITY POLICY dbo.Policy_Demandes_Etudiant
ADD FILTER PREDICATE dbo.fn_FiltrerDemandes(IdEtudiant) ON dbo.DEMANDE_TRANSFERT 
WITH (STATE = ON);  
GO 

-- Test pédagogique dans une session dédiée 
EXEC sys.sp_set_session_context @key=N'IdEtudiant', @value=1; 
SELECT * FROM dbo.DEMANDE_TRANSFERT;