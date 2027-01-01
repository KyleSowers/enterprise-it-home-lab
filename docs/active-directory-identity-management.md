# Active Directory Identity and Access Management

## Overview

- **Organization:** Learning Engineering Solutions (LES)
- **Implementation Date:** January 1, 2027
- **Phase:** 01 — Enterprise Windows Infrastructure
- **Domain Controller:** LES-DC01
- **Domain:** les.example.test
- **Status:** Complete — Initial Security Group and Administrative Account Implementation

## Objectives

- Establish departmental security groups.
- Implement the foundation for role-based access control.
- Separate standard employee accounts from privileged administrative accounts.
- Implement nested security group membership.
- Validate administrative authentication and group membership.
- Establish the foundation for the AGDLP permissions model.

## Departmental Security Groups

Six Global security groups were created using PowerShell automation.

| Group Name | Scope | Category | Purpose |
|---|---|---|---|
| GG-Executive | Global | Security | Executive employees |
| GG-HR | Global | Security | Human Resources employees |
| GG-Engineering | Global | Security | Engineering employees |
| GG-Finance | Global | Security | Finance employees |
| GG-Operations | Global | Security | Operations employees |
| GG-IT | Global | Security | Information Technology employees |

All groups are located within:

`OU=Security Groups,OU=LES,DC=les,DC=example,DC=test`

## Privileged Account Separation

Separate standard and privileged accounts were established to reduce unnecessary exposure of administrative credentials.

| Account Type | Purpose | Administrative Privileges |
|---|---|---|
| Standard employee account | Routine workstation activities | None assigned |
| Dedicated administrative account | Authorized domain administration | Domain Admins through nested membership |
| Built-in domain Administrator | Exceptional administrative and recovery activities | Built-in administrative privileges |

Standard employee accounts are maintained within their respective departmental organizational units.

Dedicated privileged accounts are maintained within the Privileged Accounts OU.

## Administrative Security Group

| Property | Configuration |
|---|---|
| Group Name | GG-Domain-Admins |
| Group Scope | Global |
| Group Category | Security |
| Parent Security Group | Domain Admins |
| Purpose | Authorized domain administration |

Administrative privileges are assigned through nested security group membership rather than direct assignment to the dedicated administrative account.

## Group Membership Architecture

### Standard Employee Account

Standard Employee Account → GG-IT

Departmental group membership does not automatically grant administrative privileges.

### Privileged Administrative Account

Dedicated Administrative Account → GG-Domain-Admins → Domain Admins

The custom administrative group is treated as a highly privileged security group.

## AGDLP Implementation

The AGDLP model provides a scalable approach to managing resource permissions.

| Component | Description | Status |
|---|---|---|
| A | Accounts | Initial accounts created |
| G | Global Groups | Implemented |
| DL | Domain Local Groups | Planned — Phase 03 |
| P | Permissions | Planned — Phase 03 |

Domain Local resource groups and resource permissions will be implemented during the enterprise file services phase.

## Implementation and Validation Tools

| Command | Purpose |
|---|---|
| New-ADGroup | Create Active Directory security groups |
| New-ADUser | Create Active Directory user accounts |
| Add-ADGroupMember | Assign group membership |
| Get-ADGroup | Retrieve and validate group configurations |
| Get-ADGroupMember -Recursive | Inspect nested group membership |
| Read-Host -AsSecureString | Prompt for passwords without hardcoding credentials |
| whoami | Verify authenticated identity |
| whoami /groups | Inspect current Windows access token group membership |
| Get-ADDomain | Verify directory accessibility |

## Security Considerations

- Standard and privileged accounts use separate credentials.
- Passwords are entered interactively and excluded from repository content.
- Initial password changes are required at first sign-in.
- Departmental IT membership does not grant administrative privileges.
- Enterprise Admins and Schema Admins memberships remain unchanged.
- Privileged accounts are reserved for authorized administrative activities.
- Personal account identifiers and credentials are excluded from public implementation documentation.

## Validation Results

| Validation Activity | Result |
|---|---|
| Six departmental Global security groups created | Passed |
| Security group scopes and categories validated | Passed |
| Standard and privileged accounts separated | Passed |
| Departmental membership assigned | Passed |
| Administrative security group created | Passed |
| Nested Domain Admins membership established | Passed |
| Recursive administrative membership inspected | Passed |
| Privileged account authentication | Passed |
| Windows access token group membership inspected | Passed |
| Active Directory query accessibility | Passed |

## Implementation Limitations

- Broad Domain Admin privileges are used for authorized administration of the simulated enterprise environment.
- Granular administrative delegation remains a future implementation activity.
- Standard workstation authentication will be tested following Windows client deployment.
- Resource permissions and Domain Local groups remain pending.
- Departmental employee account provisioning remains pending.

## Technical Skills Demonstrated

- Active Directory identity management
- Security group administration
- Group scope and category configuration
- Nested security group membership
- Role-based access control
- Privileged account separation
- Least privilege principles
- PowerShell automation
- Secure password handling
- Windows access token inspection
- AGDLP permissions architecture

## Next Implementation Activity

Provision representative employee accounts, assign departmental group memberships, and prepare the enterprise directory for Windows client integration.