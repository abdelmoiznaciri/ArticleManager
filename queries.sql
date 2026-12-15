create database if not exists articlemanager character set utf8mb4;

use articlemanager;

create table categorie (
    id int auto_increment primary key,
    nom varchar(100) not null unique,
    description text
);

create table article (
    id int auto_increment primary key,
    reference varchar(50) not null unique,
    nom varchar(100) not null,
    description text not null,
    prix_unitaire int unsigned not null check (prix_unitaire > 0),
    quantité_en_stock int unsigned not null,
    date_de_creation date not null,
    categorie varchar(100) not null,
    foreign key (categorie) references categorie(nom)
);

insert into categorie (nom, description)
values
('Informatique', 'Produits informatiques'),
('Gaming', 'Accessoires gaming'),
('Téléphones', 'Smartphones'),
('Accessoires', 'Accessoires divers'),
('Mobilier', 'Mobilier de bureau');