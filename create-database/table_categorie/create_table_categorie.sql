CREATE TABLE categorie (
    id int AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100) NOT null UNIQUE,
    description text
);