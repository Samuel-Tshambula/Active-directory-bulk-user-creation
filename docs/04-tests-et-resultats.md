# 04. Tests et résultats

## 1. Test à blanc (aucun compte créé)

Avant la création réelle, le script est lancé avec `-WhatIf` : il simule l'exécution sans rien créer.

```powershell
.\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv -WhatIf
```

Le script demande d'abord le mot de passe temporaire.

![Test à blanc : demande du mot de passe](../screenshots/06-test-a-blanc-demande-mot-de-passe.png)

Résultat de la simulation dans le terminal :

![Résultat du test à blanc](../screenshots/07-resultat-test-a-blanc.png)

## 2. Exécution réelle

```powershell
.\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv
```

![Exécution réelle](../screenshots/08-execution-reelle.png)

## 3. Vérification dans la console ADUC

Les utilisateurs apparaissent dans l'annuaire.

![Résultat dans ADUC](../screenshots/09-resultat-dans-aduc.png)

## 4. Vérification dans PowerShell

```powershell
$ou = "OU=WAZI BANK,DC=wazi,DC=lan"
Get-ADUser -Filter * -SearchBase $ou -Properties Title |
    Select-Object Name, SamAccountName, Title, Enabled
```

![Résultat dans PowerShell](../screenshots/10-resultat-dans-powershell.png)

## 5. Première connexion d'un nouvel utilisateur

Sur `CLIENT1-AD01`, test de l'écran de connexion avec l'un des comptes créés, pour vérifier que le compte fonctionne. Windows demande de **changer le mot de passe par défaut**, comme prévu par le paramètre `ChangePasswordAtLogon` du script.

![Écran de connexion : changement du mot de passe](../screenshots/11-ecran-connexion-changement-mot-de-passe.png)

La connexion avec le nouvel utilisateur réussit : son bureau s'ouvre.

![Bureau du nouvel utilisateur](../screenshots/12-bureau-du-nouvel-utilisateur.png)

## 6. Relance du script

Le script est relancé avec la même commande. Les identifiants existent déjà : ils sont signalés et aucun doublon n'est créé.

![Relance du script : identifiants déjà existants](../screenshots/13-relance-identifiants-existants.png)

## Résultats

| Test | Résultat attendu | Résultat |
|---|---|---|
| Test à blanc (`-WhatIf`) | Simulation sans création | Réussi |
| Exécution réelle | Utilisateurs créés | Réussi |
| Vérification dans ADUC | Utilisateurs présents dans l'annuaire | Confirmé |
| Vérification avec `Get-ADUser` | Utilisateurs listés avec leur fonction | Confirmé |
| Connexion avec un nouveau compte | Compte utilisable, changement du mot de passe demandé | Confirmé |
| Relance du script | Identifiants existants signalés, pas de doublon | Confirmé |

## Commandes utiles

| Commande | Utilité |
|---|---|
| `cd "C:\Users\Administrateur.SRV-AD01\Desktop"` | Aller dans le dossier du script |
| `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` | Autoriser les scripts pour la fenêtre PowerShell ouverte uniquement |
| `Unblock-File .\creation-utilisateurs.ps1` | Retirer le marquage « fichier venant d'un autre ordinateur » |
| `.\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv -WhatIf` | Simuler la création sans rien créer |
| `.\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv` | Créer les utilisateurs |
| `Get-ADUser -Filter * -SearchBase $ou -Properties Title \| Select-Object Name, SamAccountName, Title, Enabled` | Lister les utilisateurs d'une OU avec leur fonction |

---

Précédent : [03. Script PowerShell](03-script-powershell.md) · [Retour au README](../README.md)
