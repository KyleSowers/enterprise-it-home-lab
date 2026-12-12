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

**Current Stage:** Planning and Design — Final Review

**Next Stage:** Infrastructure Implementation

The foundational enterprise infrastructure planning documents have been established. The repository structure and Git exclusion rules have been validated in preparation for repository publication and technical implementation.

### Project Milestones

- [x] Establish project objectives and infrastructure roadmap.
- [x] Define the simulated enterprise organization.
- [x] Identify business and technical requirements.
- [x] Establish infrastructure naming conventions.
- [x] Design preliminary network architecture.
- [x] Establish storage and virtualization standards.
- [x] Install and validate the virtualization platform.
- [x] Establish local version control.
- [x] Complete foundational infrastructure documentation.
- [x] Validate repository structure and Git exclusion rules.
- [ ] Complete repository content and security review.
- [ ] Publish foundational repository to GitHub.
- [ ] Configure the initial VMware virtual network.
- [ ] Deploy the initial Windows Server virtual machine.
- [ ] Begin Phase 01 enterprise Windows infrastructure implementation.

### Next Implementation Phase

**Phase 01 — Enterprise Windows Infrastructure**

The initial implementation phase will establish the foundational Windows enterprise environment, including:

- VMware virtual network configuration.
- Windows Server 2022 deployment.
- Static IPv4 configuration.
- Active Directory Domain Services.
- Active Directory-integrated DNS.
- Organizational units and security groups.
- Windows 11 Enterprise workstation deployment.
- Active Directory domain membership.
- Group Policy administration.
- Infrastructure functionality and configuration validation.

Implementation activities will be documented through dedicated project repositories, technical procedures, configuration records, screenshots, and validation evidence.