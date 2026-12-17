

DROP TABLE IF EXISTS Fournisseur_Plante;
DROP TABLE IF EXISTS Commande_Plante;
DROP TABLE IF EXISTS Commande;
DROP TABLE IF EXISTS Client;
DROP TABLE IF EXISTS Plante;
DROP TABLE IF EXISTS Fournisseur;
DROP TABLE IF EXISTS Catégorie;


CREATE TABLE Catégorie(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) NOT NULL UNIQUE
);

CREATE TABLE Plante(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) UNIQUE NOT NULL,
    prix_vente DECIMAL(10,2) NOT NULL CHECK(prix_vente > 0) ,
    stock INT NOT NULL DEFAULT 0  ,
    seuil_alerte INT NOT NULL DEFAULT 5 ,
      Catégoried INT,
     FOREIGN KEY (Catégoried) REFERENCES Catégorie(id) 
);


CREATE TABLE Fournisseur(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephon VARCHAR(10) NOT NULL CHECK(CHAR_LENGTH(telephon)=10)
);


CREATE TABLE Client(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL ,
    ville VARCHAR(100) NOT NULL,
    telephon VARCHAR(10) NOT NULL ,
    email varchar(150) UNIQUE
);



CREATE TABLE Commande(
    id INT PRIMARY KEY AUTO_INCREMENT,
    date_commande  Date ,
   statut VARCHAR(20) DEFAULT "En-attente",
   clientd INT , 
    FOREIGN KEY (clientd) REFERENCES Client(id)  
);


CREATE TABLE Commande_Plante(
 Commande_id INT NOT NULL,
 plante_id INT NOT NULL,
    quantité DECIMAL(8,2) NOT NULL CHECK(quantité>0) ,
    prix_unitaire DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (planted,Commanded),
    FOREIGN KEY (planted) REFERENCES Plante(id),
    FOREIGN KEY (Commanded) REFERENCES Commande(id)

    
);


CREATE TABLE Fournisseur_Plante(
   plante_id INT,
     Fournis_id INT,
    prix_achat DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (planted,Fournisd),
    FOREIGN KEY (planted) REFERENCES Plante(id),
    FOREIGN KEY (Fournisd) REFERENCES Fournisseur(id));


