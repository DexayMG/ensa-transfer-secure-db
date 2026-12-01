/* =====================================================================
   ENSA El Jadida - 01: database and tables
   Source: Nail's documentation, step 2. Safe to re-run.
   Tables: ETUDIANT, DEMANDE_TRANSFERT, HISTORIQUE_DEMANDE
   ===================================================================== */
USE master;
GO
IF DB_ID(N'DB_ENSA_ElJadida') IS NULL
    CREATE DATABASE DB_ENSA_ElJadida;
GO
USE DB_ENSA_ElJadida;
GO

IF OBJECT_ID(N'dbo.ETUDIANT') IS NULL
CREATE TABLE dbo.ETUDIANT (
    IdEtudiant INT IDENTITY(1,1) PRIMARY KEY,
    CNE        VARCHAR(20)  NOT NULL UNIQUE,
    Nom        VARCHAR(50)  NOT NULL,
    Prenom     VARCHAR(50)  NOT NULL,
    Email      VARCHAR(100) NULL,
    Filiere    VARCHAR(50)  NULL,
    AnneeEtude INT NOT NULL
        CHECK (AnneeEtude BETWEEN 1 AND 5)
);
GO

IF OBJECT_ID(N'dbo.DEMANDE_TRANSFERT') IS NULL
CREATE TABLE dbo.DEMANDE_TRANSFERT (
    IdDemande        INT IDENTITY(1,1) PRIMARY KEY,
    IdEtudiant       INT NOT NULL,
    ENSA_Origine     VARCHAR(50) NOT NULL,
    ENSA_Destination VARCHAR(50) NOT NULL,
    Motif            VARCHAR(500) NULL,
    DateDemande      DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Statut           VARCHAR(30) NOT NULL DEFAULT 'En attente',
    CONSTRAINT FK_Demande_Etudiant FOREIGN KEY (IdEtudiant)
        REFERENCES dbo.ETUDIANT(IdEtudiant),
    CONSTRAINT CK_Statut CHECK (Statut IN
        ('En attente','Transmise','En cours','Acceptee','Refusee','Cloturee')),
    CONSTRAINT CK_Origine_Destination
        CHECK (ENSA_Origine <> ENSA_Destination)
);
GO

IF OBJECT_ID(N'dbo.HISTORIQUE_DEMANDE') IS NULL
CREATE TABLE dbo.HISTORIQUE_DEMANDE (
    IdHistorique     INT IDENTITY(1,1) PRIMARY KEY,
    IdDemande        INT NOT NULL,
    AncienStatut     VARCHAR(30) NULL,
    NouveauStatut    VARCHAR(30) NOT NULL,
    DateModification DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    ModifiePar       SYSNAME NOT NULL DEFAULT ORIGINAL_LOGIN(),
    CONSTRAINT FK_Historique_Demande FOREIGN KEY (IdDemande)
        REFERENCES dbo.DEMANDE_TRANSFERT(IdDemande)
);
GO
