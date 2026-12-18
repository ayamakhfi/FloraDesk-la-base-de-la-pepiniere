# FloraDesk-la base de la pépinière:
   FloraDesk est une application de gestion de pépinière qui permet de gérer les plantes, les catégories, les fournisseurs, les clients et les commandes.
   L'objectif de ce projet est de concevoir et de mettre en place une base de données relationnelle avec MySQL, afin de centraliser les données et de faciliter leur gestion


   ## Objectifs du projet

- Organiser les données dans une base de données relationnelle.

- Gérer les plantes et leurs catégories.

- Gérer les fournisseurs et les prix d'achat.

- Gérer les clients et leurs commandes.

- Suivre les stocks et les alertes.

- Calculer les montants des commandes et les statistiques commerciales.

- Garantir la cohérence des données grâce aux contraintes SQL.

  ## Modèle des tables:
   La base de données est composée de 7 tables:

  - **categorie**: categoried(pk), nom (unique).
  - **plante**: planted(pk); nom , prix-vente , stock , seuil-alerte.
  - **founisseur**: Fournisd(pk) ; nom , ville , téléphone.
  - **commande**: commanded(pk) ; date , statut .
  - **client**:clientd(pk); nom , ville , téléphone , email(unique)
  - **plante-fournisseur**: palnted (PK,FK1) , Fournisd (PK,FK2); prix-achats.
  - **commande-plante**: palnted (PK,FK1) , commanded (PK,FK2); quantité , prix-unitaire.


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


    ## Technologies utilisées

- MySQL 8.4 : système de gestion de base de données relationnelle.

- Docker : création et gestion des conteneurs.

- Docker Compose : configuration et lancement des services.

- phpMyAdmin : interface graphique pour gérer la base de données.

- SQL : création des tables, insertion et manipulation des données.

- Git et GitHub : gestion de versions et hébergement du projet.

## Installation et lancement
### Prérequis

- Docker Desktop installé.
- Git installé.

 ### Cloner le projet
 - git clone URL_DU_DEPOT

 ### Démarrer les conteneurs
 - docker compose up -d
 ### Voir l'état
 - docker compose ps
 ### Lancer un ou plusieurs scripts, dans l'ordre
 Exécuter les scripts dans l'ordre : d'abord schema.sql, puis data.sql.
 - docker compose exec db run-sql schema.sql data.sql
 ### Ouvrir la console MySQL
 - docker compose exec db sql
 ### Lancer une seule requête
 - 	docker compose exec db sql -e "SHOW TABLES;"
 ### Vider la base
 - docker compose exec db reset-db
 Attention : les données existantes seront supprimées.
 ### Arrêter (les données restent)
 - docker compose down