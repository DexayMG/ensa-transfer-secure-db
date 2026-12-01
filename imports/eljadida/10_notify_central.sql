/* =====================================================================
   ENSA El Jadida - 10: send the exchange event to the Central server
   Source: documentation ("On envoie les operations a ENSA Centrale").
   Needs 08_linked_servers.sql and the table SUIVI_ECHANGES on Central.
   ===================================================================== */
INSERT INTO [ENSA-CENTRALE].[DB_ENSA_Centrale].dbo.SUIVI_ECHANGES
    (ENSA_Origine, ENSA_Destination, IdDemande, TypeEchange, StatutEchange)
VALUES
    ('ENSA El Jadida', 'ENSA Tanger', 1, 'Transmission', 'Reçue');
GO
