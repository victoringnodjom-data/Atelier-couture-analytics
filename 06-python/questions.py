"""Pose des questions à la base de démonstration.

Avant: exécuter atelier_demo.sql dans MySQL, puis: pip install "PyMySQL[rsa]"
Lancer: python questions.py
"""
from getpass import getpass

ARGENT = "SELECT nom, encaisse, recu, reste_a_verser FROM v_argent_chez_livreurs WHERE reste_a_verser > 0"
STOCK_BAS = """SELECT m.nom, va.code_taille, va.quantite_stock
FROM variante va
JOIN modele m ON m.code_modele = va.code_modele
WHERE va.quantite_stock <= {seuil}
ORDER BY va.quantite_stock, m.nom, va.code_taille"""


def lire(connexion, requete):
    """Renvoie chaque ligne sous forme de dictionnaire."""
    curseur = connexion.cursor()
    curseur.execute(requete)
    colonnes = [c[0] for c in curseur.description]
    return [dict(zip(colonnes, ligne)) for ligne in curseur.fetchall()]


def argent_a_recevoir(connexion):
    return [f"{x['nom']} doit encore verser {x['reste_a_verser']:.0f} F" for x in lire(connexion, ARGENT)]


def stock_bas(connexion, seuil=3):
    # int() refuse un texte: personne ne peut glisser du SQL dans le seuil
    return [f"{x['nom']}, taille {x['code_taille']}: {x['quantite_stock']} en stock" for x in lire(connexion, STOCK_BAS.format(seuil=int(seuil)))]


if __name__ == "__main__":
    import pymysql

    base = pymysql.connect(host="localhost", user=input("Utilisateur MySQL: "), password=getpass("Mot de passe: "), database="atelier_demo")
    try:
        print("Où est l'argent ?", *argent_a_recevoir(base), sep="\n- ")
        print("Que faut-il coudre ?", *stock_bas(base), sep="\n- ")
    finally:
        base.close()
