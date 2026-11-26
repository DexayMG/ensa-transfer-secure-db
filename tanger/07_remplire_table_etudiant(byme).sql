INSERT INTO dbo.ETUDIANT (CNE, Nom, Prenom, Email, Filiere, AnneeEtude)
VALUES
('R130012345', 'El Amrani',  'Youssef',   'youssef.elamrani@etu.univ.ma',   'Informatique',          1),
('R130012346', 'Benali',     'Salma',     'salma.benali@etu.univ.ma',       'Informatique',          2),
('R130012347', 'Alaoui',     'Mehdi',     'mehdi.alaoui@etu.univ.ma',       'Génie Civil',           3),
('R130012348', 'Tazi',       'Imane',     'imane.tazi@etu.univ.ma',         'Génie Électrique',      2),
('R130012349', 'Fassi',      'Omar',      'omar.fassi@etu.univ.ma',         'Gestion',               1),
('R130012350', 'Idrissi',    'Khadija',   'khadija.idrissi@etu.univ.ma',    'Économie',              3),
('R130012351', 'Berrada',    'Anas',      'anas.berrada@etu.univ.ma',       'Informatique',          4),
('R130012352', 'Chraibi',    'Lina',      'lina.chraibi@etu.univ.ma',       'Génie Mécanique',       5),
('R130012353', 'Lahlou',     'Hamza',     'hamza.lahlou@etu.univ.ma',       'Réseaux et Télécoms',   3),
('R130012354', 'Bennani',    'Sara',      'sara.bennani@etu.univ.ma',       'Gestion',               2),
('R130012355', 'Saidi',      'Ayoub',     'ayoub.saidi@etu.univ.ma',        'Informatique',          5),
('R130012356', 'Zniber',     'Nadia',     'nadia.zniber@etu.univ.ma',       'Droit',                 1),
('R130012357', 'Kettani',    'Reda',      'reda.kettani@etu.univ.ma',       'Génie Civil',           4),
('R130012358', 'Mernissi',   'Hajar',     'hajar.mernissi@etu.univ.ma',     'Économie',              2),
('R130012359', 'Ouazzani',   'Zakaria',   'zakaria.ouazzani@etu.univ.ma',   'Réseaux et Télécoms',   1),
('R130012360', 'Haddad',     'Meryem',    'meryem.haddad@etu.univ.ma',      'Droit',                 4),
('R130012361', 'Naciri',     'Ilyas',     NULL,                             'Informatique',          3),
('R130012362', 'Sebti',      'Rania',     'rania.sebti@etu.univ.ma',        NULL,                    1),
('R130012363', 'Mansouri',   'Yassine',   NULL,                             NULL,                    2),
('R130012364', 'El Fassi',   'Oumaima',   'oumaima.elfassi@etu.univ.ma',    'Génie Électrique',      5);
GO

-- Vérification
SELECT * FROM dbo.ETUDIANT;
GO