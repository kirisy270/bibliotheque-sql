-- Projet : Requetes SQL - Bibliotheque
-- Base de donnees : bibliotheque
-- Executer les requetes une par une dans pgAdmin (selectionner le bloc puis Execute).

-- =========================================================
-- NIVEAU 1 : UNE SEULE TABLE
-- =========================================================

-- Exercice 1 : Livres de la categorie Informatique parus apres 2000 (7 lignes)
SELECT *
FROM livre
WHERE id_categorie = 3
  AND annee_parution > 2000
ORDER BY annee_parution ASC;

-- Exercice 2 : Adherents dont l'adresse e-mail commence par m (2 lignes)
SELECT *
FROM adherent
WHERE email ILIKE 'm%';

-- Exercice 3 : Emprunts effectues en octobre 2026, tries par date (15 lignes)
SELECT *
FROM emprunt
WHERE date_emprunt >= DATE '2026-10-01'
  AND date_emprunt < DATE '2026-11-01'
ORDER BY date_emprunt ASC;


-- =========================================================
-- NIVEAU 2 : JOINTURES
-- =========================================================

-- Exercice 4 : Exemplaires en mauvais etat (9 lignes)
SELECT
    ex.code_barre,
    l.titre,
    c.libelle AS categorie
FROM exemplaire ex
JOIN livre l ON ex.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE ex.etat = 'mauvais';

-- Exercice 5 : Livres d'Albert Camus avec leur categorie (3 lignes)
SELECT
    l.titre,
    c.libelle AS categorie
FROM livre l
JOIN ecrire ec ON l.id_livre = ec.id_livre
JOIN auteur a ON ec.id_auteur = a.id_auteur
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus'
  AND a.prenom = 'Albert';

-- Exercice 6 : Historique des emprunts de Lova Rasoanaivo (21 lignes)
SELECT
    em.date_emprunt,
    l.titre,
    em.date_retour
FROM emprunt em
JOIN adherent a ON em.id_adherent = a.id_adherent
JOIN exemplaire ex ON em.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
WHERE a.nom = 'Rasoanaivo'
  AND a.prenom = 'Lova'
ORDER BY em.date_emprunt DESC;

-- Exercice 7 : Filleuls d'Andrianina Rakotomalala (3 lignes)
SELECT
    f.nom,
    f.prenom,
    f.email
FROM adherent f
JOIN adherent p ON f.id_parrain = p.id_adherent
WHERE p.nom = 'Rakotomalala'
  AND p.prenom = 'Andrianina';

-- Exercice 8 : Livres qui n'ont jamais ete empruntes (1 ligne)
-- Deux LEFT JOIN successifs : livre -> exemplaire -> emprunt.
SELECT
    l.id_livre,
    l.titre
FROM livre l
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
WHERE em.id_emprunt IS NULL;


-- =========================================================
-- NIVEAU 3 : AGREGATION
-- =========================================================

-- Exercice 9 : Auteurs ayant ecrit ou co-ecrit au moins deux livres (5 lignes)
SELECT
    a.nom,
    a.prenom,
    COUNT(DISTINCT ec.id_livre) AS nombre_livres
FROM auteur a
JOIN ecrire ec ON a.id_auteur = ec.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(DISTINCT ec.id_livre) >= 2;

-- Exercice 10 : Cinq livres les plus empruntes, tous exemplaires confondus (5 lignes)
SELECT
    l.titre,
    COUNT(em.id_emprunt) AS nombre_emprunts
FROM livre l
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nombre_emprunts DESC
LIMIT 5;

-- Exercice 11 : Nombre d'emprunts rendus en retard par adherent (19 lignes)
SELECT
    a.nom,
    a.prenom,
    COUNT(em.id_emprunt) AS nombre_retards
FROM adherent a
JOIN emprunt em ON a.id_adherent = em.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nombre_retards DESC;

-- Exercice 12 : Nombre de filleuls de chaque parrain (4 lignes)
SELECT
    p.nom,
    p.prenom,
    COUNT(f.id_adherent) AS nombre_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom;

-- Exercice 13 : Duree moyenne des emprunts rendus par categorie (5 lignes)
SELECT
    c.libelle AS categorie,
    ROUND(AVG(em.date_retour - em.date_emprunt), 1) AS duree_moyenne
FROM emprunt em
JOIN exemplaire ex ON em.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE em.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle;


-- =========================================================
-- NIVEAU 4 : SYNTHESE
-- =========================================================

-- Exercice 14 : Adherents ayant actuellement plus d'un emprunt en cours (5 lignes)
SELECT
    a.nom,
    a.prenom,
    COUNT(em.id_emprunt) AS emprunts_en_cours
FROM adherent a
JOIN emprunt em ON a.id_adherent = em.id_adherent
WHERE em.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(em.id_emprunt) > 1;

-- Exercice 15 : Nombre de livres, exemplaires et emprunts par categorie (6 lignes)
-- DISTINCT evite de compter plusieurs fois les memes elements a cause des jointures.
SELECT
    c.libelle AS categorie,
    COUNT(DISTINCT l.id_livre) AS nombre_livres,
    COUNT(DISTINCT ex.id_exemplaire) AS nombre_exemplaires,
    COUNT(DISTINCT em.id_emprunt) AS nombre_emprunts
FROM categorie c
LEFT JOIN livre l ON c.id_categorie = l.id_categorie
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt em ON ex.id_exemplaire = em.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY c.libelle;
