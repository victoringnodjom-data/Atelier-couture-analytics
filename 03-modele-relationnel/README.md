# Modèle relationnel

Les 67 entités deviennent 82 tables et 131 clés étrangères.

![Chaîne principale](mld-0-chaine-principale.png)

## Le passage

| Règle | Avant | Après | Exemple |
|---|---|---|---|
| Une entité devient une table | 67 entités | 67 tables | CLIENT, COMMANDE, MODELE. L'identifiant devient la clé primaire. |
| Une association avec un maximum de 1 devient une clé étrangère | 98 associations | 98 clés étrangères | Passer (0,n et 1,1): COMMANDE reçoit #id_client. Avec un minimum de 0, la clé est facultative. |
| Une association n,n devient une table | 15 associations | 15 tables | Contenir devient LIGNE_COMMANDE. Sa clé primaire réunit celles de COMMANDE et de VARIANTE. |
| Un héritage devient une clé partagée | 3 sous-types | 3 clés étrangères | EMPLOYE, LIVREUR et CLIENT reprennent l'identifiant de PERSONNE sous leur propre nom. |

## Les vues

La vue 1, sur les comptes et les accès, reste privée.

### 2. Catalogue et commandes

L'association Contenir devient LIGNE_COMMANDE. Les autres associations disparaissent du schéma: elles se réduisent à une clé étrangère.

![Catalogue et commandes](mld-2-catalogue-et-commandes.png)

### 3. Livraison

PROPOSITION garde chaque livreur contacté et sa réponse. La clé #id_livreur de TOURNEE reste vide tant que personne n'a accepté.

![Livraison](mld-3-livraison.png)

### 4. Production

GAMME est la recette d'un modèle: ses tâches, leur ordre et leur temps prévu. REALISATION reçoit quatre clés étrangères, dont deux facultatives.

![Production](mld-4-production.png)

### 5. Équipe et paie

Aucune table nouvelle: toutes les associations de cette vue ont un maximum de 1 d'un côté.

![Équipe et paie](mld-5-equipe-et-paie.png)

### 6. Achats et stock

NOMENCLATURE dit combien de tissu demande chaque modèle. MOUVEMENT a deux clés facultatives, mais une seule doit être remplie.

![Achats et stock](mld-6-achats-et-stock.png)

### 7. Paiements et registres

AFFECTATION répartit un paiement entre plusieurs commandes, et permet aussi de payer une commande en plusieurs fois.

![Paiements et registres](mld-7-paiements-et-registres.png)

### 8. Prestations de services

Le devis garde sa première date promise: on mesure donc les retards. BESOIN compare ce qu'il faut avec le stock. La clé de la commande reste vide jusqu'à la fin du travail.

![Prestations de services](mld-8-prestations-de-services.png)

### 9. Actionnaires et apports

Le montant d'un apport n'est pas gardé: il se calcule, quantité fois valeur unitaire. Une erreur se corrige avec une ligne négative, jamais en effaçant.

![Actionnaires et apports](mld-9-actionnaires-et-apports.png)

### 10. Prix et promotions

CHANGEMENT_PRIX a deux clés vers PERSONNE: celle qui propose et celle qui décide. La seconde reste vide tant que personne n'a répondu. PROMOTION suit la même règle, avec une ligne par modèle.

![Prix et promotions](mld-10-prix-et-promotions.png)

### 11. Collections à venir

La réservation vise une VARIANTE, qui existe déjà avec un stock de zéro. Le total des réservations donne la quantité à produire.

![Collections à venir](mld-11-collections-a-venir.png)

### 12. Contrôle et inventaire

L'inventaire garde la quantité attendue ce jour-là. L'écart reste lisible, même quand le stock change ensuite.

![Contrôle et inventaire](mld-12-controle-et-inventaire.png)

### 13. Suivi des colis

ETAPE garde tout le trajet. La dernière ligne dit où est le colis, et son heure dit depuis quand il n'a pas bougé.

![Suivi des colis](mld-13-suivi-des-colis.png)

## Les choix de conception

1. Le prix de vente est recopié dans LIGNE_COMMANDE. Ce n'est pas une répétition inutile: c'est le prix du jour de la commande.
2. quantite_stock peut se recalculer à partir de MOUVEMENT. Elle est gardée pour afficher la boutique rapidement, et doit être mise à jour en même temps que le mouvement.
3. montant_total, net_a_payer et temps_mesure peuvent aussi se recalculer. Ils sont gardés pour figer un document déjà validé, ou pour gagner du temps.
4. DETENTION_ROLE ajoute date_debut à sa clé primaire. Une personne peut donc reprendre un rôle qu'elle a déjà eu.
5. VARIANTE a une contrainte d'unicité sur le modèle, la couleur et la taille réunis: la même combinaison ne peut pas exister deux fois.
6. Trois liens 0,1 et 0,1 (Convertir, Payer, Solder, Répondre) deviennent une clé étrangère unique: une dépense ne solde qu'un seul achat, bulletin ou échéance.

Étape suivante: [base de démonstration](../04-base-de-demonstration/README.md)
