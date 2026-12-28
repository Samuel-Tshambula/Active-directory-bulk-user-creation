# Création d'utilisateurs en masse dans Active Directory avec PowerShell

Projet pratique réalisé dans un laboratoire Windows Server avec Active Directory Domain Services.

Ce projet automatise la création de comptes utilisateurs à partir d'un fichier Excel exporté en CSV et d'un script PowerShell, avec un test à blanc, un mot de passe temporaire et la vérification des comptes créés.

> Toutes les machines, comptes et données présents dans ce projet sont fictifs.

📅 LAB 03 : 28/12/2026. Suite du [LAB 01 : verrouillages de comptes](https://github.com/Samuel-Tshambula/active-directory-account-lockout-delegation) et du [LAB 02 : délégation par groupe et RSAT](https://github.com/Samuel-Tshambula/Active-directory-group-delegation-rsat).

## Objectif

Créer plusieurs utilisateurs automatiquement dans Active Directory en quelques minutes, à partir d'une liste Excel, au lieu de les créer un par un dans la console.

## Compétences démontrées

- Préparation des données dans Excel et export en CSV
- Automatisation avec PowerShell : `Import-Csv`, boucle `foreach`, `New-ADUser`
- Simulation d'une exécution avec `-WhatIf` avant la création réelle
- Gestion de la politique d'exécution des scripts PowerShell
- Mot de passe temporaire saisi à l'exécution et changement obligatoire à la première connexion
- Vérification des comptes créés (ADUC, `Get-ADUser`, connexion d'un utilisateur)
- Relance du script sans créer de doublons
- Documentation technique

## Environnement

| Élément | Valeur |
|---|---|
| Domaine | `wazi.lan` |
| Contrôleur de domaine | `SRV-AD01` (Windows Server 2016 / 2022) |
| Poste client | `CLIENT1-AD01` (Windows 10) |
| OU de destination | `WAZI BANK` (une OU par service) |

**Outils utilisés :** console ADUC, PowerShell, Excel, Bloc-notes.

## Documentation

| Document | Contenu |
|---|---|
| [01. Présentation](docs/01-presentation.md) | Contexte, principe et fichiers du projet |
| [02. Préparation du fichier Excel](docs/02-preparation-fichier-excel.md) | Colonnes, règles et export en CSV |
| [03. Script PowerShell](docs/03-script-powershell.md) | Fonctionnement du script et préparation de PowerShell |
| [04. Tests et résultats](docs/04-tests-et-resultats.md) | Test à blanc, exécution, vérifications et relance |

## Structure du dépôt

```
active-directory-bulk-user-creation/
├── README.md
├── docs/
│   ├── 01-presentation.md
│   ├── 02-preparation-fichier-excel.md
│   ├── 03-script-powershell.md
│   └── 04-tests-et-resultats.md
├── scripts/
│   └── creation-utilisateurs.ps1
├── data/
│   └── utilisateurs-exemple.csv
└── screenshots/
```

## Ce que j'ai appris

- PowerShell lit facilement les fichiers CSV : la liste Excel doit être exportée en CSV, et le séparateur doit être vérifié dans le Bloc-notes.
- Un script permet de créer plusieurs comptes Active Directory en quelques minutes, au lieu de les créer un par un.
- Le paramètre `-WhatIf` permet de tester un script sans rien modifier.
- `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` autorise l'exécution des scripts uniquement dans la fenêtre PowerShell ouverte, sans changer la configuration du serveur. `Unblock-File` retire le marquage des fichiers venant d'un autre ordinateur.
- Le mot de passe temporaire est demandé à l'exécution, et non écrit dans le fichier. L'utilisateur doit le changer à sa première connexion.
- Relancer le script ne crée pas de doublons : les identifiants existants sont signalés.
- Un résultat se vérifie à plusieurs endroits : console ADUC, PowerShell et connexion d'un utilisateur.

## Pour aller plus loin

- Tester les cas d'erreur : service inexistant, mot de passe trop simple.
- Consulter le journal des résultats généré par le script.
- Lancer le script avec le compte du support, pour vérifier le principe du moindre privilège (voir le LAB 02).
