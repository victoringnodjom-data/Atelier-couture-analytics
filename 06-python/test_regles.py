"""Lancer: python -m unittest"""
import unittest
from datetime import date

import regles


class Regles(unittest.TestCase):
    def test_le_livreur_garde_ses_frais(self):
        self.assertEqual(regles.partager_encaissement(14000, 1000), {"recu": 14000, "retenu": 1000, "a_verser": 13000})

    def test_des_frais_trop_grands_sont_refuses(self):
        with self.assertRaises(ValueError):
            regles.partager_encaissement(500, 1000)

    def test_le_dimanche_ne_compte_pas(self):
        self.assertEqual(len(regles.jours_de_travail(date(2026, 11, 2), date(2026, 11, 8))), 6)

    def test_une_collection_seule_porte_tous_ses_jours(self):
        self.assertEqual(regles.charges_par_collection(10000, {"A": (date(2026, 11, 2), date(2026, 11, 7))}), {"A": 60000})

    def test_deux_collections_partagent_les_jours_communs(self):
        semaine = (date(2026, 11, 2), date(2026, 11, 7))
        self.assertEqual(regles.charges_par_collection(10000, {"A": semaine, "B": semaine}), {"A": 30000, "B": 30000})

    def test_le_cout_exige_une_piece(self):
        self.assertEqual(regles.cout_par_piece(100000, 60000, 40), 4000)
        with self.assertRaises(ValueError):
            regles.cout_par_piece(100000, 60000, 0)


if __name__ == "__main__":
    unittest.main()
