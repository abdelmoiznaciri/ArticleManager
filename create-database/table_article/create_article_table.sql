CREATE TABLE article (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    nom VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    prix_unitaire INT UNSIGNED NOT NULL CHECK (prix_unitaire > 0),
    quantité_en_stock INT UNSIGNED NOT NULL,
    date_de_creation DATE NOT NULL,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
);