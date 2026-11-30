# Bibliotheque SQL

Projet de travaux pratiques PostgreSQL : 15 requetes SQL organisees en quatre niveaux.

## Contenu

- `exercices_bibliotheque.sql` : les 15 requetes demandees.
- `README.md` : presentation et instructions d'execution.
- `bibliotheque.sql` : a ajouter si ce fichier correspond au script de creation et de remplissage fourni par l'enseignant.

## Prerequis

- PostgreSQL installe.
- pgAdmin installe.
- La base de donnees `bibliotheque` creee et remplie avec le script fourni par l'enseignant.

## Execution

1. Ouvrir pgAdmin et se connecter au serveur PostgreSQL.
2. Selectionner la base `bibliotheque`.
3. Ouvrir **Tools > Query Tool**.
4. Ouvrir `exercices_bibliotheque.sql`.
5. Selectionner une requete a la fois et cliquer sur **Execute**.
6. Comparer les resultats avec les nombres de lignes indiques dans les commentaires du fichier.

## Organisation des exercices

- Niveau 1 : exercices 1 a 3 (une seule table).
- Niveau 2 : exercices 4 a 8 (jointures).
- Niveau 3 : exercices 9 a 13 (agregation).
- Niveau 4 : exercices 14 et 15 (synthese).

## Points particuliers

- Exercice 8 : deux `LEFT JOIN` successifs permettent de reperer les livres sans emprunt, y compris ceux qui n'ont aucun exemplaire.
- Exercice 15 : `COUNT(DISTINCT ...)` evite les doubles comptages provoques par les jointures.

## Resultats de controle

Les nombres de lignes attendus sont precises dans les commentaires de chaque requete. Pour l'exercice 15, la categorie Roman doit afficher 10 livres, 28 exemplaires et 117 emprunts.
