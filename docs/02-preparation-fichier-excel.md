# 02. Préparation du fichier Excel

## 1. Le fichier Excel

Le fichier Excel contient toutes les données des utilisateurs à créer : une ligne par utilisateur, avec cinq colonnes.

| Prenom | Nom | Identifiant | Service | Fonction |
|---|---|---|---|---|
| Alice | Mwamba | amwamba | Direction | Directrice générale |

![Fichier Excel avec les données](../screenshots/01-fichier-excel-avec-les-donnees.png)

Règles à respecter :

- Les **titres de la première ligne** ne changent pas : le script lit les colonnes par leur nom.
- **Identifiant** : sans accent, sans espace, 20 caractères maximum.
- **Service** : nom exact d'une OU de `WAZI BANK`, sans accent (par exemple `Comptabilite`).
- **Aucun mot de passe** dans le fichier : le script le demande à l'exécution.

## 2. Exporter en CSV

Enregistrement du fichier au format CSV (délimité par des virgules).

![Fenêtre d'enregistrement en CSV](../screenshots/02-fenetre-enregistrement-csv.png)

## 3. Vérifier le séparateur

Ouverture du CSV dans le Bloc-notes pour vérifier le séparateur de colonnes. Avec un Excel en français, les colonnes sont généralement séparées par un **point-virgule** (`;`), qui est le séparateur attendu par défaut par le script.

![CSV ouvert dans le Bloc-notes](../screenshots/03-csv-ouvert-dans-le-bloc-notes.png)

Exemple de contenu :

```
Prenom;Nom;Identifiant;Service;Fonction
Alice;Mwamba;amwamba;Direction;Directrice générale
```

> **Remarque :** le script lit le CSV en UTF-8. Si des lettres accentuées s'affichent mal après l'import (par exemple dans la colonne Fonction), il faut réexporter le fichier avec l'option « CSV UTF-8 ».

---

Précédent : [01. Présentation](01-presentation.md) · Suite : [03. Script PowerShell](03-script-powershell.md)
