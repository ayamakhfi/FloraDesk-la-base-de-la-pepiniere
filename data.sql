

INSERT INTO  Categorie(nom)
VALUES 
('Aromatique'),
('Plante d`intérieur'),
('Arbre fruitier'),
('Plante ornementale'),
('Succulente');


INSERT INTO Plante(nom,prix_vente,stock,seuil_alerte,Categoried)
VALUES 
('Menthe Verte',15,46,5,1),
 ('Menthe Poivrée',35,7,10,1),
 ('Monstera Deliciosa',69.5,30,5,2),
 ('Ficus Elastica',122,44,5,2),
 ('Ficus Benjamina',182,35,5,2),
 ('Citronnier Quatre Saisons',338.5,16,5,3),
 ('Oranger Valencia',190,52,5,3),
 ('Kumquat Nagami',203,30,5,3),
 ('Pamplemoussier Rose',392,65,5,3),
 ('Lavande Officinale',80,44,5,4),
 ('Lavande Papillon',125,15,5,4),
 ('Jasmin Blanc',165.5,4,5,4),
 ('Aloe Vera',92,63,5,5),
 ('Arbre de Jade',35.5,20,5,5),
 ('Agave Américaine',38,15,5,5);


 INSERT INTO Fournisseur(nom,ville,telephon)
 VALUES ('Mohammed','Rabat','0650223310'),
 ('Mahdi','El jadida','0788994569'),
 ('Ikram','Safi','0666331542'),
 ('Ihssane','Safi','0695863541'),
 ('Aymen','Casablanca','0688741380');


 INSERT INTO Client(nom,ville,telephon,email)
 VALUES 
 ('Aya','Safi','0680029246','aya.makf233@gmail.com'),
 ('Kawter','Agadir','0622589664','kater.abc895@gmail.com'),
 ('Iyad','Safi','0680029246','iyad.fgh583@gmail.com'),
 ('Ilyas','fes','0678956214','ilyasboss12@gmail.com'),
 ('ghita','salé','0785991122','ghitanoor200@gmail.com'),
 ('Oussama','Rabat','0788126246','oussama.chm233@gmail.com'),
 ('Youness','Casablanca','0738128243','younesshjk125@gmail.com'),
 ('Bouchra','Safi','0688125276','bouchra.rami978@gmail.com');





 INSERT INTO Commande (date_commande,statut,clientd)
 VALUES 
 ('2026-10-04','En-attente',1),
 ('2026-10-23','Validé',2),
 ('2026-10-25','Annulé',3),
 ('2026-10-25','Validé',2),
 ('2026-11-02','Validé',4),
 ('2026-11-11','En-attente',6),
 ('2026-11-15','En-attente',8),
 ('2026-11-27','Validé',7),
 ('2026-12-01','En-attente',8),
 ('2026-12-11','Annulé',5);




 


 INSERT INTO Commande_Plante ( Commanded,planted,quantite,prix_unitaire)
 VALUES
 (2, 1, 5, 15),
 (3, 5, 6, 182),
 (1, 10, 2, 80),
 (1, 4, 1, 122),
 (5, 13, 1, 92),
 (6, 14, 3, 35.5),
 (3, 11, 11, 125),
 (7, 10, 2, 80),
 (1, 9, 20, 203),
 (9, 13, 9, 92);

 INSERT INTO Fournisseur_Plante(planted,Fournisd,prix_achat)
 VALUES
 (1, 1, 200),
 (1, 2, 50),
 (8, 3, 220),
 (10, 5, 175),
 (12, 5, 100);







