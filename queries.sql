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
    prix_unitaire decimal(10,2) not null check(prix_unitaire > 0),
    quantité_en_stock int not null,
    date_de_creation date not null,
    categorie varchar(100) not null,
    foreign key (categorie) references categorie(nom)
);

