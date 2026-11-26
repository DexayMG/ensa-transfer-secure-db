USE DB_ENSA_Tanger; 
GO

CREATE USER User_Admin_Casa FOR LOGIN Login_Admin_Casa;
CREATE USER User_Responsable_Casa FOR LOGIN Login_Responsable_Casa; 
CREATE USER User_Etudiant_Casa FOR LOGIN Login_Etudiant_Casa;
CREATE USER User_Auditeur_Casa FOR LOGIN Login_Auditeur_Casa;
GO

CREATE ROLE Role_Admin_ENSA;
CREATE ROLE Role_Responsable;
CREATE ROLE Role_Etudiant;
CREATE ROLE Role_Auditeur; 
GO

ALTER ROLE Role_Admin_ENSA ADD MEMBER User_Admin_Casa;
ALTER ROLE Role_Responsable ADD MEMBER User_Responsable_Casa;
ALTER ROLE Role_Etudiant ADD MEMBER User_Etudiant_Casa;
ALTER ROLE Role_Auditeur ADD MEMBER User_Auditeur_Casa; 
GO