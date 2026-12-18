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

--La valeur du stock (prix × stock) par catégorie.