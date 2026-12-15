CREATE DATABASE IF NOT EXISTS articlemanager CHARACTER SET utf8mb4;

USE articlemanager;

CREATE TABLE categorie (
    id int AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100) NOT null UNIQUE,
    description text
);

CREATE TABLE article (
    id int AUTO_INCREMENT PRIMARY KEY,
    reference varchar(50) NOT null UNIQUE,
    nom varchar(100) NOT null,
    description text NOT null,
    prix_unitaire int unsigned NOT null CHECK (prix_unitaire > 0),
    quantité_en_stock int unsigned NOT null,
    date_de_creation date NOT null,
    categorie varchar(100) NOT null,
    FOREIGN KEY (categorie) REFERENCES categorie(nom)
);

INSERT INTO categorie (nom, description)
VALUES
('Informatique', 'Produits informatiques'),
('Gaming', 'Accessoires gaming'),
('Téléphones', 'Smartphones'),
('Accessoires', 'Accessoires divers'),
('Mobilier', 'Mobilier de bureau');

INSERT INTO article
(reference, nom, description, prix_unitaire, quantité_en_stock, date_de_creation, categorie)
VALUES
('ART001', 'Ordinateur portable', 'PC portable professionnel', 7500, 10, CURDATE(), 'Informatique'),
('ART002', 'Souris', 'Souris sans fil', 150, 25, CURDATE(), 'Informatique'),
('ART003', 'Clavier', 'Clavier mecanique', 450, 0, CURDATE(), 'Informatique'),
('ART004', 'Ecran', 'Ecran Full HD 24 pouces', 1800, 8, CURDATE(), 'Informatique'),
('ART005', 'Imprimante', 'Imprimante multifonction', 1200, 5, CURDATE(), 'Informatique'),

('ART006', 'Manette', 'Manette sans fil', 350, 15, CURDATE(), 'Gaming'),
('ART007', 'Casque Gaming', 'Casque avec microphone', 600, 0, CURDATE(), 'Gaming'),
('ART008', 'Tapis Gaming', 'Tapis de souris XXL', 120, 30, CURDATE(), 'Gaming'),
('ART009', 'Chaise Gaming', 'Chaise ergonomique', 2200, 5, CURDATE(), 'Gaming'),
('ART010', 'Webcam', 'Webcam Full HD', 400, 12, CURDATE(), 'Gaming'),

('ART011', 'iPhone 15', 'Smartphone Apple', 8500, 4, CURDATE(), 'Téléphones'),
('ART012', 'Samsung Galaxy', 'Smartphone Samsung', 6200, 7, CURDATE(), 'Téléphones'),
('ART013', 'Redmi Note', 'Smartphone Xiaomi', 2400, 12, CURDATE(), 'Téléphones'),
('ART014', 'Chargeur USB-C', 'Chargeur rapide', 180, 0, CURDATE(), 'Téléphones'),
('ART015', 'Protection ecran', 'Verre trempe', 50, 40, CURDATE(), 'Téléphones'),

('ART016', 'Cable HDMI', 'Cable HDMI 2 metres', 80, 40, CURDATE(), 'Accessoires'),
('ART017', 'Cle USB', 'Cle USB 64 Go', 100, 20, CURDATE(), 'Accessoires'),
('ART018', 'Disque dur', 'Disque dur externe 1 To', 750, 6, CURDATE(), 'Accessoires'),
('ART019', 'Hub USB', 'Hub USB 4 ports', 130, 0, CURDATE(), 'Accessoires'),
('ART020', 'Onduleur', 'Onduleur informatique', 900, 3, CURDATE(), 'Accessoires');

