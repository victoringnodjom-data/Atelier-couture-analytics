# Python

La plateforme est écrite en Python et son code complet reste privé. Ce dossier en montre les bases, dans des fichiers courts que l'on peut lancer.

| Fichier | Ce qu'il fait | Notions |
|---|---|---|
| [regles.py](regles.py) | Partager l'argent d'une livraison, répartir les charges fixes, calculer le coût d'une pièce | Fonctions, dictionnaires, dates, erreurs |
| [test_regles.py](test_regles.py) | Vérifier chaque règle, même les cas refusés | Essais automatiques |
| [questions.py](questions.py) | Interroger la base de démonstration | Connexion à MySQL, lecture, affichage |

## Lancer

```
python regles.py
python -m unittest
pip install "PyMySQL[rsa]"
python questions.py
```

Le mot de passe est demandé au lancement. Il n'est jamais écrit dans un fichier.

## Ce que répond la base de démonstration

- Livreur exemple 1 doit encore verser 5000 F
- Veste légère, taille L: 0 en stock
- Veste légère, taille M: 0 en stock
- Robe droite, taille M: 2 en stock
- Chemise en lin, taille M: 3 en stock

## Une règle, expliquée

Le loyer ou l'électricité ne dépendent pas du nombre de pièces, mais du temps. Une collection porte donc les charges de ses jours de production. Si deux collections avancent le même jour, elles se partagent ce jour.
