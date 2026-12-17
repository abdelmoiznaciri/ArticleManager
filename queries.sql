--CREATION DE LA DATABASE
CREATE DATABASE IF NOT EXISTS articlemanager CHARACTER SET utf8mb4;

--SELECTION DE LA DATABASE
USE articlemanager;

--CREATION DES TABLES

CREATE TABLE categorie (
    id int AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100) NOT null UNIQUE,
    description text
);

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

--INSERTION DES VALEURS DANS LES TABLES

INSERT INTO categorie (nom, description)
VALUES
('Informatique', 'Produits informatiques'),
('Gaming', 'Accessoires gaming'),
('Téléphones', 'Smartphones'),
('Accessoires', 'Accessoires divers'),
('Mobilier', 'Mobilier de bureau');

INSERT INTO article
(reference, nom, description, prix_unitaire, quantité_en_stock, date_de_creation, categorie_id)
VALUES
('ART001', 'Ordinateur portable', 'PC portable professionnel', 7500, 10, CURRENT_DATE(), 1),
('ART002', 'Souris', 'Souris sans fil', 150, 25, CURRENT_DATE(), 1),
('ART003', 'Clavier', 'Clavier mecanique', 450, 0, CURRENT_DATE(), 1),
('ART004', 'Ecran', 'Ecran Full HD 24 pouces', 1800, 8, CURRENT_DATE(), 1),
('ART005', 'Imprimante', 'Imprimante multifonction', 1200, 5, CURRENT_DATE(), 1),

('ART006', 'Manette', 'Manette sans fil', 350, 15, CURRENT_DATE(), 2),
('ART007', 'Casque Gaming', 'Casque avec microphone', 600, 0, CURRENT_DATE(), 2),
('ART008', 'Tapis Gaming', 'Tapis de souris XXL', 120, 30, CURRENT_DATE(), 2),
('ART009', 'Chaise Gaming', 'Chaise ergonomique', 2200, 5, CURRENT_DATE(), 2),
('ART010', 'Webcam', 'Webcam Full HD', 400, 12, CURRENT_DATE(), 2),

('ART011', 'iPhone 15', 'Smartphone Apple', 8500, 4, CURRENT_DATE(), 3),
('ART012', 'Samsung Galaxy', 'Smartphone Samsung', 6200, 7, CURRENT_DATE(), 3),
('ART013', 'Redmi Note', 'Smartphone Xiaomi', 2400, 12, CURRENT_DATE(), 3),
('ART014', 'Chargeur USB-C', 'Chargeur rapide', 180, 0, CURRENT_DATE(), 3),
('ART015', 'Protection ecran', 'Verre trempe', 50, 40, CURRENT_DATE(), 3),

('ART016', 'Cable HDMI', 'Cable HDMI 2 metres', 80, 40, CURRENT_DATE(), 4),
('ART017', 'Cle USB', 'Cle USB 64 Go', 100, 20, CURRENT_DATE(), 4),
('ART018', 'Disque dur', 'Disque dur externe 1 To', 750, 6, CURRENT_DATE(), 4),
('ART019', 'Hub USB', 'Hub USB 4 ports', 130, 0, CURRENT_DATE(), 4),
('ART020', 'Onduleur', 'Onduleur informatique', 900, 3, CURRENT_DATE(), 4);

--  GESTION (CRUD) --

--Ajouter une nouvelle catégorie.--
INSERT INTO categorie (nom, description) VALUES ('Impression', 'Imprimantes, scanners et cartouches');

--Consulter les informations d'une catégorie par son identifiant.-- 
SELECT * FROM categorie WHERE id = 6

--Modifier le nom et la description d'une catégorie.--
UPDATE categorie set nom = 'Composants', description = 'Processeurs, cartes graphiques et mémoire RAM' where id = 2

--Supprimer une catégorie ne contenant aucun article.--
DELETE FROM categorie WHERE id = 5

--  GESTION (CRUD) --

--Ajouter un nouvel article en l'associant à une catégorie existante.--
INSERT INTO article
(reference, nom, description, prix_unitaire, quantité_en_stock, date_de_creation, categorie_id)
VALUES
('ART021', 'Ordinateur bureau', 'PC bureau professionnel', 8800, 15, CURDATE(), 1);

--Consulter les informations d'un article par son identifiant.-- 
SELECT * FROM article WHERE id = 21

--Modifier les informations, le prix, la quantité ou la catégorie d'un article.--
UPDATE article SET nom = 'Clavier gamer', description = 'Clavier avec neon', prix_unitaire = 500, quantité_en_stock = 20, date_de_creation = CURRENT_DATE(), categorie_id = 2 WHERE id = 3;

--Supprimer un article à partir de son identifiant.--
DELETE FROM article WHERE id = 21

--Requêtes de consultation des données--
