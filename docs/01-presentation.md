# 01. Présentation du LAB

## Contexte

Quand une entreprise recrute plusieurs personnes, créer les comptes un par un dans la console Active Directory est long et source d'erreurs. Les administrateurs préparent plutôt une liste dans un tableur et la font traiter par un script.

Ce LAB reproduit cette méthode dans l'environnement `wazi.lan`, utilisé dans les LAB précédents :

- [LAB 01 : gestion des verrouillages de comptes](https://github.com/Samuel-Tshambula/active-directory-account-lockout-delegation)
- [LAB 02 : délégation par groupe et RSAT](https://github.com/Samuel-Tshambula/Active-directory-group-delegation-rsat)

## Objectif

Créer plusieurs utilisateurs automatiquement dans Active Directory, en quelques minutes, à partir d'un fichier Excel et d'un script PowerShell.

## Principe

PowerShell lit facilement les fichiers **CSV**, pas directement les fichiers Excel (.xlsx). La liste est donc préparée dans Excel, puis exportée en CSV.

```
Fichier Excel  ->  Export CSV  ->  Script PowerShell  ->  Utilisateurs dans les OU
```

Pour chaque ligne du CSV, le script :

1. vérifie que l'OU du service existe ;
2. vérifie que l'identifiant n'existe pas déjà ;
3. crée l'utilisateur avec un mot de passe temporaire à changer à la première connexion ;
4. note le résultat dans un tableau.

## Environnement

| Élément | Valeur |
|---|---|
| Domaine | `wazi.lan` |
| Contrôleur de domaine | `SRV-AD01` (le script s'exécute ici) |
| Poste client | `CLIENT1-AD01` (test de la première connexion) |
| OU de destination | `WAZI BANK`, avec une OU par service |

Outils et versions : Windows Server 2016 / 2022, Windows 10 (client), console ADUC, PowerShell.

## Fichiers du projet

| Fichier | Rôle |
|---|---|
| [`data/utilisateurs-exemple.csv`](../data/utilisateurs-exemple.csv) | Liste d'utilisateurs fictifs, au format CSV |
| [`scripts/creation-utilisateurs.ps1`](../scripts/creation-utilisateurs.ps1) | Script de création des comptes |

---

Suite : [02. Préparation du fichier Excel](02-preparation-fichier-excel.md)
