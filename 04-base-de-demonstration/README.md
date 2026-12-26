# Base de démonstration

Le script [atelier_demo.sql](atelier_demo.sql) crée 30 tables sur 81, 40 clés étrangères, 17 contraintes de contrôle, 7 déclencheurs et 5 vues, puis ajoute des données inventées. Ce sont les tables qui répondent aux questions de la direction.

## L'exécuter

Ouvre le fichier dans MySQL Workbench, version 8.0.16 ou plus récente, et exécute-le en entier.

## Les questions de la direction, en SQL

### Quoi produire en priorité ?

```sql
SELECT m.nom AS modele, va.code_taille AS taille,
       va.quantite_stock AS stock,
       COALESCE(SUM(lc.quantite), 0) AS commandees
FROM variante va
JOIN modele m ON m.code_modele = va.code_modele
LEFT JOIN ligne_commande lc ON lc.ref_variante = va.ref_variante
GROUP BY va.ref_variante, m.nom, va.code_taille, va.quantite_stock
ORDER BY stock, commandees DESC;
```

| modele | taille | stock | commandees |
|---|---|---|---|
| Veste légère | L | 0 | 0 |
| Veste légère | M | 0 | 0 |
| Robe droite | M | 2 | 1 |
| Chemise en lin | M | 3 | 2 |
| Pantalon 4 poches | L | 8 | 1 |
| Pantalon 4 poches | M | 9 | 3 |

### Combien coûte vraiment une pièce ?

```sql
SELECT mo.nom AS modele, x.cout_matiere, g.minutes
FROM modele mo
JOIN (
  SELECT n.code_modele,
         ROUND(SUM(n.quantite_par_piece * la.prix_unitaire), 0) AS cout_matiere
  FROM nomenclature n
  JOIN ligne_achat la ON la.id_matiere = n.id_matiere AND la.num_achat = 1
  GROUP BY n.code_modele
) x ON x.code_modele = mo.code_modele
JOIN (
  SELECT code_modele, SUM(repetition * temps_prevu) AS minutes
  FROM gamme
  GROUP BY code_modele
) g ON g.code_modele = mo.code_modele
ORDER BY modele;
```

| modele | cout_matiere | minutes |
|---|---|---|
| Chemise en lin | 2080 | 48 |
| Pantalon 4 poches | 2120 | 40 |

### Où est l'argent ?

```sql
SELECT nom, encaisse, recu, reste_a_verser
FROM v_argent_chez_livreurs
WHERE reste_a_verser > 0;
```

| nom | encaisse | recu | reste_a_verser |
|---|---|---|---|
| Livreur exemple 1 | 34500 | 29500 | 5000 |

### Le mois est-il rentable ?

```sql
SELECT mois, ventes, depenses, resultat
FROM v_resultat_mensuel
ORDER BY mois;
```

| mois | ventes | depenses | resultat |
|---|---|---|---|
| 2026-11 | 19500 | 315000 | -295500 |
| 2026-12 | 24000 | 25000 | -1000 |

### Où ouvrir la livraison ?

```sql
SELECT ville_souhaitee AS ville, COUNT(*) AS demandes
FROM demande
WHERE type_demande = 'ville'
GROUP BY ville_souhaitee
ORDER BY demandes DESC;
```

| ville | demandes |
|---|---|
| Bafoussam | 2 |
| Kribi | 1 |

### En plus: combien de temps prend chaque tâche ?

```sql
SELECT libelle, temps_fixe, temps_observe, temps_retenu
FROM v_temps_tache
WHERE temps_retenu IS NOT NULL
ORDER BY code_tache;
```

| libelle | temps_fixe | temps_observe | temps_retenu |
|---|---|---|---|
| Assemblage des jambes |  | 12 | 12 |
| Coupe |  | 6 | 6 |
| Repassage final | 4 |  | 4 |
| Nettoyage de l'atelier | 15 |  | 15 |
| Poches italiennes | 9 | 10 | 9 |

### Quel modèle rapporte le plus ?

Une requête nommée (`WITH`) prépare les totaux, puis deux fonctions de fenêtrage donnent le rang et la part.

```sql
WITH par_modele AS (
  SELECT m.nom AS modele, SUM(lc.quantite * lc.prix_unitaire) AS total
  FROM vente v
  JOIN ligne_commande lc ON lc.num_commande = v.num_commande
  JOIN variante va ON va.ref_variante = lc.ref_variante
  JOIN modele m ON m.code_modele = va.code_modele
  GROUP BY m.nom
)
SELECT RANK() OVER (ORDER BY total DESC) AS rang, modele, total,
       ROUND(100.0 * total / SUM(total) OVER (), 1) AS part_pourcent
FROM par_modele
ORDER BY rang;
```

| rang | modele | total | part_pourcent |
|---|---|---|---|
| 1 | Pantalon 4 poches | 19500 | 44.8 |
| 2 | Chemise en lin | 15000 | 34.5 |
| 3 | Robe droite | 9000 | 20.7 |

## Ce que la base refuse toute seule

| Règle | Moyen |
|---|---|
| Une vente enregistrée ne se modifie pas et ne s'efface pas | Déclencheurs `vente_non_modifiable` et `vente_non_supprimable` |
| Une dépense non plus: seule la case « vérifiée » peut changer | Déclencheur `depense_non_modifiable` |
| On ne peut pas affecter plus d'argent que le paiement reçu | Déclencheurs `affectation_ajout` et `affectation_modification` |
| Le stock suit chaque entrée et chaque sortie, sans calcul à la main | Déclencheur `stock_apres_mouvement` |
| Une commande ne peut pas viser un client qui n'existe pas | Clé étrangère |

Pour le voir, essaie d'effacer une vente:

```sql
DELETE FROM vente WHERE num_vente = 'V-0001';
```

MySQL refuse et demande d'ajouter une ligne d'annulation.

Les montants sont en francs CFA. Toutes les données sont inventées.

Étape suivante: [plateforme](../05-plateforme/README.md)
