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
-Commande      |           contien           |     Plante      |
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


