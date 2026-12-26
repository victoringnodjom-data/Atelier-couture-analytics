"""Quatre règles de l'atelier, écrites en Python simple.

Extrait réécrit et simplifié pour ce dépôt. Les montants sont en francs CFA.
"""
from datetime import date, timedelta


def partager_encaissement(recu_du_client, frais_livraison):
    """Le livreur garde ses frais et verse le reste à l'atelier."""
    if frais_livraison > recu_du_client:
        raise ValueError("Les frais dépassent la somme reçue du client.")
    return {"recu": recu_du_client, "retenu": frais_livraison, "a_verser": recu_du_client - frais_livraison}


def jours_de_travail(debut, fin):
    """Tous les jours du lundi au samedi, début et fin compris."""
    jours = [debut + timedelta(days=i) for i in range((fin - debut).days + 1)]
    return [j for j in jours if j.weekday() != 6]  # 6 = dimanche


def charges_par_collection(charge_par_jour, periodes):
    """Chaque collection porte les charges fixes de ses jours de production.

    periodes: {nom: (début, fin)}. Un jour partagé par deux collections se divise en deux.
    """
    presentes = {}
    for nom, (debut, fin) in periodes.items():
        for jour in jours_de_travail(debut, fin):
            presentes.setdefault(jour, []).append(nom)
    total = dict.fromkeys(periodes, 0)
    for noms in presentes.values():
        for nom in noms:
            total[nom] += charge_par_jour / len(noms)
    return {nom: round(montant) for nom, montant in total.items()}


def cout_par_piece(achats, charges, pieces_bonnes):
    """Ce que coûte vraiment une pièce vendable."""
    if pieces_bonnes <= 0:
        raise ValueError("Il faut au moins une pièce bonne.")
    return round((achats + charges) / pieces_bonnes)


if __name__ == "__main__":
    charges = charges_par_collection(10000, {"Été": (date(2026, 11, 2), date(2026, 11, 14)), "Fêtes": (date(2026, 11, 9), date(2026, 11, 21))})
    print("Charges par collection:", charges)
    print("Coût d'une pièce de la collection Été:", cout_par_piece(118000, charges["Été"], 40), "F")
