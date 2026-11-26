-- Administrateur local 
GRANT SELECT, INSERT, UPDATE, DELETE 
ON dbo.ETUDIANT 
TO Role_Admin_ENSA;

GRANT SELECT, INSERT, UPDATE 
ON dbo.DEMANDE_TRANSFERT 
TO Role_Admin_ENSA;

GRANT SELECT, INSERT, UPDATE 
ON dbo.DEMANDES_RECUES 
TO Role_Admin_ENSA; 

GRANT SELECT, INSERT, UPDATE 
ON dbo.DECISION_TRANSFERT 
TO Role_Admin_ENSA;
GO

-- Responsable : consulter les demandes reçues et enregistrer une décision
GRANT SELECT 
ON dbo.DEMANDES_RECUES 
TO Role_Responsable; 

GRANT INSERT, SELECT 
ON dbo.DECISION_TRANSFERT 
TO Role_Responsable; 

DENY DELETE 
ON dbo.DEMANDES_RECUES 
TO Role_Responsable; 

DENY DELETE 
ON dbo.DECISION_TRANSFERT 
TO Role_Responsable;
GO

-- Étudiant : permissions minimales (RLS et procédures d'application à compléter) 
GRANT SELECT, INSERT 
ON dbo.DEMANDE_TRANSFERT 
TO Role_Etudiant;
GO

-- Auditeur : lecture seule 
GRANT SELECT 
ON dbo.ETUDIANT 
TO Role_Auditeur; 

GRANT SELECT 
ON dbo.DEMANDE_TRANSFERT 
TO Role_Auditeur;

GRANT SELECT 
ON dbo.HISTORIQUE_DEMANDE 
TO Role_Auditeur; 

GRANT SELECT 
ON dbo.DEMANDES_RECUES 
TO Role_Auditeur; 

GRANT SELECT 
ON dbo.DECISION_TRANSFERT 
TO Role_Auditeur; 
GO