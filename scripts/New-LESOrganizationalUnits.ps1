# Learning Engineering Solutions
# Active Directory Organizational Unit Deployment
# Implementation Date: January 1, 2027
# Intended for initial deployment only.
# Not idempotent.

Import-Module ActiveDirectory

$DomainDN = "DC=les,DC=example,DC=test"
$BaseOU = "OU=LES,$DomainDN"

# Create root organizational unit

New-ADOrganizationalUnit `
    -Name "LES" `
    -Path $DomainDN `
    -ProtectedFromAccidentalDeletion $true

# Create primary organizational units

$OrganizationalUnits = @(
    "Users",
    "Workstations",
    "Servers",
    "Administrative Workstations",
    "Security Groups",
    "Privileged Accounts",
    "Service Accounts",
    "Disabled Accounts"
)

foreach ($OU in $OrganizationalUnits) {
    New-ADOrganizationalUnit `
        -Name $OU `
        -Path $BaseOU `
        -ProtectedFromAccidentalDeletion $true
}

# Create departmental organizational units

$Departments = @(
    "Executive",
    "HR",
    "Engineering",
    "Finance",
    "Operations",
    "IT"
)

foreach ($Department in $Departments) {
    foreach ($ParentOU in @("Users", "Workstations")) {
        New-ADOrganizationalUnit `
            -Name $Department `
            -Path "OU=$ParentOU,$BaseOU" `
            -ProtectedFromAccidentalDeletion $true
    }
}

# Create member servers organizational unit

New-ADOrganizationalUnit `
    -Name "Member Servers" `
    -Path "OU=Servers,$BaseOU" `
    -ProtectedFromAccidentalDeletion $true

# Validate organizational unit deployment

Get-ADOrganizationalUnit -Filter * -SearchBase $BaseOU |
    Sort-Object DistinguishedName |
    Format-Table Name,DistinguishedName,ProtectedFromAccidentalDeletion -AutoSize

# Display total organizational unit count

(Get-ADOrganizationalUnit -Filter * -SearchBase $BaseOU).Count