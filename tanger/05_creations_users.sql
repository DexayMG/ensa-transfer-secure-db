USE DB_ENSA_Tanger;
GO

CREATE USER User_Admin_Tanger FOR LOGIN Login_Admin_Tanger;
CREATE USER User_Responsable_Tanger FOR LOGIN Login_Responsable_Tanger;
CREATE USER User_Etudiant_Tanger FOR LOGIN Login_Etudiant_Tanger;
CREATE USER User_Auditeur_Tanger FOR LOGIN Login_Auditeur_Tanger;
GO

CREATE ROLE Role_Admin_ENSA;
CREATE ROLE Role_Responsable;
CREATE ROLE Role_Etudiant;
CREATE ROLE Role_Auditeur;
GO

ALTER ROLE Role_Admin_ENSA ADD MEMBER User_Admin_Tanger;
ALTER ROLE Role_Responsable ADD MEMBER User_Responsable_Tanger;
ALTER ROLE Role_Etudiant ADD MEMBER User_Etudiant_Tanger;
ALTER ROLE Role_Auditeur ADD MEMBER User_Auditeur_Tanger;
GO