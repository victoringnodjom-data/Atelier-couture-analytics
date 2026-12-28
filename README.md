# Atelier Couture Analytics

Projet data de bout en bout pour un atelier de confection textile, de broderie et impression au Cameroun: comprendre le métier, modéliser les données, construire la base et répondre aux questions de la direction.

**Outils:** Modelisation des données (MCD et MLD) avec looping, SQL avec MySQL8, Python, Flask

![Chaîne principale du modèle de données](02-modele-entite-association/mcd-0-chaine-principale.png)

## Le problème

L'atelier est dirigé à distance. La direction doit savoir quoi produire, ce que coûte une pièce, où est l'argent, si le mois est rentable et où ouvrir la livraison.

## Le parcours

| Étape | Ce que j'ai fait | Résultat |
|---|---|---|
| [00. Questionnaire](00-questionnaire/questionnaire-fil-metier.md) | Un questionnaire standard, réutilisable pour d'autres projets | 40 questions |
| [01. Fiche métier](01-fiche-metier/README.md) | Décrire les acteurs, les processus et les règles | 6 acteurs, 5 questions de direction |
| [02. Modèle entité-association](02-modele-entite-association/README.md) | Choisir les entités et leurs liens | 66 entités, 110 associations |
| [03. Modèle relationnel](03-modele-relationnel/README.md) | Transformer le modèle en tables | 82 tables, 131 clés étrangères |
| [04. Base de démonstration](04-base-de-demonstration/README.md) | Créer la base, protéger les règles, répondre en SQL | 30 tables à essayer |
| [05. Plateforme](05-plateforme/README.md) | Saisir les données à la source: boutique, commandes, stock, livraisons, planning | 8 écrans |
| [06. Python](06-python/README.md) | Écrire les règles du métier, les vérifier, interroger la base | 3 fichiers à lancer, 6 essais |

## Trois choix de conception

1. **Séparer la vente du paiement.** On voit ainsi l'argent encaissé par les livreurs et pas encore reçu.
2. **Compter le stock par variante.** Un pantalon bleu en M et un pantalon bleu en L sont deux stocks différents.
3. **Ne jamais effacer une ligne de registre.** Une erreur se corrige par une ligne d'annulation.

## La suite

- Mise en ligne avec Docker et des essais automatiques à chaque changement
- **Analyse:** quand l'atelier aura ses premiers mois de données, les anonymiser puis les explorer
- **Machine learning:** une prévision simple, seulement quand il y aura assez de données pour la vérifier
- Une version en anglais

## Les données

Ce dépôt est une présentation. Toutes ses données sont inventées. Aucun client, employé ou montant réel n'y figure.

## Ma façon de travailler avec l'IA

J'ai réalisé ce projet assisté par l'intelligence artificielle, pour avancer plus vite.

- **Mon rôle:** apporter la connaissance du métier, fixer les règles et les priorités, essayer la plateforme sur ma base MySQL, puis faire corriger ce qui ne correspondait pas au travail réel.
- **Un exemple:** le coût d'une collection était d'abord calculé au temps de travail. J'ai demandé de répartir les charges fixes sur la durée de production, car c'est ainsi que l'atelier dépense son argent.
- **Le contrôle:** des essais automatiques suivent les parcours complets de la plateforme.
