--Afficher tous les articles avec le nom de leur catégorie.--
SELECT article.nom, categorie.nom FROM article LEFT JOIN categorie ON article.categorie_id = categorie.id;

--Afficher les articles appartenant à une catégorie donnée.--
SELECT article.nom, categorie.nom FROM article LEFT JOIN categorie ON article.categorie_id = categorie.id WHERE categorie.nom = 'Informatique';

--Afficher les articles dont le prix est compris entre 100 et 500 DH.--
SELECT article.prix_unitaire FROM article WHERE article.prix_unitaire BETWEEN 100 AND 500;

--Afficher les articles en rupture de stock.--
SELECT article.nom , article.quantité_en_stock FROM article WHERE article.quantité_en_stock = 0;

--Afficher les articles dont le nom contient un mot-clé donné.--
SELECT article.nom , article.prix_unitaire FROM article ORDER BY article.prix_unitaire DESC;

--Afficher les 5 articles les plus chers par ordre décroissant.--
SELECT article.nom , article.prix_unitaire FROM article ORDER BY article.prix_unitaire DESC LIMIT 5;

--Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.--
SELECT categorie.nom, COUNT(article.id) FROM categorie LEFT JOIN article ON categorie.id = article.categorie_id GROUP BY categorie.nom

--Afficher le prix moyen des articles pour chaque catégorie.--
SELECT categorie.nom, AVG(article.prix_unitaire) FROM categorie LEFT JOIN article ON categorie.id = article.categorie_id GROUP BY categorie.nom

--Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).--
SELECT categorie.nom, article.prix_unitaire * article.quantité_en_stock FROM categorie LEFT JOIN article ON categorie.id = article.categorie_id GROUP BY categorie.nom

--Afficher les catégories contenant plus de 3 articles.--
SELECT categorie.* FROM categorie LEFT JOIN article ON categorie.id = article.categorie_id GROUP BY categorie.id HAVING COUNT(article.id)>3