# Learning Engineering Solutions
# Active Directory Security Group Deployment
# Implementation Date: January 1, 2027
# Intended for initial deployment only.
# Not idempotent.

Import-Module ActiveDirectory

$GroupOU = "OU=Security Groups,OU=LES,DC=les,DC=example,DC=test"

$Departments = @(
    "Executive",
    "HR",
    "Engineering",
    "Finance",
    "Operations",
    "IT"
)

# Create departmental global security groups

foreach ($Department in $Departments) {
    New-ADGroup `
        -Name "GG-$Department" `
        -SamAccountName "GG-$Department" `
        -GroupScope Global `
        -GroupCategory Security `
        -Path $GroupOU `
        -Description "Global security group for $Department employees"
}

# Create dedicated administrative security group

New-ADGroup `
    -Name "GG-Domain-Admins" `
    -SamAccountName "GG-Domain-Admins" `
    -GroupScope Global `
    -GroupCategory Security `
    -Path $GroupOU `
    -Description "Authorized LES domain administrators"

# Validate security group configuration

Get-ADGroup -Filter * -SearchBase $GroupOU |
    Sort-Object Name |
    Format-Table Name,GroupScope,GroupCategory -AutoSize