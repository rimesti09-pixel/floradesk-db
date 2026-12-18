-- 1
SELECT Plante.nom, Categorie.nom AS categorie
FROM Plante
JOIN Categorie ON Plante.categorie_id = Categorie.id
ORDER BY Plante.nom;


-- 2
SELECT nom, stock, seuil_alerte
FROM Plante
WHERE stock <= seuil_alerte;


-- 3
SELECT Categorie.nom, COUNT(Plante.id) AS nombre
FROM Categorie
LEFT JOIN Plante ON Categorie.id = Plante.categorie_id
GROUP BY Categorie.id, Categorie.nom;


-- 4
SELECT Categorie.nom, COALESCE(SUM(prix_vente * stock), 0) AS valeur
FROM Categorie
LEFT JOIN Plante ON Categorie.id = Plante.categorie_id
GROUP BY Categorie.id, Categorie.nom;


-- 5
SELECT Plante.nom
FROM Plante
LEFT JOIN Commande_Plante ON Plante.id = Commande_Plante.plante_id
WHERE Commande_Plante.plante_id IS NULL;


-- 6
SELECT Client.nom
FROM Client
LEFT JOIN Commande ON Client.id = Commande.client_id
WHERE Commande.id IS NULL;


-- 7
SELECT Plante.nom, quantite, prix_unitaire,
       quantite * prix_unitaire AS sous_total
FROM Commande_Plante
JOIN Plante ON Commande_Plante.plante_id = Plante.id
WHERE commande_id = 1;


-- 8
SELECT commande_id, SUM(quantite * prix_unitaire) AS total
FROM Commande_Plante
GROUP BY commande_id;


-- 9
SELECT Client.ville, SUM(quantite * prix_unitaire) AS total
FROM Client
JOIN Commande ON Client.id = Commande.client_id
JOIN Commande_Plante ON Commande.id = Commande_Plante.commande_id
WHERE statut = 'livrée'
GROUP BY Client.ville;


-- 10
SELECT Plante.nom, SUM(quantite) AS ventes
FROM Plante
JOIN Commande_Plante ON Plante.id = Commande_Plante.plante_id
JOIN Commande ON Commande.id = Commande_Plante.commande_id
WHERE statut = 'livrée'
GROUP BY Plante.id, Plante.nom
ORDER BY ventes DESC
LIMIT 3;


-- 11
SELECT Plante.nom, Fournisseur.nom AS fournisseur, prix_achat
FROM Fournisseur_Plante
JOIN Plante ON Plante.id = plante_id
JOIN Fournisseur ON Fournisseur.id = fournisseur_id
WHERE prix_achat = (
    SELECT MIN(fp.prix_achat)
    FROM Fournisseur_Plante fp
    WHERE fp.plante_id = Fournisseur_Plante.plante_id
);


-- 12
SELECT Plante.nom, prix_vente - MIN(prix_achat) AS marge
FROM Plante
LEFT JOIN Fournisseur_Plante ON Plante.id = plante_id
GROUP BY Plante.id, Plante.nom, prix_vente;


-- 13
SELECT Client.nom, SUM(quantite * prix_unitaire) AS total
FROM Client
JOIN Commande ON Client.id = Commande.client_id
JOIN Commande_Plante ON Commande.id = Commande_Plante.commande_id
WHERE statut = 'livrée'
GROUP BY Client.id, Client.nom
ORDER BY total DESC
LIMIT 1;


-- 14
CREATE OR REPLACE VIEW vstockcritique AS
SELECT *
FROM Plante
WHERE stock <= seuil_alerte;

SELECT * FROM vstockcritique;


-- 15
INSERT INTO Categorie (nom)
VALUES ('Test');

UPDATE Categorie
SET nom = 'Test modifie'
WHERE nom = 'Test';

DELETE FROM Categorie
WHERE nom = 'Test modifie';