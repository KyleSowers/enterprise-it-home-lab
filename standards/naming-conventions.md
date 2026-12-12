# Infrastructure Naming Conventions

## 1. Purpose

This document establishes standardized naming conventions for the enterprise infrastructure of Learning Engineering Solutions (LES).

Consistent naming conventions support infrastructure administration, asset identification, troubleshooting, automation, scalability, and configuration management.

These standards will apply to infrastructure resources throughout the project lifecycle.

## 2. Organizational Identifiers

| Attribute | Identifier |
|---|---|
| Organization | Learning Engineering Solutions |
| Organizational Abbreviation | LES |
| Active Directory Forest | les.example.test |
| Active Directory Domain | les.example.test |
| NetBIOS Domain Name | LES |
| User Principal Name Suffix | @les.example.test |

The `.test` top-level domain is reserved for testing purposes and is appropriate for the isolated simulated enterprise environment.

### 2.1 Department Identifiers

| Department | Identifier |
|---|---|
| Executive | EXE |
| Human Resources | HR |
| Engineering | ENG |
| Finance | FIN |
| Operations | OPS |
| Information Technology | IT |

## 3. General Naming Standards

- Use consistent and descriptive resource names.
- Use standardized organizational, departmental, and functional identifiers.
- Use hyphens to separate naming components where supported.
- Avoid spaces and unsupported special characters in hostnames.
- Maintain unique names for infrastructure resources.
- Use sequential numerical identifiers where multiple resources perform the same function.
- Avoid including sensitive information in resource names.
- Maintain Windows computer names within the 15-character NetBIOS compatibility limit.
- Document naming convention exceptions and their justification.

## 4. Server Naming Conventions

### 4.1 Naming Format

`LES-[ROLE][NUMBER]`

| Component | Description |
|---|---|
| LES | Organizational identifier |
| ROLE | Primary server function |
| NUMBER | Two-digit sequential identifier |

### 4.2 Server Role Identifiers

| Role | Identifier |
|---|---|
| Domain Controller | DC |
| DHCP Server | DHCP |
| Firewall | FW |
| File Server | FS |
| Application Server | APP |
| Linux Server | LNX |
| Monitoring Server | MON |
| Backup Server | BKP |
| Automation Server | AUT |

### 4.3 Planned Server Inventory

| Hostname | Function | Status |
|---|---|---|
| LES-DC01 | Primary domain controller and DNS server | Planned |
| LES-DC02 | Additional domain controller and DNS server | Planned |
| LES-DHCP01 | DHCP services | Planned |
| LES-FW01 | Network firewall and routing | Planned |
| LES-FS01 | Centralized file services | Planned |
| LES-APP01 | Application hosting | Future Expansion |
| LES-LNX01 | Linux server administration | Planned |
| LES-MON01 | Infrastructure monitoring and logging | Planned |
| LES-BKP01 | Backup and recovery services | Planned |
| LES-AUT01 | Infrastructure automation | Planned |

Server identifiers describe the primary assigned function. Additional services may be hosted on individual servers where appropriate.

## 5. Workstation Naming Conventions

### 5.1 Naming Format

`LES-[DEPARTMENT]-[NUMBER]`

| Component | Description |
|---|---|
| LES | Organizational identifier |
| DEPARTMENT | Departmental identifier |
| NUMBER | Three-digit sequential identifier |

### 5.2 Workstation Naming Examples

| Hostname | Department or Function |
|---|---|
| LES-EXE-001 | Executive |
| LES-HR-001 | Human Resources |
| LES-ENG-001 | Engineering |
| LES-FIN-001 | Finance |
| LES-OPS-001 | Operations |
| LES-IT-001 | Information Technology |
| LES-ADM-001 | Dedicated administrative workstation |

The ADM identifier is reserved for dedicated administrative workstations and does not represent a separate organizational department.

The initial domain-joined workstation will use the hostname `LES-ENG-001`.

## 6. Active Directory Account Naming Conventions

### 6.1 Standard User Accounts

Standard user accounts will use the first initial of the employee's first name followed by the employee's last name.

| Attribute | Example |
|---|---|
| First Name | John |
| Last Name | Smith |
| Username | jsmith |
| Domain Logon | LES\jsmith |
| User Principal Name | jsmith@les.example.test |
| Duplicate Username | jsmith2 |

All employee identities used within the simulated environment will be fictional.

### 6.2 Administrative and Service Accounts

Administrative accounts will be separated from standard user accounts to support least privilege and administrative accountability.

| Account Type | Naming Format | Example |
|---|---|---|
| Standard User | First Initial + Last Name | jsmith |
| Administrative Account | adm-[username] | adm-jsmith |
| Service Account | svc-[function] | svc-backup |
| Group Managed Service Account | gmsa-[function] | gmsa-monitor$ |
| Test Account | tst-[identifier] | tst-eng01 |

The trailing dollar sign associated with a group Managed Service Account is part of its system account representation.

Administrative accounts will be used only for authorized administrative activities.

Service accounts will be assigned only the permissions required to perform their designated functions.

## 7. Organizational Unit Naming Conventions

Organizational units will use descriptive names representing their administrative purpose, resource type, or organizational function.

The following organizational unit structure is planned for the LES Active Directory domain:

```
les.example.test
|-- Domain Controllers
`-- LES
    |-- Users
    |   |-- Executive
    |   |-- Human Resources
    |   |-- Engineering
    |   |-- Finance
    |   |-- Operations
    |   `-- Information Technology
    |-- Workstations
    |   |-- Executive
    |   |-- Human Resources
    |   |-- Engineering
    |   |-- Finance
    |   |-- Operations
    |   `-- Information Technology
    |-- Servers
    |   `-- Member Servers
    |-- Administrative Workstations
    |-- Security Groups
    |-- Privileged Accounts
    |-- Service Accounts
    `-- Disabled Accounts
```

The default Domain Controllers organizational unit will remain separate from the custom LES organizational unit hierarchy.

Organizational units will support administrative delegation, resource organization, and targeted Group Policy application.

## 8. Security Group Naming Conventions

Security group naming conventions will identify group scope, organizational function, resource, and access level where applicable.

### 8.1 Group Scope Identifiers

| Group Scope | Identifier |
|---|---|
| Global Group | GG |
| Domain Local Group | DL |
| Universal Group | UG |

### 8.2 Access Level Identifiers

| Access Level | Identifier |
|---|---|
| Read Only | RO |
| Read and Write | RW |
| Full Control | FC |

### 8.3 Global Security Groups

Naming format:

`GG-[ROLE OR DEPARTMENT]`

| Group Name | Purpose |
|---|---|
| GG-Executive | Executive department membership |
| GG-HumanResources | Human Resources department membership |
| GG-Engineering | Engineering department membership |
| GG-Finance | Finance department membership |
| GG-Operations | Operations department membership |
| GG-IT | Information Technology department membership |

### 8.4 Domain Local Security Groups

Naming format:

`DL-[RESOURCE TYPE]-[RESOURCE NAME]-[ACCESS LEVEL]`

| Group Name | Purpose |
|---|---|
| DL-FS-Engineering-RO | Engineering file share read access |
| DL-FS-Engineering-RW | Engineering file share read and modify access |
| DL-FS-Finance-RO | Finance file share read access |
| DL-FS-Finance-RW | Finance file share read and modify access |
| DL-FS-HumanResources-RW | Human Resources file share read and modify access |

### 8.5 Access Management Model

The enterprise environment will implement the AGDLP access management model:

- Accounts
- Global Groups
- Domain Local Groups
- Permissions

Example:

```
jsmith
    |
    v
GG-Engineering
    |
    v
DL-FS-Engineering-RW
    |
    v
Engineering Folder - NTFS Modify Permission
```

Permissions will generally be assigned to resource-specific security groups rather than directly to individual user accounts.

## 9. Group Policy Naming Conventions

### 9.1 Naming Format

`GPO-[SCOPE]-[FUNCTION]`

### 9.2 Group Policy Scope Identifiers

| Scope | Identifier |
|---|---|
| Domain | Domain |
| Workstations | WKS |
| Servers | SRV |
| Users | USR |
| Administrative Systems | ADM |

### 9.3 Planned Group Policy Objects

| Group Policy Name | Purpose |
|---|---|
| GPO-Domain-AccountPolicy | Domain account and authentication policies |
| GPO-WKS-SecurityBaseline | Workstation security configuration |
| GPO-WKS-WindowsUpdate | Workstation update configuration |
| GPO-WKS-LAPS | Windows Local Administrator Password Solution configuration |
| GPO-SRV-SecurityBaseline | Server security configuration |
| GPO-USR-DriveMapping | Departmental network drive mappings |
| GPO-USR-ScreenLock | User session security settings |
| GPO-ADM-Auditing | Administrative auditing configuration |

Group Policy Objects will be named according to their intended function and documented before implementation.

Domain account policies will be configured at the appropriate domain scope.

## 10. Network Naming Conventions

Virtual networks will use descriptive identifiers representing their designated network function.

### 10.1 Naming Format

`LES-[NETWORK FUNCTION]`

### 10.2 Planned Network Identifiers

| Logical Network Name | Function |
|---|---|
| LES-MGMT | Infrastructure management |
| LES-SRV | Server infrastructure |
| LES-CLIENT | Employee workstations |
| LES-DMZ | Segmented application and service infrastructure |
| LES-GUEST | Isolated guest network |
| LES-WAN | External network connectivity |

Logical network identifiers will be mapped to VMware virtual network identifiers in the network architecture documentation.

## 11. File Share Naming Conventions

File shares will use descriptive names representing their associated department or business function.

### 11.1 Planned File Shares

| Share Name | UNC Path |
|---|---|
| Executive | `\\LES-FS01\Executive` |
| HR | `\\LES-FS01\HR` |
| Engineering | `\\LES-FS01\Engineering` |
| Finance | `\\LES-FS01\Finance` |
| Operations | `\\LES-FS01\Operations` |
| IT | `\\LES-FS01\IT` |
| Public | `\\LES-FS01\Public` |
| Software | `\\LES-FS01\Software` |

Access to departmental and organizational file shares will be controlled through appropriate share permissions, NTFS permissions, and Active Directory security groups.

The Public share represents an internal organizational resource and will not be exposed to the public internet.

## 12. Naming Convention Management

Naming conventions will be applied consistently during infrastructure deployment, configuration, and administration.

Changes to established naming conventions will be evaluated for potential impacts on authentication, DNS resolution, administrative scripts, service dependencies, and existing infrastructure documentation.

Any approved exceptions will be documented through established configuration and change management practices.

## 13. Document Status

| Attribute | Value |
|---|---|
| Document Version | 1.0 |
| Organization | Learning Engineering Solutions (LES) |
| Project | Enterprise IT Home Lab |
| Document Owner | Infrastructure Administration |
| Document Status | Initial Naming Standards Baseline |
| Implementation Status | Planned |
| Validation Status | Pending |