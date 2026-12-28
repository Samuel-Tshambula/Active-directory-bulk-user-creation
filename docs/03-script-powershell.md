# 03. Script PowerShell

Le script est disponible dans [`scripts/creation-utilisateurs.ps1`](../scripts/creation-utilisateurs.ps1).

![Script ouvert](../screenshots/04-script-ouvert.png)

## Paramètres

| Paramètre | Rôle | Valeur par défaut |
|---|---|---|
| `-CsvPath` | Fichier CSV à lire | obligatoire |
| `-Delimiter` | Séparateur du CSV | `;` |
| `-Domaine` | Domaine utilisé pour le nom d'utilisateur principal | `wazi.lan` |
| `-OuRacine` | OU qui contient les OU des services | `OU=WAZI BANK,DC=wazi,DC=lan` |
| `-LogPath` | Journal des résultats | `.\journal-creation-utilisateurs.csv` |
| `-WhatIf` | Simule l'exécution sans rien créer | désactivé |

## Fonctionnement

| Bloc | Ce qu'il fait |
|---|---|
| Module | `Import-Module ActiveDirectory` : charge les commandes `New-ADUser`, `Get-ADUser`... |
| Mot de passe | `Read-Host -AsSecureString` : le mot de passe temporaire est saisi sans s'afficher et n'est jamais écrit dans un fichier |
| Lecture | `Import-Csv` : chaque ligne du CSV devient un objet, chaque titre de colonne devient une propriété |
| Boucle | `foreach` : pour chaque ligne, vérifie que l'OU existe et que l'identifiant n'existe pas, puis crée l'utilisateur |
| Création | `New-ADUser` avec `ChangePasswordAtLogon` : l'utilisateur doit changer son mot de passe à la première connexion |
| Erreurs | `try / catch` : une erreur sur une ligne est notée dans le journal sans arrêter le traitement des autres |
| Journal | Résultat de chaque ligne affiché dans un tableau et enregistré dans un fichier CSV |

## Correspondance entre le CSV et Active Directory

Le fichier CSV ne contient que cinq colonnes. Le script en déduit les attributs Active Directory.

| Attribut AD | Rôle | Origine |
|---|---|---|
| `GivenName` | Prénom | colonne **Prenom** |
| `Surname` | Nom de famille | colonne **Nom** |
| `Name` | Nom de l'objet dans l'annuaire (unique dans une OU) | construit : Prenom + espace + Nom |
| `DisplayName` | Nom affiché | construit : Prenom + espace + Nom |
| `SamAccountName` | Identifiant de connexion `WAZI\identifiant` (20 caractères maximum) | colonne **Identifiant** |
| `UserPrincipalName` | Identifiant de connexion de type adresse | construit : Identifiant + `@` + domaine |
| `Title` | Fonction | colonne **Fonction** |
| `Path` | OU de destination | construit à partir de la colonne **Service** |

## Préparer PowerShell

Sur `SRV-AD01`, ouverture de PowerShell en administrateur, puis accès au dossier du script :

```powershell
cd "C:\Users\Administrateur.SRV-AD01\Desktop"
```

![Accès au répertoire du script](../screenshots/05-acces-au-repertoire-du-script.png)

Puis deux commandes :

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
Unblock-File .\creation-utilisateurs.ps1
```

- **`Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass`** : Windows limite par sécurité les scripts PowerShell qu'on peut lancer (c'est la politique d'exécution). Cette commande l'assouplit **uniquement pour la fenêtre PowerShell ouverte** (`-Scope Process`) : rien n'est modifié de façon permanente sur le serveur, et le réglage disparaît à la fermeture de la fenêtre.
- **`Unblock-File`** : Windows marque les fichiers qui viennent d'un autre ordinateur ou d'Internet, et peut refuser de les exécuter. Cette commande retire ce marquage sur le script.

---

Précédent : [02. Préparation du fichier Excel](02-preparation-fichier-excel.md) · Suite : [04. Tests et résultats](04-tests-et-resultats.md)
