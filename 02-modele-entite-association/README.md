# Modèle entité-association

67 entités et 113 associations, en notation Merise.

![Chaîne principale](mcd-0-chaine-principale.png)

## Le choix des entités

Une entité est retenue si l'atelier doit la retrouver, la compter ou suivre son histoire.

| Entité | Pourquoi | Avec |
|---|---|---|
| PERSONNE | Une même personne peut avoir plusieurs rôles, et changer de rôle. Une seule fiche évite de saisir deux fois son nom ou son téléphone. | EMPLOYE, LIVREUR, CLIENT, ROLE |
| VARIANTE | On ne vend pas « un pantalon », mais un pantalon bleu en taille M. Le stock, les commandes et la production se comptent à ce niveau. | MODELE, COULEUR, TAILLE |
| LOT et TOURNEE | Le lot répond à « quelles commandes partent ensemble ? ». La tournée répond à « qui les livre ? ». À Yaoundé, un lot se partage entre plusieurs livreurs. | LIVRAISON, DEPOT, VILLE, QUARTIER |
| REALISATION | C'est le chrono envoyé par une employée. Sans elle, impossible de mesurer les temps, de prévoir un délai ou de calculer un coût. | TACHE, ORDRE, MACHINE |
| PAIEMENT et VENTE | La vente dit ce que l'atelier a gagné. Le paiement dit ce qu'il a vraiment reçu. Les séparer permet de voir l'argent resté chez les livreurs. | LIVRAISON, COMMANDE |
| DEPENSE | Achats, salaires, loyer et impôts arrivent dans un seul registre. Chaque ligne garde sa catégorie et sa preuve. | ACHAT, BULLETIN, ECHEANCE, CATEGORIE |
| ENTREPRISE | L'établissement peut devenir une société. Chaque ligne de registre sait à quelle entreprise elle appartient. | VENTE, DEPENSE |
| PROMOTION | La réduction est gardée à part, avec ses dates. Le prix de base ne change jamais, et on peut compter ce que l'offre a vraiment vendu. | MODELE, PERSONNE |
| DEMANDE | Une taille absente ou une ville non livrée n'est pas une commande. La garder à part permet de décider quoi produire et où livrer. | CLIENT, MODELE |

## Les vues

La vue 1, sur les comptes et les accès, reste privée.

### 2. Catalogue et commandes

Le stock se compte par variante, jamais par modèle. Le prix est recopié dans la commande, pour qu'un changement de tarif ne modifie pas les ventes passées.

![Catalogue et commandes](mcd-2-catalogue-et-commandes.png)

### 3. Livraison

Le lot regroupe les commandes d'une ville. La tournée appartient à un livreur. Un express se propose à plusieurs livreurs, l'un après l'autre, mais un seul l'effectue.

![Livraison](mcd-3-livraison.png)

### 4. Production

Une réalisation, c'est un chrono envoyé: qui, quelle tâche, combien de pièces, de quelle heure à quelle heure. Sans ordre de production, c'est une tâche quotidienne, comme le nettoyage. La planification garde le travail prévu: on compare donc qui devait faire quoi, et ce qui a été fait.

![Production](mcd-4-production.png)

### 5. Équipe et paie

Les heures viennent du pointage. Une avance accordée est retenue sur un bulletin, et le salaire payé devient une dépense du registre.

![Équipe et paie](mcd-5-equipe-et-paie.png)

### 6. Achats et stock

La consommation de tissu par pièce relie le catalogue aux achats: elle dit combien commander avant de lancer une série.

![Achats et stock](mcd-6-achats-et-stock.png)

### 7. Paiements et registres

Chaque ligne appartient à une entreprise: si une société rachète l'atelier, les registres d'avant et d'après restent séparés. Un versement de livreur peut couvrir plusieurs commandes.

![Paiements et registres](mcd-7-paiements-et-registres.png)

### 8. Prestations de services

Une broderie ou une impression commence par un devis avec un délai. Accepté, il est confié à une employée dans le planning. L'atelier peut aussi acheter le matériel, une fois l'avance payée. Terminé, le devis devient une commande.

![Prestations de services](mcd-8-prestations-de-services.png)

### 9. Actionnaires et apports

Un apport peut être de l'argent, un bien ou un travail non payé. Il est évalué en francs: c'est une dette de l'entreprise, qui peut ensuite devenir du capital. Ce n'est jamais une vente.

![Actionnaires et apports](mcd-9-actionnaires-et-apports.png)

### 10. Prix et promotions

La responsable propose un prix ou une promotion, un administrateur décide. La promotion ne touche jamais au prix de base: il revient tout seul après le dernier jour.

![Prix et promotions](mcd-10-prix-et-promotions.png)

### 11. Collections à venir

Une collection est annoncée avant d'être cousue. Les réservations disent combien produire, par couleur et par taille. Une estimation chiffre chaque vêtement avant de se lancer.

![Collections à venir](mcd-11-collections-a-venir.png)

### 12. Contrôle et inventaire

L'administrateur vérifie chaque achat. Une fois par mois, on compte tout et on compare avec le stock de la plateforme.

![Contrôle et inventaire](mcd-12-controle-et-inventaire.png)

### 13. Suivi des colis

Chaque étape garde son heure et la personne qui l'a notée. Pour une autre ville, un premier livreur expédie le colis et un second le reçoit. Après l'achat, un échange se fait pendant une tournée dans la zone.

![Suivi des colis](mcd-13-suivi-des-colis.png)

## Les règles de gestion

1. Le code d'une transaction est unique. Un même code ne peut pas confirmer deux paiements.
2. Une ligne de registre ne se modifie pas et ne se supprime pas. Une erreur se corrige par une ligne d'annulation.
3. Un mouvement de stock concerne une matière ou une variante, jamais les deux et jamais aucune.
4. Toutes les variantes d'un ordre de production viennent du même modèle.
5. Une commande en retrait n'a ni lieu, ni lot, ni livraison. Une commande express part dans un lot à elle seule.
6. Une tournée a un seul livreur, celui qui a accepté la proposition.
7. Un paiement versé par un livreur est confirmé par une autre personne que lui.
8. Le total affecté aux commandes ne dépasse pas le montant du paiement.
9. Une avance ne dépasse pas le tiers du salaire de base.
10. Si le temps d'une tâche est fixé par un responsable, la moyenne mesurée ne le remplace pas.
11. Quand une personne part, son compte est fermé et son travail reste dans l'historique.

Étape suivante: [modèle relationnel](../03-modele-relationnel/README.md)
