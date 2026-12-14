-- TABLE MOTOS
CREATE TABLE motos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque VARCHAR(50),
    modele VARCHAR(50)
);

-- TABLE LIVREURS
CREATE TABLE livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(20)
);

-- TABLE DEPOTS
CREATE TABLE depots (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255)
);

-- TABLE ZONES DE LIVRAISON
CREATE TABLE zones_livraison (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE tournees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    livreur_id INT NOT NULL,
    trajet_id INT NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL,
    carburant DECIMAL(12,2) NOT NULL,
    CHECK (date_fin > date_debut),
    FOREIGN KEY (moto_id)    REFERENCES motos(id),
    FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
    FOREIGN KEY (trajet_id)  REFERENCES trajets(id)
);


CREATE TABLE pannes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    motif VARCHAR(255),
    CHECK (date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES motos(id)
);

CREATE TABLE parametres_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,

    id_moto INT NOT NULL,

    versement_minimum DECIMAL(12,2) NOT NULL,

    taux_bas DECIMAL(5,2) NOT NULL DEFAULT 8.00,
    taux_haut DECIMAL(5,2) NOT NULL DEFAULT 25.00,

    date_application DATE NOT NULL,

    FOREIGN KEY (id_moto) REFERENCES motos(id),

    UNIQUE (id_moto, date_application),

    CHECK (versement_minimum >= 0),
    CHECK (taux_bas >= 0 AND taux_bas <= 100),
    CHECK (taux_haut >= 0 AND taux_haut <= 100)
);