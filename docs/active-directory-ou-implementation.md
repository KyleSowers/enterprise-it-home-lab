# Active Directory Organizational Unit Implementation

## Overview

- **Organization:** Learning Engineering Solutions (LES)
- **Implementation Date:** January 1, 2027
- **Phase:** 01 — Enterprise Windows Infrastructure
- **Domain Controller:** LES-DC01
- **Domain:** les.example.test
- **Status:** Complete

## Objective

Establish a scalable Active Directory organizational unit hierarchy supporting centralized administration, departmental organization, Group Policy application, and delegated administrative responsibilities.

## Organizational Structure

The directory hierarchy supports a simulated enterprise of 100 employees across six departments.

| Department | Employees |
|---|---:|
| Executive | 5 |
| HR | 5 |
| Engineering | 45 |
| Finance | 10 |
| Operations | 25 |
| IT | 10 |
| Total | 100 |

## Implemented OU Hierarchy

```text
les.example.test
└── LES
    ├── Users
    │   ├── Executive
    │   ├── HR
    │   ├── Engineering
    │   ├── Finance
    │   ├── Operations
    │   └── IT
    ├── Workstations
    │   ├── Executive
    │   ├── HR
    │   ├── Engineering
    │   ├── Finance
    │   ├── Operations
    │   └── IT
    ├── Servers
    │   └── Member Servers
    ├── Administrative Workstations
    ├── Security Groups
    ├── Privileged Accounts
    ├── Service Accounts
    └── Disabled Accounts
```

## Design Decisions

- Separate user and computer objects to support independent Group Policy administration.
- Organize departmental objects to support scalable administration and delegation.
- Separate privileged accounts from standard employee accounts.
- Maintain dedicated locations for service accounts and disabled accounts.
- Enable accidental deletion protection on all custom organizational units.
- Retain domain controllers within the default Domain Controllers OU.
- Preserve default Active Directory containers.

## Implementation Method

Organizational units were deployed using the Active Directory PowerShell module.

PowerShell arrays, variables, and nested foreach loops were used to automate repetitive OU creation.

The implementation established 22 custom organizational units.

## Validation

The organizational unit hierarchy was validated using Get-ADOrganizationalUnit.

| Validation Item | Result |
|---|---|
| LES root OU | Created |
| Primary organizational units | 8 |
| Departmental user OUs | 6 |
| Departmental workstation OUs | 6 |
| Member Servers OU | 1 |
| Total custom OUs | 22 |
| Accidental deletion protection | Enabled |

## Technical Skills Demonstrated

- Active Directory logical architecture
- Organizational unit administration
- Distinguished name construction
- PowerShell automation
- Arrays and nested loops
- Enterprise directory design
- Group Policy planning
- Administrative delegation planning
- Infrastructure validation

## Implementation Limitations

The deployment commands are intended for initial provisioning and are not idempotent. Existing organizational units must be accounted for before rerunning the commands.

Group Policy configurations, delegated permissions, employee accounts, and security group memberships have not yet been implemented.

## Next Implementation Activity

Establish departmental security groups and implement the foundation for role-based access management using the AGDLP permissions model.