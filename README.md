# FloraDesk
## Identification des entités

_____________________________________________________________
***choses*** | ***Propres informations?*** |***Plusieurs?*** |
_____________|_____________________________|_________________|   
-Plante-     |            oui              |     oui         |
-Categorie-  |            oui              |     oui         |
-Fournisseur-|            oui              |     oui         |
-Client-     |            oui              |     oui         |
-Commande-   |            oui              |     oui         |
_____________|_____________________________|_________________|

# les entités identifiées

-Plante
-Categorie
-Fournisseur
-Client 
-Commande

### Identification des attributs

_______________________________________________________
***choses*** |     ***informations?***                 |
_____________|_________________________________________|
-Plante      |    id,nom,prix_vente,stock,seuil_alerte |
-Categorie   |          id, nom                        |  
-Fournisseur |  id, nom, ville, telephone              |    
-Client      | id, nom, ville, telephone, email        |        
-Commande    |          id, date, statut               |   
_____________|_________________________________________|

#### Identification des relations

_______________________________________________________________
***Entité A*** |        ***Verbe***          |  ***Entité B*** |
_______________|_____________________________|_________________|   
               |                             |                 |
-Categorie     |          regroupe           |     Plante      |
-Fournisseur   |           fournit           |     Plante      |
-Client        |            passe            |     Commande    |
-Commande      |           contient          |     Plante      |
_______________|_____________________________|_________________|

# .5 Les relations et les cardinalités
_______________________________________________
| Relation             | A → B | B → A | Type |
|----------------------|-------|-------|------|
| Categorie - Plante   | 0..N  | 1..1  | 1-N  |
| Fournisseur - Plante | 1..N  | 0..N  | N-N  |
| Client - Commande    | 0..N  | 1..1  | 1-N  |
| Commande - Plante    | 1..N  | 0..N  | N-N  |
|______________________|______________________|

# .6 Les informations portées par une relation
 ________________________________________________
| Relation             | Attributs               |
|----------------------|-------------------------|
| Fournisseur - Plante | prix_achat              |
| Commande - Plante    | quantite, prix_unitaire |
|______________________|_________________________|
 
# .7 Modèle des tables

- Categorie (id PK, nom)
- Plante (id PK, nom, prix_vente, stock, seuil_alerte, categorie_id FK)
- Fournisseur (id PK, nom, ville, telephone)
- Client (id PK, nom, ville, telephone, email)
- Commande (id PK, date, statut, client_id FK)
- Fournisseur_Plante (fournisseur_id PK FK, plante_id PK FK, prix_achat)
- Commande_Plante (commande_id PK FK, plante_id PK FK, quantite, prix_unitaire)

# .8 Vérification de la normalisation

- 1FN : Chaque cellule contient une seule valeur.
- 2FN : Chaque attribut non-clé dépend de toute la clé primaire.
- 3FN : Chaque attribut non-clé dépend de la clé et non d'un autre attribut non-clé.

Les 7 tables respectent les trois formes normales.



# .9 Diagramme ERD

![ERD FloraDesk](docs/erd.png)

# .10 Choix de conception

- Les clés primaires pour identifier chaque élément.
- Les clés étrangères pour relier les tables.
- Les tables de liaison pour les relations N-N.
- Les contraintes pour éviter les données incorrectes.
- Le prix unitaire pour garder le prix au moment de la commande.

# .11 Les données

- 5 catégories
- 15 plantes
- 4 fournisseurs
- 8 clients
- 10 commandes

# .12 Installation

Démarrer Docker :

```bash
docker compose up -d
```

Créer les tables :

```bash
docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/schema.sql"
```

Ajouter les données :

```bash
docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/data.sql"
```

Exécuter les requêtes :

```bash
docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/requetes.sql"
```

phpMyAdmin : http://localhost:8080

# .13 Les tests

Les 15 requêtes SQL fonctionnent sans erreur.