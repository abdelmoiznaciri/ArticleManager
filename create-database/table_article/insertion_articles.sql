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