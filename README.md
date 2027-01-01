# Enterprise IT Home Lab

## Project Overview

The Enterprise IT Home Lab is an ongoing professional development project designed to develop and demonstrate practical systems administration and IT infrastructure engineering skills.

The environment simulates the enterprise infrastructure of **Learning Enterprise Solutions (LES)**, a fictional engineering and technical organization supporting 100 employees across six departments.

Infrastructure will be designed, deployed, secured, tested, maintained, and documented using interprise IT practices within a controlled VMware Pro environment.

## Project Objectives

- Design and deploy scalable enterprise IT infrastructure.
- Develop practical Window and Linux administration skills.
- Implement centralized identity and access management.
- Configure enterprise networking and network segmentation.
- Implement Infrastructure security and access controls.
- Develop moniotoring, backup, and disaster recovery capabilities.
- Automate repetitive infrastructure administration tasks.
- Practice systematic troubleshooting and incident resolution.
- Maintain reproducable technical documentation.

## Host Environment

| Component | Specification |
|---|---:|
| Host Operating System | Windows 11 Home |
| Processor | Intel Core Ultra 5 225F |
| CPU Cores | 10 |
| Physical Memory | 16 GB DDR5 |
| Storage | 1 TB NVMe SSD |
| Hypervisor | VMware Workstation Pro |
| Hypervisor Version | 26H1u1 |
| Hypervisor Build | 25688693 |
| Version Control | Git and GitHub |
| Code Editor | Visual Studio Code |
| Repository Management | Github Desktop |

## Simulated Organization

**Company:** Learning engineering Solutions (LES)

**Industry:** Engineering and Technology

**Headquarters:** Learners Computer

**Employees:** 100

**Departments:** 6

**Infrastructure:** On-premises with planned hybrid clooud integration

**IT Management:** Centralized

### Organizational Structure
| Department | Abbreviation | Employees |
|---|---:|---:|
| Executive | EXE | 5 |
| Human Resources | HR | 5 |
| Engineering | ENG | 45 |
| Finance | FIN | 10 |
| Operations | OPS | 25 |
| Information Technology | IT | 10 |
| Total | | 100 |

### Administrative Responsibilities

Within the simulated organization, I assume the responsibilities of a system administrator and IT Infrastructure Engineer. My responsibilities include infrastructure design, system deployment, identity and access management, network administration, security hardening, performance monitoriung, troubleshooting, disaster recovery, automation, and technical documentation.

## Infrastructure Roadmap

The enterprise infrastructure will be developed through ten progressive implementation phases. Each phase builds upon previously established infrastructure and will include planning, configuration, implementation, validation, and technical documentation.

| Phase | Project | Status |
|:---:|---|---|
| 01 | Enterprise Windows Infrastructure | Planned |
| 02 | Enterprise Network Infrastructure | Planned |
| 03 | Enterprise File Services and Access Management | Planned |
| 04 | Enterprise Endpoint Administration | Planned |
| 05 | Infrastructure Security and Hardening | Planned |
| 06 | Linux Systems Administration | Planned |
| 07 | Infrastructure Monitoring and Logging | Planned |
| 08 | Backup and Disaster Recovery | Planned |
| 09 | Infrastructure Automation | Planned |
| 10 | Hybrid Cloud Infrastructure | Planned |

### Project Status Definitions

- **Planned:** Project identified but implementation has not started.
- **In Progress:** Project planning, configuration, or implementation is underway.
- **Validation:** Implementation is complete and undergoing testing.
- **Completed:** Implementation, validation, and documentation are complete.
- **On Hold:** Project temporarily suspended due to constraints or dependencies.

## Repository Structure


The repository is organized to maintain consistent technical documentation, infrastructure diagrams, asset inventories, configuration standards, administrative scripts, and implementation evidence throughout the project lifecycle.


```text
enterprise-it-home-lab/
|-- docs/
|-- diagrams/
|-- inventory/
|-- standards/
|-- scripts/
|-- screenshots/
|-- .gitattributes
|-- .gitignore
`-- README.md
```

### Directory Responsibilities

| Directory | Purpose |
|---|---|
| docs/ | Business requirements, technical requirements, implementation procedures, and project documentation. |
| diagrams/ | Network topology, infrastructure architecture, and system design diagrams. |
| inventory/ | Hardware, software, virtual machines, and IP address inventories. |
| standards/ | Naming conventions, configuration standards, and operational policies. |
| scripts/ | Infrastructure administration and automation scripts. |
| screenshots/ | Implementation, configuration, troubleshooting, and validation evidence. |

## Infrastructure Documentation

The following documents establish the foundational requirements, architecture, configuration standards, and infrastructure inventory for Learning Engineering Solutions (LES).

| Document | Description |
| :--- | :--- |
| [Business and Technical Requirements](docs/requirements.md) | Defines business objectives, technical requirements, operational requirements, constraints, and acceptance criteria. |
| [Infrastructure Naming Conventions](standards/naming-conventions.md) | Establishes naming standards for servers, workstations, Active Directory objects, security groups, and infrastructure resources. |
| [Network Architecture and IP Addressing](docs/network-architecture.md) | Defines network segmentation, subnet allocations, IP addressing, DNS, DHCP, routing, and firewall architecture. |
| [Infrastructure and Asset Inventory](inventory/infrastructure-inventory.md) | Maintains physical hardware, software, virtual machine, network, and infrastructure service inventory records. |
| [Storage and Virtualization Standards](standards/storage-and-virtualization-standards.md) | Establishes virtual machine configuration, resource allocation, storage management, snapshot, and backup standards. |

These documents serve as the initial infrastructure planning baseline and will be maintained throughout the project lifecycle.

## Operational Standards

The enterprise infrastructure will be administered using established IT service management and infrastructure management practices to promote operational consistency, system reliability, security, accountability, and continuous improvement.

- **Change Management:** Document, evaluate, implement, and validate infrastructure changes.
- **Configuration Management:** Establish and maintain consistent system configuration baselines.
- **Incident Management:** Identify, investigate, document, and resolve infrastructure incidents.
- **Problem Management:** Identify root causes and prevent recurring infrastructure issues.
- **Asset Management:** Maintain accurate inventories of hardware, software, and virtual infrastructure.
- **Access Management:** Administer user permissions according to organizational roles and the principle of least privilege.
- **Capacity Management:** Monitor resource utilization and plan for infrastructure growth.
- **Service Validation:** Verify infrastructure functionality against established technical requirements.
- **Documentation Management:** Maintain accurate, version-controlled, and reproducible technical documentation.
- **Cost Management:** Track infrastructure expenditures and prioritize cost-effective solutions.

## Security and Data Protection

Security and data protection will be incorporated throughout the infrastructure lifecycle. The environment will follow established security principles to protect system resources, maintain data confidentiality, preserve system integrity, and support infrastructure availability.

### Infrastructure Security

- **Least Privilege:** Grant only the permissions necessary to perform assigned responsibilities.
- **Defense in Depth:** Implement multiple layers of security controls.
- **Network Isolation:** Separate simulated enterprise infrastructure from production and personal networks.
- **Role-Based Access Control:** Assign permissions according to organizational roles and responsibilities.
- **System Hardening:** Reduce system attack surfaces through secure configuration practices.
- **Patch Management:** Maintain operating system and application security updates.
- **Security Auditing:** Monitor and review security-related events and administrative activities.
- **Data Protection:** Implement appropriate backup, recovery, and access control mechanisms.

### Repository Security

Public repositories will contain only sanitized technical documentation, configuration examples, administrative scripts, infrastructure diagrams, and implementation evidence. Sensitive information and operational secrets will not be published.

The following information will be excluded from version control:

- Passwords and authentication credentials.
- Private keys, certificates containing private keys, and access tokens.
- Personally identifiable information (PII).
- Proprietary or confidential organizational information.
- Production system configurations and sensitive network information.
- Virtual machine disk images, snapshots, and backups.
- Operating system installation media.
- Sensitive environment variables and configuration files.

## Current Project Status

**Current Phase:** Phase 1 — Enterprise Windows Infrastructure  
**Current Milestone:** Active Directory Domain Controller Deployment  
**Last Updated:** December 24, 2026

### Implementation Progress

| Phase | Project | Status |
|---|---|---|
| 1 | Enterprise Windows Infrastructure | In Progress |
| 2 | Enterprise Network Infrastructure | Planned |
| 3 | Enterprise File Services and Access Management | Planned |
| 4 | Enterprise Endpoint Administration | Planned |
| 5 | Infrastructure Security and Hardening | Planned |
| 6 | Linux Systems Administration | Planned |
| 7 | Infrastructure Monitoring and Logging | Planned |
| 8 | Backup and Disaster Recovery | Planned |
| 9 | Infrastructure Automation | Planned |
| 10 | Hybrid Cloud Infrastructure | Planned |

### Phase 1 Implementation Progress

| Implementation Activity | Status |
|---|---|
| Infrastructure planning and requirements | Complete |
| Naming and configuration standards | Complete |
| Network architecture planning | Complete |
| Virtualization environment preparation | Complete |
| Windows Server 2022 deployment | Complete |
| Operating system activation and patching | Complete |
| Active Directory Domain Services deployment | Complete |
| Active Directory forest and domain creation | Complete |
| Integrated DNS deployment | Complete |
| FSMO role validation | Complete |
| Domain controller troubleshooting | Complete with outstanding maintenance items |
| Operational baseline assessment | Complete |
| Organizational unit hierarchy | Complete |
| Departmental security groups | Complete |
| Administrative account separation | Complete |
| Windows client deployment | Pending |
| Domain membership and authentication | Pending |
| Initial Group Policy implementation | Pending |

### Operational Infrastructure

| Asset | Function | IPv4 Address | Status |
|---|---|---|---|
| LES-DC01 | Active Directory and DNS Server | 10.50.20.10 | Operational with documented limitations |

### Active Directory Environment

| Component | Configuration |
|---|---|
| Forest | les.example.test |
| Domain | les.example.test |
| NetBIOS Name | LES |
| Primary Domain Controller | LES-DC01 |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| DNS | Active Directory-integrated |
| Global Catalog | Enabled |
| FSMO Roles | All five assigned to LES-DC01 |

### Implementation Documentation

- [Domain Controller Deployment](docs/domain-controller-deployment.md)
- [Infrastructure Inventory](inventory/infrastructure-inventory.md)
- [Infrastructure Requirements](docs/requirements.md)
- [Network Architecture](docs/network-architecture.md)
- [Naming Conventions](standards/naming-conventions.md)
- [Storage and Virtualization Standards](standards/storage-and-virtualization-standards.md)
- [Active Directory OU Implementation](docs/active-directory-ou-implementation.md)
- [OU Deployment PowerShell Script](scripts/New-LESOrganizationalUnits.ps1)
- [Active Directory Identity Management](docs/active-directory-identity-management.md)
- [Security Group Deployment PowerShell Script](scripts/New-LESSecurityGroups.ps1)

### Outstanding Operational Considerations

- Monitor recurring DFS Replication startup errors and automatic recovery.
- Monitor WinRM startup registration warnings.
- Validate continued domain network identification across server restarts.
- Establish authoritative external time synchronization.
- Establish controlled internet connectivity for security updates.
- Implement additional security hardening.
- Establish domain controller redundancy and backup capabilities.

Detailed troubleshooting findings, corrective actions, validation results and remaining limitations are recorded in the deployment documentation.

### Project Milestones

- [x] Complete repository content and security review.
- [x] Publish foundational repository to GitHub.
- [x] Configure the initial VMware virtual network.
- [x] Deploy the initial Windows Server virtual machine.
- [x] Begin Phase 01 enterprise Windows infrastructure implementation.
- [x] Install and configure Active Directory Domain Services.
- [x] Establish the Active Directory forest and domain.
- [x] Deploy Active Directory-integrated DNS.
- [x] Validate all five FSMO role assignments.
- [x] Establish the domain controller operational baseline.
- [x] Establish the Active Directory organizational unit hierarchy.
- [x] Create departmental security groups.
- [x] Establish administrative account separation.
- [ ] Create representative employee accounts.
- [ ] Deploy the initial Windows client workstation.
- [ ] Validate workstation domain membership and authentication.
- [ ] Implement initial Group Policy configurations.
- [ ] Complete Phase 01 enterprise Windows infrastructure implementation.

### December 24, 2026 — First Domain Controller Deployment

- Successfully deployed LES-DC01 using Windows Server 2022.
- Established the LES Active Directory forest and domain.
- Implemented Active Directory-integrated DNS.
- Verified all five FSMO role assignments.
- Investigated DNS, WinRM, DFS Replication and network identification issues.
- Implemented and validated targeted configuration changes.
- Established an operational performance and security baseline.
- Documented deployment procedures, troubleshooting findings and outstanding maintenance requirements.

## Next Implementation Activities

### Phase 1 — Employee Account Provisioning

- Establish representative departmental employee accounts.
- Implement CSV-based account provisioning.
- Automate departmental OU placement.
- Assign departmental security group memberships.
- Validate employee account configurations.
- Prepare for Windows client deployment and domain integration.