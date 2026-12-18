SELECT p.nom,c.nom
FROM Plante p
INNER JOIN Categorie c
On p.Categoried=c.id
ORDER BY p.nom ASC;

----les plantes en stock critique

SELECT nom,stock,seuil_alerte
FROM Plante
WHERE stock<=seuil_alerte;

--Le nombre de plantes par catégorie, catégories vides comprises

SELECT c.nom , COUNT(p.id) AS nombre
FROM Categorie c
LEFT JOIN Plante p
ON c.id=p.Categoried
GROUP BY c.id , c.nom;

--La valeur du stock (prix × stock) par catégorie

SELECT c.nom, SUM(p.prix_vente * p.stock) AS valeur
FROM Categorie c
INNER JOIN Plante p
ON c.id=p.Categoried
GROUP BY c.id , c.nom;

--Les plantes jamais commandées

SELECT p.nom FROM Plante p
LEFT JOIN Commande_Plante cp
ON p.id=cp.planted
WHERE cp.planted IS NULL;

--Les clients qui n'ont jamais commandé
SELECT cl.nom
FROM Client cl
LEFT JOIN Commande c
ON cl.id = c.clientd
WHERE c.id IS NULL;