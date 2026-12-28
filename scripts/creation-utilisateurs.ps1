<#
.SYNOPSIS
    Création d'utilisateurs Active Directory en masse à partir d'un fichier CSV.

.DESCRIPTION
    Lit un fichier CSV avec les colonnes : Prenom, Nom, Identifiant, Service, Fonction.
    Crée chaque utilisateur dans l'OU de son service et écrit un journal des résultats.
    Un utilisateur dont l'identifiant existe déjà est ignoré.
    Le mot de passe temporaire est demandé à l'exécution (il n'est jamais écrit dans un fichier)
    et chaque utilisateur doit le changer à sa première ouverture de session.

.PARAMETER CsvPath
    Chemin du fichier CSV exporté depuis Excel.

.PARAMETER Delimiter
    Séparateur du CSV. Excel en français utilise le point-virgule (;).

.EXAMPLE
    .\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv -WhatIf

.EXAMPLE
    .\creation-utilisateurs.ps1 -CsvPath .\utilisateurs.csv
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string]$CsvPath,

    [string]$Delimiter = ";",
    [string]$Domaine   = "wazi.lan",
    [string]$OuRacine  = "OU=WAZI BANK,DC=wazi,DC=lan",
    [string]$LogPath   = ".\journal-creation-utilisateurs.csv"
)

# 1. Module Active Directory
Import-Module ActiveDirectory

# 2. Mot de passe temporaire, saisi à l'exécution
$MotDePasse = Read-Host "Mot de passe temporaire" -AsSecureString

# 3. Lecture du fichier CSV
$utilisateurs = Import-Csv -Path $CsvPath -Delimiter $Delimiter -Encoding UTF8
$journal = @()

# 4. Traitement de chaque ligne
foreach ($u in $utilisateurs) {

    try {
        # Nettoyage des valeurs (espaces en trop)
        $prenom      = $u.Prenom.Trim()
        $nom         = $u.Nom.Trim()
        $identifiant = $u.Identifiant.Trim()
        $service     = $u.Service.Trim()
        $fonction    = $u.Fonction.Trim()
        $nomComplet  = "$prenom $nom"
        $ou          = "OU=$service,$OuRacine"

        # L'OU du service doit exister
        $null = Get-ADOrganizationalUnit -Identity $ou -ErrorAction Stop

        # L'identifiant ne doit pas déjà exister
        if (Get-ADUser -Filter "SamAccountName -eq '$identifiant'") {
            $resultat = "Ignoré : identifiant déjà existant"
        }
        else {
            $params = @{
                Name                  = $nomComplet
                GivenName             = $prenom
                Surname               = $nom
                DisplayName           = $nomComplet
                SamAccountName        = $identifiant
                UserPrincipalName     = "$identifiant@$Domaine"
                Title                 = $fonction
                Path                  = $ou
                AccountPassword       = $MotDePasse
                Enabled               = $true
                ChangePasswordAtLogon = $true
            }

            if ($PSCmdlet.ShouldProcess($nomComplet, "Créer l'utilisateur dans $ou")) {
                New-ADUser @params -ErrorAction Stop
                $resultat = "Créé"
            }
            else {
                $resultat = "Simulation (WhatIf)"
            }
        }
    }
    catch {
        $resultat = "Erreur : $($_.Exception.Message)"
    }

    # 5. Ligne de journal
    $journal += [pscustomobject]@{
        Identifiant = $u.Identifiant
        Service     = $u.Service
        Resultat    = $resultat
    }
}

# 6. Affichage et enregistrement du journal
$journal | Format-Table -AutoSize
$journal | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8 -Delimiter ";" -WhatIf:$false
Write-Host "Utilisateurs traités : $($journal.Count). Journal enregistré : $LogPath"
