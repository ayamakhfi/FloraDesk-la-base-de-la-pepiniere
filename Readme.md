# FloraDesk-la base de la pépinière:


  ## Modèle des tables:
   La base de données est composée de 7 tables:
    - **categorie**: categoried(pk), nom (unique).

    -**plante**: planted(pk); nom , prix-vente , stock , seuil-alerte.

    -**founisseur**: Fournisd(pk) ; nom , ville , téléphone.

    -**commande**: commanded(pk) ; date , statut .

    -**client**:clientd(pk); nom , ville , téléphone , email(unique)

    -**plante-fournisseur**: palnted (PK,FK1) , Fournisd (PK,FK2); prix-achats.
    
    -**commande-plante**: palnted (PK,FK1) , commanded (PK,FK2); quantité , prix-unitaire.


   ### Relations:
    -Catégorie-Plante:1-N.
    -FOURNISSEUR-Plante:N-N.
    -Client-Commande:1-N.
    -Commande-Plante:N-N.

  ### Normalisation
    Le modèle respecte les trois formes normales :
    -1FN:chaque colonne contient une seule valeur.
    -2FN:les attributs dépendent de toute la clé primaire composée dans les tables de liaison.
    -3FN:les attributs non-clés dépendent uniquement de la clé primaire.