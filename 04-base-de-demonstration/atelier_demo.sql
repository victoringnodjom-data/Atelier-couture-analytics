-- Base de démonstration: une partie du modèle d'un atelier de prêt-à-porter
-- MySQL 8.0.16 ou plus récent. Toutes les données sont inventées

CREATE DATABASE IF NOT EXISTS atelier_demo
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE atelier_demo;

-- ============================================================
-- 1. Les 30 tables
-- ============================================================

CREATE TABLE personne (
  id_personne   INT NOT NULL AUTO_INCREMENT,
  nom           VARCHAR(60) NOT NULL,
  telephone     VARCHAR(20) NOT NULL,
  email         VARCHAR(80),
  statut_compte VARCHAR(12) NOT NULL,
  date_creation DATE NOT NULL,
  fin_code      DATETIME,
  demande_code  DATETIME,
  PRIMARY KEY (id_personne),
  CONSTRAINT uq_personne_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE couleur (
  id_couleur INT NOT NULL AUTO_INCREMENT,
  nom        VARCHAR(30) NOT NULL,
  PRIMARY KEY (id_couleur)
) ENGINE=InnoDB;

CREATE TABLE taille (
  code_taille VARCHAR(8) NOT NULL,
  categorie   VARCHAR(10) NOT NULL,
  PRIMARY KEY (code_taille)
) ENGINE=InnoDB;

CREATE TABLE ville (
  id_ville        INT NOT NULL AUTO_INCREMENT,
  nom             VARCHAR(40) NOT NULL,
  seuil_lot       INT NOT NULL,
  delai_max_jours INT NOT NULL,
  ouverte         BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id_ville)
) ENGINE=InnoDB;

CREATE TABLE tache (
  code_tache     VARCHAR(8) NOT NULL,
  libelle        VARCHAR(60) NOT NULL,
  phase          VARCHAR(15) NOT NULL,
  temps_fixe     DECIMAL(10,2),
  temps_mesure   DECIMAL(10,2),
  quotidienne    BOOLEAN NOT NULL DEFAULT FALSE,
  groupe         VARCHAR(40),
  sans_courant   BOOLEAN,
  tous_les_jours INT,
  compte_par     VARCHAR(60),
  sous_groupe    VARCHAR(40),
  vetements      VARCHAR(60),
  operation      VARCHAR(250),
  equipement     VARCHAR(100),
  qualification  VARCHAR(60),
  observation    VARCHAR(120),
  PRIMARY KEY (code_tache)
) ENGINE=InnoDB;

CREATE TABLE fournisseur (
  id_fournisseur INT NOT NULL AUTO_INCREMENT,
  nom            VARCHAR(60) NOT NULL,
  telephone      VARCHAR(20) NOT NULL,
  personne       VARCHAR(60),
  whatsapp       VARCHAR(20),
  lieu_vente     VARCHAR(80),
  produits       VARCHAR(120),
  PRIMARY KEY (id_fournisseur)
) ENGINE=InnoDB;

CREATE TABLE matiere (
  id_matiere     INT NOT NULL AUTO_INCREMENT,
  nom            VARCHAR(60) NOT NULL,
  type_matiere   VARCHAR(20) NOT NULL,
  unite          VARCHAR(10) NOT NULL,
  quantite_stock DECIMAL(10,2) NOT NULL DEFAULT 0,
  seuil_alerte   DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_matiere),
  CONSTRAINT ck_matiere_stock CHECK (quantite_stock >= 0)
) ENGINE=InnoDB;

CREATE TABLE entreprise (
  id_entreprise   INT NOT NULL AUTO_INCREMENT,
  raison_sociale  VARCHAR(60) NOT NULL,
  forme_juridique VARCHAR(30) NOT NULL,
  date_debut      DATE NOT NULL,
  date_fin        DATE,
  PRIMARY KEY (id_entreprise)
) ENGINE=InnoDB;

CREATE TABLE categorie (
  code_categorie VARCHAR(8) NOT NULL,
  libelle        VARCHAR(40) NOT NULL,
  montant_prevu  DECIMAL(12,0),
  cout_extra     DECIMAL(12,0),
  debut_extra    DATE,
  mois_extra     INT,
  PRIMARY KEY (code_categorie)
) ENGINE=InnoDB;

CREATE TABLE employe (
  id_employe       INT NOT NULL,
  poste            VARCHAR(30) NOT NULL,
  salaire_base     DECIMAL(12,0) NOT NULL,
  date_entree      DATE NOT NULL,
  date_depart      DATE,
  heure_debut_jour VARCHAR(5),
  PRIMARY KEY (id_employe),
  CONSTRAINT fk_employe_id_employe FOREIGN KEY (id_employe) REFERENCES personne (id_personne)
) ENGINE=InnoDB;

CREATE TABLE livreur (
  id_livreur      INT NOT NULL,
  type_livreur    VARCHAR(10) NOT NULL,
  adresse_base    VARCHAR(80),
  prix_ramassage  DECIMAL(12,0),
  date_validation DATE,
  groupe_whatsapp VARCHAR(60),
  PRIMARY KEY (id_livreur),
  CONSTRAINT fk_livreur_id_livreur FOREIGN KEY (id_livreur) REFERENCES personne (id_personne)
) ENGINE=InnoDB;

CREATE TABLE client (
  id_client         INT NOT NULL,
  origine           VARCHAR(20) NOT NULL,
  consentement      BOOLEAN NOT NULL,
  date_consentement DATETIME,
  accord_relance    BOOLEAN,
  date_relance      DATE,
  PRIMARY KEY (id_client),
  CONSTRAINT fk_client_id_client FOREIGN KEY (id_client) REFERENCES personne (id_personne)
) ENGINE=InnoDB;

CREATE TABLE modele (
  code_modele   VARCHAR(10) NOT NULL,
  nom           VARCHAR(60) NOT NULL,
  type_vetement VARCHAR(20) NOT NULL,
  prix_vente    DECIMAL(12,0) NOT NULL,
  date_creation DATE NOT NULL,
  en_vente      BOOLEAN NOT NULL DEFAULT TRUE,
  marge         DECIMAL(10,2),
  autres_frais  DECIMAL(12,0),
  composition   VARCHAR(250),
  public_vise   VARCHAR(10),
  sur_commande  BOOLEAN,
  PRIMARY KEY (code_modele)
) ENGINE=InnoDB;

CREATE TABLE depot (
  id_depot INT NOT NULL AUTO_INCREMENT,
  nom      VARCHAR(40) NOT NULL,
  adresse  VARCHAR(80) NOT NULL,
  id_ville INT NOT NULL,
  PRIMARY KEY (id_depot),
  CONSTRAINT fk_depot_id_ville FOREIGN KEY (id_ville) REFERENCES ville (id_ville)
) ENGINE=InnoDB;

CREATE TABLE variante (
  ref_variante   VARCHAR(20) NOT NULL,
  quantite_stock INT NOT NULL DEFAULT 0,
  code_modele    VARCHAR(10) NOT NULL,
  id_couleur     INT NOT NULL,
  code_taille    VARCHAR(8) NOT NULL,
  PRIMARY KEY (ref_variante),
  CONSTRAINT uq_variante_combinaison UNIQUE (code_modele, id_couleur, code_taille),
  CONSTRAINT fk_variante_code_modele FOREIGN KEY (code_modele) REFERENCES modele (code_modele),
  CONSTRAINT fk_variante_id_couleur FOREIGN KEY (id_couleur) REFERENCES couleur (id_couleur),
  CONSTRAINT fk_variante_code_taille FOREIGN KEY (code_taille) REFERENCES taille (code_taille),
  CONSTRAINT ck_variante_stock CHECK (quantite_stock >= 0)
) ENGINE=InnoDB;

CREATE TABLE tournee (
  num_tournee   INT NOT NULL AUTO_INCREMENT,
  remuneration  DECIMAL(12,0) NOT NULL,
  prix_groupe   BOOLEAN,
  prix_envoi    DECIMAL(12,0),
  heure_retrait DATETIME,
  statut        VARCHAR(15) NOT NULL,
  id_depot      INT NOT NULL,
  id_livreur    INT,
  id_expediteur INT,
  PRIMARY KEY (num_tournee),
  CONSTRAINT fk_tournee_id_depot FOREIGN KEY (id_depot) REFERENCES depot (id_depot),
  CONSTRAINT fk_tournee_id_livreur FOREIGN KEY (id_livreur) REFERENCES livreur (id_livreur),
  CONSTRAINT fk_tournee_id_expediteur FOREIGN KEY (id_expediteur) REFERENCES livreur (id_livreur)
) ENGINE=InnoDB;

CREATE TABLE gamme (
  code_modele VARCHAR(10) NOT NULL,
  code_tache  VARCHAR(8) NOT NULL,
  ordre       INT NOT NULL,
  repetition  INT NOT NULL,
  temps_prevu DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (code_modele, code_tache),
  CONSTRAINT fk_gamme_code_modele FOREIGN KEY (code_modele) REFERENCES modele (code_modele),
  CONSTRAINT fk_gamme_code_tache FOREIGN KEY (code_tache) REFERENCES tache (code_tache)
) ENGINE=InnoDB;

CREATE TABLE nomenclature (
  code_modele        VARCHAR(10) NOT NULL,
  id_matiere         INT NOT NULL,
  quantite_par_piece DECIMAL(10,2) NOT NULL,
  prix_estime        DECIMAL(12,0),
  PRIMARY KEY (code_modele, id_matiere),
  CONSTRAINT fk_nomenclature_code_modele FOREIGN KEY (code_modele) REFERENCES modele (code_modele),
  CONSTRAINT fk_nomenclature_id_matiere FOREIGN KEY (id_matiere) REFERENCES matiere (id_matiere)
) ENGINE=InnoDB;

CREATE TABLE commande (
  num_commande    INT NOT NULL AUTO_INCREMENT,
  date_commande   DATETIME NOT NULL,
  mode_livraison  VARCHAR(10) NOT NULL,
  frais_livraison DECIMAL(12,0) NOT NULL DEFAULT 0,
  date_promise    DATE NOT NULL,
  date_validation DATETIME,
  statut          VARCHAR(15) NOT NULL,
  heure_souhaitee VARCHAR(60),
  id_client       INT NOT NULL,
  PRIMARY KEY (num_commande),
  CONSTRAINT fk_commande_id_client FOREIGN KEY (id_client) REFERENCES client (id_client),
  CONSTRAINT ck_commande_mode CHECK (mode_livraison IN ('standard', 'express', 'retrait')),
  CONSTRAINT ck_commande_statut CHECK (statut IN ('attente', 'validee', 'prete', 'livraison', 'livree', 'annulee')),
  INDEX ix_commande_date (date_commande)
) ENGINE=InnoDB;

CREATE TABLE mouvement (
  id_mouvement   INT NOT NULL AUTO_INCREMENT,
  date_mouvement DATETIME NOT NULL,
  sens           VARCHAR(6) NOT NULL,
  quantite       DECIMAL(10,2) NOT NULL,
  motif          VARCHAR(160),
  id_matiere     INT,
  ref_variante   VARCHAR(20),
  PRIMARY KEY (id_mouvement),
  CONSTRAINT fk_mouvement_id_matiere FOREIGN KEY (id_matiere) REFERENCES matiere (id_matiere),
  CONSTRAINT fk_mouvement_ref_variante FOREIGN KEY (ref_variante) REFERENCES variante (ref_variante),
  CONSTRAINT ck_mouvement_sens CHECK (sens IN ('entree', 'sortie')),
  CONSTRAINT ck_mouvement_quantite CHECK (quantite > 0),
  CONSTRAINT ck_mouvement_objet CHECK ((id_matiere IS NULL) <> (ref_variante IS NULL))
) ENGINE=InnoDB;

CREATE TABLE demande (
  id_demande       INT NOT NULL AUTO_INCREMENT,
  type_demande     VARCHAR(15) NOT NULL,
  texte            VARCHAR(250),
  photo            VARCHAR(120),
  ville_souhaitee  VARCHAR(40),
  date_demande     DATE NOT NULL,
  suite_donnee     VARCHAR(30),
  pieces_voulues   INT,
  date_souhaitee   DATE,
  materiel_atelier BOOLEAN,
  date_reponse     DATETIME,
  reponse_atelier  VARCHAR(120),
  id_client        INT NOT NULL,
  code_modele      VARCHAR(10),
  num_commande     INT,
  PRIMARY KEY (id_demande),
  CONSTRAINT fk_demande_id_client FOREIGN KEY (id_client) REFERENCES client (id_client),
  CONSTRAINT fk_demande_code_modele FOREIGN KEY (code_modele) REFERENCES modele (code_modele),
  CONSTRAINT fk_demande_num_commande FOREIGN KEY (num_commande) REFERENCES commande (num_commande)
) ENGINE=InnoDB;

CREATE TABLE livraison (
  id_livraison     INT NOT NULL AUTO_INCREMENT,
  rendez_vous      DATETIME,
  heure_remise     DATETIME,
  montant_encaisse DECIMAL(12,0),
  resultat         VARCHAR(10),
  frais_livreur    DECIMAL(12,0),
  num_commande     INT NOT NULL,
  num_tournee      INT NOT NULL,
  PRIMARY KEY (id_livraison),
  CONSTRAINT fk_livraison_num_commande FOREIGN KEY (num_commande) REFERENCES commande (num_commande),
  CONSTRAINT fk_livraison_num_tournee FOREIGN KEY (num_tournee) REFERENCES tournee (num_tournee)
) ENGINE=InnoDB;

CREATE TABLE vente (
  num_vente     VARCHAR(8) NOT NULL,
  date_vente    DATE NOT NULL,
  montant       DECIMAL(12,0) NOT NULL,
  type_ligne    VARCHAR(12) NOT NULL,
  id_entreprise INT NOT NULL,
  num_commande  INT NOT NULL,
  PRIMARY KEY (num_vente),
  CONSTRAINT fk_vente_id_entreprise FOREIGN KEY (id_entreprise) REFERENCES entreprise (id_entreprise),
  CONSTRAINT fk_vente_num_commande FOREIGN KEY (num_commande) REFERENCES commande (num_commande),
  CONSTRAINT ck_vente_type CHECK (type_ligne IN ('vente', 'annulation')),
  CONSTRAINT ck_vente_signe CHECK ((type_ligne = 'vente' AND montant > 0) OR (type_ligne = 'annulation' AND montant < 0)),
  INDEX ix_vente_date (date_vente)
) ENGINE=InnoDB;

CREATE TABLE ligne_commande (
  num_commande  INT NOT NULL,
  ref_variante  VARCHAR(20) NOT NULL,
  quantite      INT NOT NULL,
  prix_unitaire DECIMAL(12,0) NOT NULL,
  PRIMARY KEY (num_commande, ref_variante),
  CONSTRAINT fk_ligne_commande_num_commande FOREIGN KEY (num_commande) REFERENCES commande (num_commande),
  CONSTRAINT fk_ligne_commande_ref_variante FOREIGN KEY (ref_variante) REFERENCES variante (ref_variante),
  CONSTRAINT ck_ligne_commande_quantite CHECK (quantite > 0),
  CONSTRAINT ck_ligne_commande_prix CHECK (prix_unitaire >= 0)
) ENGINE=InnoDB;

CREATE TABLE achat (
  num_achat       INT NOT NULL AUTO_INCREMENT,
  date_achat      DATE NOT NULL,
  montant_total   DECIMAL(12,0) NOT NULL,
  statut          VARCHAR(10) NOT NULL,
  photo_recu      VARCHAR(120),
  date_controle   DATETIME,
  note_controle   VARCHAR(160),
  id_fournisseur  INT NOT NULL,
  id_controle_par INT,
  PRIMARY KEY (num_achat),
  CONSTRAINT fk_achat_id_fournisseur FOREIGN KEY (id_fournisseur) REFERENCES fournisseur (id_fournisseur),
  CONSTRAINT fk_achat_id_controle_par FOREIGN KEY (id_controle_par) REFERENCES personne (id_personne)
) ENGINE=InnoDB;

CREATE TABLE paiement (
  id_paiement       INT NOT NULL AUTO_INCREMENT,
  montant           DECIMAL(12,0) NOT NULL,
  code_transaction  VARCHAR(30),
  date_paiement     DATETIME NOT NULL,
  date_confirmation DATETIME,
  statut            VARCHAR(12) NOT NULL,
  operateur         VARCHAR(10),
  id_confirme_par   INT,
  id_livreur        INT,
  PRIMARY KEY (id_paiement),
  CONSTRAINT uq_paiement_code_transaction UNIQUE (code_transaction),
  CONSTRAINT fk_paiement_id_confirme_par FOREIGN KEY (id_confirme_par) REFERENCES personne (id_personne),
  CONSTRAINT fk_paiement_id_livreur FOREIGN KEY (id_livreur) REFERENCES livreur (id_livreur),
  CONSTRAINT ck_paiement_montant CHECK (montant > 0),
  CONSTRAINT ck_paiement_confirmation CHECK (id_livreur IS NULL OR id_confirme_par IS NULL OR id_confirme_par <> id_livreur)
) ENGINE=InnoDB;

CREATE TABLE realisation (
  id_realisation     INT NOT NULL AUTO_INCREMENT,
  heure_debut        DATETIME NOT NULL,
  heure_fin          DATETIME,
  duree_pause        INT NOT NULL DEFAULT 0,
  pieces_bonnes      INT NOT NULL DEFAULT 0,
  pieces_a_reprendre INT NOT NULL DEFAULT 0,
  oubli              BOOLEAN,
  code_tache         VARCHAR(8) NOT NULL,
  id_employe         INT NOT NULL,
  PRIMARY KEY (id_realisation),
  CONSTRAINT fk_realisation_code_tache FOREIGN KEY (code_tache) REFERENCES tache (code_tache),
  CONSTRAINT fk_realisation_id_employe FOREIGN KEY (id_employe) REFERENCES employe (id_employe),
  CONSTRAINT ck_realisation_heures CHECK (heure_fin IS NULL OR heure_fin >= heure_debut),
  CONSTRAINT ck_realisation_pieces CHECK (pieces_bonnes >= 0 AND pieces_a_reprendre >= 0),
  INDEX ix_realisation_date (heure_debut)
) ENGINE=InnoDB;

CREATE TABLE depense (
  num_depense      VARCHAR(8) NOT NULL,
  date_depense     DATE NOT NULL,
  detail           VARCHAR(120) NOT NULL,
  montant          DECIMAL(12,0) NOT NULL,
  moyen_paiement   VARCHAR(20) NOT NULL,
  code_transaction VARCHAR(30),
  recu             VARCHAR(120),
  verifiee         BOOLEAN NOT NULL DEFAULT FALSE,
  id_entreprise    INT NOT NULL,
  code_categorie   VARCHAR(8) NOT NULL,
  id_saisi_par     INT NOT NULL,
  num_achat        INT,
  PRIMARY KEY (num_depense),
  CONSTRAINT fk_depense_id_entreprise FOREIGN KEY (id_entreprise) REFERENCES entreprise (id_entreprise),
  CONSTRAINT fk_depense_code_categorie FOREIGN KEY (code_categorie) REFERENCES categorie (code_categorie),
  CONSTRAINT fk_depense_id_saisi_par FOREIGN KEY (id_saisi_par) REFERENCES personne (id_personne),
  CONSTRAINT fk_depense_num_achat FOREIGN KEY (num_achat) REFERENCES achat (num_achat),
  INDEX ix_depense_date (date_depense)
) ENGINE=InnoDB;

CREATE TABLE ligne_achat (
  num_achat      INT NOT NULL,
  id_matiere     INT NOT NULL,
  quantite       DECIMAL(10,2) NOT NULL,
  prix_unitaire  DECIMAL(12,0) NOT NULL,
  quantite_recue DECIMAL(10,2),
  PRIMARY KEY (num_achat, id_matiere),
  CONSTRAINT fk_ligne_achat_num_achat FOREIGN KEY (num_achat) REFERENCES achat (num_achat),
  CONSTRAINT fk_ligne_achat_id_matiere FOREIGN KEY (id_matiere) REFERENCES matiere (id_matiere),
  CONSTRAINT ck_ligne_achat_quantite CHECK (quantite > 0)
) ENGINE=InnoDB;

CREATE TABLE affectation (
  id_paiement     INT NOT NULL,
  num_commande    INT NOT NULL,
  montant_affecte DECIMAL(12,0) NOT NULL,
  PRIMARY KEY (id_paiement, num_commande),
  CONSTRAINT fk_affectation_id_paiement FOREIGN KEY (id_paiement) REFERENCES paiement (id_paiement),
  CONSTRAINT fk_affectation_num_commande FOREIGN KEY (num_commande) REFERENCES commande (num_commande),
  CONSTRAINT ck_affectation_montant CHECK (montant_affecte > 0)
) ENGINE=InnoDB;

-- ============================================================
-- 2. Les déclencheurs
-- ============================================================

DELIMITER $$

CREATE TRIGGER stock_apres_mouvement
AFTER INSERT ON mouvement FOR EACH ROW
BEGIN
  DECLARE variation DECIMAL(10,2);
  SET variation = IF(NEW.sens = 'entree', NEW.quantite, -NEW.quantite);
  IF NEW.id_matiere IS NOT NULL THEN
    UPDATE matiere SET quantite_stock = quantite_stock + variation
    WHERE id_matiere = NEW.id_matiere;
  ELSE
    UPDATE variante SET quantite_stock = quantite_stock + variation
    WHERE ref_variante = NEW.ref_variante;
  END IF;
END$$

CREATE TRIGGER vente_non_modifiable
BEFORE UPDATE ON vente FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registre des ventes: ajoutez une ligne d''annulation.';
END$$

CREATE TRIGGER vente_non_supprimable
BEFORE DELETE ON vente FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registre des ventes: ajoutez une ligne d''annulation.';
END$$

CREATE TRIGGER depense_non_modifiable
BEFORE UPDATE ON depense FOR EACH ROW
BEGIN
  -- seule la case "verifiee" peut changer
  IF NOT (NEW.num_depense <=> OLD.num_depense
     AND NEW.date_depense <=> OLD.date_depense
     AND NEW.detail <=> OLD.detail
     AND NEW.montant <=> OLD.montant
     AND NEW.moyen_paiement <=> OLD.moyen_paiement
     AND NEW.code_transaction <=> OLD.code_transaction
     AND NEW.recu <=> OLD.recu
     AND NEW.id_entreprise <=> OLD.id_entreprise
     AND NEW.code_categorie <=> OLD.code_categorie
     AND NEW.id_saisi_par <=> OLD.id_saisi_par
     AND NEW.num_achat <=> OLD.num_achat) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registre des depenses: ajoutez une ligne d''annulation.';
  END IF;
END$$

CREATE TRIGGER depense_non_supprimable
BEFORE DELETE ON depense FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registre des depenses: ajoutez une ligne d''annulation.';
END$$

CREATE TRIGGER affectation_ajout
BEFORE INSERT ON affectation FOR EACH ROW
BEGIN
  DECLARE deja DECIMAL(12,0);
  DECLARE recu DECIMAL(12,0);
  SELECT COALESCE(SUM(montant_affecte), 0) INTO deja
  FROM affectation
  WHERE id_paiement = NEW.id_paiement;
  SELECT montant INTO recu FROM paiement WHERE id_paiement = NEW.id_paiement;
  IF deja + NEW.montant_affecte > recu THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le total affecte depasse le montant du paiement.';
  END IF;
END$$

CREATE TRIGGER affectation_modification
BEFORE UPDATE ON affectation FOR EACH ROW
BEGIN
  DECLARE deja DECIMAL(12,0);
  DECLARE recu DECIMAL(12,0);
  SELECT COALESCE(SUM(montant_affecte), 0) INTO deja
  FROM affectation
  WHERE id_paiement = NEW.id_paiement
    AND NOT (id_paiement = OLD.id_paiement AND num_commande = OLD.num_commande);
  SELECT montant INTO recu FROM paiement WHERE id_paiement = NEW.id_paiement;
  IF deja + NEW.montant_affecte > recu THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le total affecte depasse le montant du paiement.';
  END IF;
END$$

DELIMITER ;

-- ============================================================
-- 3. Les vues
-- ============================================================

CREATE VIEW v_registre_ventes AS
SELECT v.num_vente, v.date_vente, v.type_ligne, v.num_commande, e.raison_sociale, v.montant,
       GROUP_CONCAT(p.code_transaction ORDER BY p.id_paiement SEPARATOR ' + ') AS codes_transaction
FROM vente v
JOIN entreprise e ON e.id_entreprise = v.id_entreprise
LEFT JOIN affectation a ON a.num_commande = v.num_commande
LEFT JOIN paiement p ON p.id_paiement = a.id_paiement AND p.statut = 'confirme'
GROUP BY v.num_vente, v.date_vente, v.type_ligne, v.num_commande, e.raison_sociale, v.montant;

CREATE VIEW v_registre_depenses AS
SELECT d.num_depense, d.date_depense, c.libelle AS categorie, d.detail, d.montant,
       d.moyen_paiement, d.code_transaction, d.verifiee, e.raison_sociale
FROM depense d
JOIN categorie c ON c.code_categorie = d.code_categorie
JOIN entreprise e ON e.id_entreprise = d.id_entreprise;

CREATE VIEW v_argent_chez_livreurs AS
SELECT p.id_personne AS id_livreur, p.nom,
       COALESCE(l.encaisse, 0) AS encaisse,
       COALESCE(r.recu, 0) AS recu,
       COALESCE(l.encaisse, 0) - COALESCE(r.recu, 0) AS reste_a_verser
FROM livreur li
JOIN personne p ON p.id_personne = li.id_livreur
LEFT JOIN (
  SELECT t.id_livreur, SUM(lv.montant_encaisse) AS encaisse
  FROM livraison lv
  JOIN tournee t ON t.num_tournee = lv.num_tournee
  WHERE lv.resultat = 'livree'
  GROUP BY t.id_livreur
) l ON l.id_livreur = li.id_livreur
LEFT JOIN (
  SELECT id_livreur, SUM(montant) AS recu
  FROM paiement
  WHERE statut = 'confirme' AND id_livreur IS NOT NULL
  GROUP BY id_livreur
) r ON r.id_livreur = li.id_livreur;

CREATE VIEW v_temps_tache AS
SELECT t.code_tache, t.libelle, t.temps_fixe,
       m.minutes_par_piece AS temps_observe,
       COALESCE(t.temps_fixe, m.minutes_par_piece) AS temps_retenu
FROM tache t
LEFT JOIN (
  SELECT code_tache,
         ROUND(SUM(TIMESTAMPDIFF(MINUTE, heure_debut, heure_fin) - duree_pause)
               / SUM(pieces_bonnes + pieces_a_reprendre), 1) AS minutes_par_piece
  FROM realisation
  WHERE heure_fin IS NOT NULL AND pieces_bonnes + pieces_a_reprendre > 0 AND COALESCE(oubli, 0) = 0
  GROUP BY code_tache
) m ON m.code_tache = t.code_tache;

CREATE VIEW v_resultat_mensuel AS
SELECT mois, SUM(ventes) AS ventes, SUM(depenses) AS depenses,
       SUM(ventes) - SUM(depenses) AS resultat
FROM (
  SELECT DATE_FORMAT(date_vente, '%Y-%m') AS mois, montant AS ventes, 0 AS depenses FROM vente
  UNION ALL
  SELECT DATE_FORMAT(date_depense, '%Y-%m'), 0, montant FROM depense
) x
GROUP BY mois;

-- ============================================================
-- 4. Les données inventées
-- ============================================================

START TRANSACTION;

INSERT INTO personne (id_personne, nom, telephone, email, statut_compte, date_creation, fin_code, demande_code) VALUES
  (1, 'Personne administratrice', '600000001', 'admin@example.com', 'actif', '2026-10-01', NULL, NULL),
  (2, 'Responsable exemple', '600000002', 'responsable@example.com', 'actif', '2026-10-01', NULL, NULL),
  (3, 'Employée exemple 1', '600000003', 'employee1@example.com', 'actif', '2026-10-01', NULL, NULL),
  (4, 'Employée exemple 2', '600000004', 'employee2@example.com', 'actif', '2026-10-01', NULL, NULL),
  (5, 'Livreur exemple 1', '600000005', 'livreur1@example.com', 'actif', '2026-10-01', NULL, NULL),
  (6, 'Livreur exemple 2', '600000006', 'livreur2@example.com', 'actif', '2026-10-01', NULL, NULL),
  (7, 'Cliente exemple 1', '600000007', 'cliente1@example.com', 'actif', '2026-10-01', NULL, NULL),
  (8, 'Client exemple 2', '600000008', 'client2@example.com', 'actif', '2026-10-01', NULL, NULL),
  (9, 'Gardienne du téléphone', '600000009', 'encaissement@example.com', 'actif', '2026-10-01', NULL, NULL);

INSERT INTO couleur (id_couleur, nom) VALUES
  (1, 'Bleu'),
  (2, 'Vert'),
  (3, 'Violet');

INSERT INTO taille (code_taille, categorie) VALUES
  ('XS', 'adulte'),
  ('S', 'adulte'),
  ('M', 'adulte'),
  ('L', 'adulte'),
  ('XL', 'adulte'),
  ('2XL', 'adulte'),
  ('3XL', 'adulte'),
  ('4XL', 'adulte'),
  ('5XL', 'adulte'),
  ('5ANS', 'enfant'),
  ('0-3M', 'enfant'),
  ('3-6M', 'enfant'),
  ('6-9M', 'enfant'),
  ('9-12M', 'enfant'),
  ('12-18M', 'enfant'),
  ('18-24M', 'enfant'),
  ('2ANS', 'enfant'),
  ('3ANS', 'enfant'),
  ('3-4ANS', 'enfant'),
  ('4-5ANS', 'enfant'),
  ('5-6ANS', 'enfant'),
  ('6ANS', 'enfant'),
  ('7ANS', 'enfant'),
  ('8ANS', 'enfant'),
  ('9ANS', 'enfant'),
  ('10ANS', 'enfant'),
  ('11ANS', 'enfant'),
  ('12ANS', 'enfant'),
  ('13ANS', 'enfant'),
  ('14ANS', 'enfant'),
  ('15ANS', 'enfant'),
  ('16ANS', 'enfant');

INSERT INTO ville (id_ville, nom, seuil_lot, delai_max_jours, ouverte) VALUES
  (1, 'Douala', 10, 2, 1),
  (2, 'Yaoundé', 10, 10, 1);

INSERT INTO tache (code_tache, libelle, phase, temps_fixe, temps_mesure, quotidienne, groupe, sans_courant, tous_les_jours, compte_par, sous_groupe, vetements, operation, equipement, qualification, observation) VALUES
  ('COU01', 'Coupe', 'preparation', NULL, NULL, 0, 'Coupe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('POC01', 'Poches italiennes', 'couture', 9, NULL, 0, 'Poches', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('ASS01', 'Assemblage des jambes', 'couture', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('FIN01', 'Repassage final', 'finition', 4, NULL, 0, 'Repassage', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('JOU01', 'Nettoyage de l''atelier', 'quotidien', 15, NULL, 1, 'Nettoyage', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('BRO01', 'Broderie', 'service', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('IMP01', 'Impression', 'service', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
  ('SER01', 'Autre prestation', 'service', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO fournisseur (id_fournisseur, nom, telephone, personne, whatsapp, lieu_vente, produits) VALUES
  (1, 'Fournisseur exemple', '600000020', 'Contact exemple', '600000020', 'Marché central', 'Tissus, boutons');

INSERT INTO matiere (id_matiere, nom, type_matiere, unite, quantite_stock, seuil_alerte) VALUES
  (1, 'Super 100 bleu', 'tissu', 'metre', 0, 30),
  (2, 'Lin vert', 'tissu', 'metre', 0, 20),
  (3, 'Bouton 4 trous', 'fourniture', 'piece', 0, 100);

INSERT INTO entreprise (id_entreprise, raison_sociale, forme_juridique, date_debut, date_fin) VALUES
  (1, 'Atelier exemple', 'Etablissement', '2026-10-01', NULL);

INSERT INTO categorie (code_categorie, libelle, montant_prevu, cout_extra, debut_extra, mois_extra) VALUES
  ('ACHAT', 'Achats', NULL, NULL, NULL, NULL),
  ('FIXE', 'Charges fixes', NULL, NULL, NULL, NULL),
  ('PUB', 'Publicité', NULL, NULL, NULL, NULL),
  ('PAIE', 'Salaires', NULL, NULL, NULL, NULL);

INSERT INTO employe (id_employe, poste, salaire_base, date_entree, date_depart, heure_debut_jour) VALUES
  (2, 'Responsable', 90000, '2026-10-01', NULL, NULL),
  (3, 'Couturière', 60000, '2026-10-01', NULL, NULL),
  (4, 'Couturière', 60000, '2026-10-15', NULL, NULL);

INSERT INTO livreur (id_livreur, type_livreur, adresse_base, prix_ramassage, date_validation, groupe_whatsapp) VALUES
  (5, 'livreur', 'Makepe', 500, '2026-10-10', NULL),
  (6, 'livreur', 'Mendong', 500, '2026-10-12', NULL);

INSERT INTO client (id_client, origine, consentement, date_consentement, accord_relance, date_relance) VALUES
  (7, 'boutique', 1, '2026-10-05 10:00:00', 1, NULL),
  (8, 'whatsapp', 1, '2026-10-05 10:00:00', NULL, NULL);

INSERT INTO modele (code_modele, nom, type_vetement, prix_vente, date_creation, en_vente, marge, autres_frais, composition, public_vise, sur_commande) VALUES
  ('PAN-001', 'Pantalon 4 poches', 'pantalon', 6500, '2026-10-05', 1, NULL, NULL, NULL, NULL, NULL),
  ('CHE-001', 'Chemise en lin', 'chemise', 7500, '2026-10-12', 1, NULL, NULL, NULL, NULL, NULL),
  ('ROB-001', 'Robe droite', 'robe', 9000, '2026-10-20', 1, NULL, NULL, NULL, NULL, NULL),
  ('VES-001', 'Veste légère', 'autre', 12000, '2026-12-15', 0, NULL, NULL, NULL, NULL, NULL);

INSERT INTO depot (id_depot, nom, adresse, id_ville) VALUES
  (1, 'Atelier', 'Makepe', 1),
  (2, 'Dépôt partenaire', 'Mendong', 2);

INSERT INTO variante (ref_variante, quantite_stock, code_modele, id_couleur, code_taille) VALUES
  ('PAN-001-BLE-M', 0, 'PAN-001', 1, 'M'),
  ('PAN-001-BLE-L', 0, 'PAN-001', 1, 'L'),
  ('CHE-001-VER-M', 0, 'CHE-001', 2, 'M'),
  ('ROB-001-VIO-M', 0, 'ROB-001', 3, 'M'),
  ('VES-001-BLE-M', 0, 'VES-001', 1, 'M'),
  ('VES-001-BLE-L', 0, 'VES-001', 1, 'L');

INSERT INTO tournee (num_tournee, remuneration, prix_groupe, prix_envoi, heure_retrait, statut, id_depot, id_livreur, id_expediteur) VALUES
  (1, 2000, NULL, NULL, '2026-11-15 09:10:00', 'terminee', 1, 5, NULL),
  (2, 1500, NULL, NULL, '2026-12-10 10:00:00', 'terminee', 1, 5, NULL);

INSERT INTO gamme (code_modele, code_tache, ordre, repetition, temps_prevu) VALUES
  ('PAN-001', 'COU01', 1, 1, 6),
  ('PAN-001', 'POC01', 2, 2, 9),
  ('PAN-001', 'ASS01', 3, 1, 12),
  ('PAN-001', 'FIN01', 4, 1, 4),
  ('CHE-001', 'COU01', 1, 1, 8),
  ('CHE-001', 'ASS01', 2, 1, 35),
  ('CHE-001', 'FIN01', 3, 1, 5);

INSERT INTO nomenclature (code_modele, id_matiere, quantite_par_piece, prix_estime) VALUES
  ('PAN-001', 1, 1.4, NULL),
  ('PAN-001', 3, 1, NULL),
  ('CHE-001', 2, 1.6, NULL),
  ('CHE-001', 3, 8, NULL);

INSERT INTO commande (num_commande, date_commande, mode_livraison, frais_livraison, date_promise, date_validation, statut, heure_souhaitee, id_client) VALUES
  (1, '2026-11-14 10:00:00', 'standard', 1000, '2026-11-16', '2026-11-14 10:30:00', 'livree', NULL, 7),
  (2, '2026-11-14 12:00:00', 'standard', 1000, '2026-11-16', '2026-11-14 12:20:00', 'livree', NULL, 7),
  (3, '2026-12-10 08:00:00', 'express', 1500, '2026-12-10', '2026-12-10 08:30:00', 'livree', NULL, 7),
  (4, '2026-12-12 09:00:00', 'retrait', 0, '2026-12-12', '2026-12-12 09:10:00', 'livree', NULL, 8),
  (5, '2026-12-20 18:00:00', 'standard', 1500, '2026-12-30', '2026-12-20 18:40:00', 'validee', NULL, 8);

INSERT INTO mouvement (id_mouvement, date_mouvement, sens, quantite, motif, id_matiere, ref_variante) VALUES
  (1, '2026-11-02 11:00:00', 'entree', 60, 'Achat 1', 1, NULL),
  (2, '2026-11-02 11:00:00', 'entree', 20, 'Achat 1', 2, NULL),
  (3, '2026-11-02 11:00:00', 'entree', 200, 'Achat 1', 3, NULL),
  (4, '2026-11-02 12:00:00', 'sortie', 28, 'Ordre 1', 1, NULL),
  (5, '2026-11-10 16:00:00', 'entree', 12, 'Ordre 1', NULL, 'PAN-001-BLE-M'),
  (6, '2026-11-10 16:00:00', 'entree', 8, 'Ordre 1', NULL, 'PAN-001-BLE-L'),
  (7, '2026-11-10 16:00:00', 'entree', 5, 'Stock de départ', NULL, 'CHE-001-VER-M'),
  (8, '2026-11-10 16:00:00', 'entree', 3, 'Stock de départ', NULL, 'ROB-001-VIO-M'),
  (9, '2026-11-15 09:00:00', 'sortie', 3, 'Commandes 1 et 2', NULL, 'PAN-001-BLE-M'),
  (10, '2026-12-10 09:30:00', 'sortie', 2, 'Commande 3', NULL, 'CHE-001-VER-M'),
  (11, '2026-12-12 11:00:00', 'sortie', 1, 'Commande 4', NULL, 'ROB-001-VIO-M');

INSERT INTO demande (id_demande, type_demande, texte, photo, ville_souhaitee, date_demande, suite_donnee, pieces_voulues, date_souhaitee, materiel_atelier, date_reponse, reponse_atelier, id_client, code_modele, num_commande) VALUES
  (1, 'taille', 'Je cherche ce pantalon en 5 ans', NULL, NULL, '2026-11-20', 'a_produire', NULL, NULL, NULL, NULL, NULL, 7, 'PAN-001', NULL),
  (2, 'ville', 'Livrez-vous ici ?', NULL, 'Bafoussam', '2026-12-02', NULL, NULL, NULL, NULL, NULL, NULL, 8, NULL, NULL),
  (3, 'ville', NULL, NULL, 'Bafoussam', '2026-12-05', NULL, NULL, NULL, NULL, NULL, NULL, 7, NULL, NULL),
  (4, 'ville', NULL, NULL, 'Kribi', '2026-12-08', NULL, NULL, NULL, NULL, NULL, NULL, 7, NULL, NULL),
  (5, 'service', 'Logo de mon équipe sur le devant, nom dans le dos', NULL, NULL, '2026-12-19', 'devis', 10, NULL, 0, NULL, NULL, 8, NULL, NULL);

INSERT INTO livraison (id_livraison, rendez_vous, heure_remise, montant_encaisse, resultat, frais_livreur, num_commande, num_tournee) VALUES
  (1, '2026-11-15 11:00:00', '2026-11-15 11:10:00', 13000, 'livree', NULL, 1, 1),
  (2, '2026-11-15 12:00:00', '2026-11-15 12:05:00', 6500, 'livree', NULL, 2, 1),
  (3, '2026-12-10 14:00:00', '2026-12-10 13:50:00', 15000, 'livree', NULL, 3, 2);

INSERT INTO vente (num_vente, date_vente, montant, type_ligne, id_entreprise, num_commande) VALUES
  ('V-0001', '2026-11-15', 13000, 'vente', 1, 1),
  ('V-0002', '2026-11-15', 6500, 'vente', 1, 2),
  ('V-0003', '2026-12-10', 15000, 'vente', 1, 3),
  ('V-0004', '2026-12-12', 9000, 'vente', 1, 4);

INSERT INTO ligne_commande (num_commande, ref_variante, quantite, prix_unitaire) VALUES
  (1, 'PAN-001-BLE-M', 2, 6500),
  (2, 'PAN-001-BLE-M', 1, 6500),
  (3, 'CHE-001-VER-M', 2, 7500),
  (4, 'ROB-001-VIO-M', 1, 9000),
  (5, 'PAN-001-BLE-L', 1, 6500);

INSERT INTO achat (num_achat, date_achat, montant_total, statut, photo_recu, date_controle, note_controle, id_fournisseur, id_controle_par) VALUES
  (1, '2026-11-02', 118000, 'recu', NULL, '2026-11-03 09:00:00', NULL, 1, NULL);

INSERT INTO paiement (id_paiement, montant, code_transaction, date_paiement, date_confirmation, statut, operateur, id_confirme_par, id_livreur) VALUES
  (1, 13000, 'EX-PAY-001', '2026-11-15 13:00:00', '2026-11-15 13:20:00', 'confirme', NULL, 9, 5),
  (2, 6500, 'EX-PAY-002', '2026-11-16 09:00:00', '2026-11-16 09:05:00', 'confirme', NULL, 9, 5),
  (3, 10000, 'EX-PAY-003', '2026-12-10 15:00:00', '2026-12-10 15:30:00', 'confirme', NULL, 9, 5),
  (4, 9000, 'EX-PAY-004', '2026-12-12 11:10:00', '2026-12-12 11:15:00', 'confirme', NULL, 9, NULL);

INSERT INTO realisation (id_realisation, heure_debut, heure_fin, duree_pause, pieces_bonnes, pieces_a_reprendre, oubli, code_tache, id_employe) VALUES
  (1, '2026-11-02 08:00:00', '2026-11-02 10:00:00', 0, 20, 0, NULL, 'COU01', 3),
  (2, '2026-11-03 08:00:00', '2026-11-03 13:20:00', 20, 28, 2, NULL, 'POC01', 3),
  (3, '2026-11-04 08:00:00', '2026-11-04 12:30:00', 30, 19, 1, NULL, 'ASS01', 4),
  (4, '2026-12-14 07:45:00', '2026-12-14 08:00:00', 0, 0, 0, NULL, 'JOU01', 4);

INSERT INTO depense (num_depense, date_depense, detail, montant, moyen_paiement, code_transaction, recu, verifiee, id_entreprise, code_categorie, id_saisi_par, num_achat) VALUES
  ('A-0001', '2026-11-02', 'Tissus et boutons', 118000, 'mobile money', 'EX-ACH-001', 'recu-001.jpg', 1, 1, 'ACHAT', 2, 1),
  ('A-0002', '2026-11-05', 'Loyer et électricité', 80000, 'virement', NULL, 'recu-002.jpg', 1, 1, 'FIXE', 1, NULL),
  ('A-0003', '2026-11-30', 'Salaires de novembre', 117000, 'mobile money', 'EX-SAL-011', NULL, 1, 1, 'PAIE', 1, NULL),
  ('A-0004', '2026-12-03', 'Publicité en ligne', 25000, 'mobile money', 'EX-PUB-012', NULL, 0, 1, 'PUB', 1, NULL);

INSERT INTO ligne_achat (num_achat, id_matiere, quantite, prix_unitaire, quantite_recue) VALUES
  (1, 1, 60, 1500, 60),
  (1, 2, 20, 1200, 20),
  (1, 3, 200, 20, 200);

INSERT INTO affectation (id_paiement, num_commande, montant_affecte) VALUES
  (1, 1, 13000),
  (2, 2, 6500),
  (3, 3, 10000),
  (4, 4, 9000);

COMMIT;

-- ============================================================
-- 5. Les questions
-- ============================================================

-- Quoi produire en priorité ?
SELECT m.nom AS modele, va.code_taille AS taille,
       va.quantite_stock AS stock,
       COALESCE(SUM(lc.quantite), 0) AS commandees
FROM variante va
JOIN modele m ON m.code_modele = va.code_modele
LEFT JOIN ligne_commande lc ON lc.ref_variante = va.ref_variante
GROUP BY va.ref_variante, m.nom, va.code_taille, va.quantite_stock
ORDER BY stock, commandees DESC;

-- Combien coûte vraiment une pièce ?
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

-- Où est l'argent ?
SELECT nom, encaisse, recu, reste_a_verser
FROM v_argent_chez_livreurs
WHERE reste_a_verser > 0;

-- Le mois est-il rentable ?
SELECT mois, ventes, depenses, resultat
FROM v_resultat_mensuel
ORDER BY mois;

-- Où ouvrir la livraison ?
SELECT ville_souhaitee AS ville, COUNT(*) AS demandes
FROM demande
WHERE type_demande = 'ville'
GROUP BY ville_souhaitee
ORDER BY demandes DESC;

-- En plus: combien de temps prend chaque tâche ?
SELECT libelle, temps_fixe, temps_observe, temps_retenu
FROM v_temps_tache
WHERE temps_retenu IS NOT NULL
ORDER BY code_tache;
