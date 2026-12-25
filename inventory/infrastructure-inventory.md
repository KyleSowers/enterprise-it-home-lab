# Infrastructure and Asset Inventory

## 1. Purpose

This document establishes a centralized inventory of physical hardware, virtualization resources, operating systems, virtual machines, infrastructure services, and network assets supporting Learning Engineering Solutions (LES).

The inventory supports asset management, configuration management, capacity planning, troubleshooting, licensing management, and infrastructure lifecycle administration.

## 2. Physical Host Inventory

| Attribute | Configuration |
|---|---|
| Asset ID | PHY-001 |
| Asset Type | Physical Workstation |
| Operational Role | Virtualization Host |
| Operating System | Windows 11 Home |
| Processor | Intel Core Ultra 5 225F |
| Physical CPU Cores | 10 |
| Installed Memory | 16 GB DDR5 |
| Storage Type | NVMe SSD |
| Storage Capacity | 1 TB |
| Reported Storage Capacity | Approximately 930 GB |
| Initial Available Storage | Approximately 852 GB |
| Virtualization Platform | VMware Workstation Pro |
| Operational Status | Operational |

Initial available storage represents the recorded planning baseline and will change as infrastructure is deployed.

## 3. Host Software Inventory

| Asset ID | Software | Purpose | Status |
|---|---|---|---|
| SW-001 | Windows 11 Home | Physical host operating system | Installed |
| SW-002 | VMware Workstation Pro | Virtual infrastructure management | Installed |
| SW-003 | Visual Studio Code | Documentation and script development | Installed |
| SW-004 | Git | Distributed version control | Installed |
| SW-005 | GitHub Desktop | Repository management | Installed |

### 3.1 Hypervisor Configuration

| Attribute | Configuration |
|---|---|
| Product | VMware Workstation Pro |
| Version | 26H1u1 |
| Build | 25688693 |
| Hypervisor Type | Type 2 |
| Host Operating System | Windows 11 Home |
| Virtual Machine Storage | C:\HomeLab\VirtualMachines |
| Installation Status | Installed and Verified |

## 4. Operating System and Installation Media Inventory

| Asset ID | Operating System | Architecture | Purpose | Status |
|---|---|---|---|---|
| ISO-001 | Windows Server 2022 Evaluation | x64 | Windows server infrastructure | Available |
| ISO-002 | Windows 11 Enterprise Evaluation | x64 | Enterprise workstation infrastructure | Pending Acquisition |
| ISO-003 | Ubuntu Server LTS | x64 | Linux infrastructure | Planned |
| ISO-004 | Firewall Operating System | To Be Determined | Routing and firewall infrastructure | Planned |

### 4.1 Installation Media Management

| Attribute | Configuration |
|---|---|
| Installation Media Directory | C:\HomeLab\ISO |
| Windows Installation Media | C:\HomeLab\ISO\Windows |
| Linux Installation Media | C:\HomeLab\ISO\Linux |
| Network Installation Media | C:\HomeLab\ISO\Network |
| Integrity Verification Method | SHA-256 |
| Public Repository Storage | Prohibited |

Installation media will be obtained from authorized distribution sources.

SHA-256 checksums will be recorded to support installation media integrity verification. Recorded checksums will be compared against official publisher checksums when available.

Operating system editions, versions, licensing terms, and evaluation expiration dates will be documented during deployment.

## 5. Planned Virtual Machine Inventory

| Asset ID | Hostname | Primary Function | Operating System | Phase | Status |
|---|---|---|---|---|---|
| VM-001 | LES-DC01 | Domain Controller and DNS | Windows Server 2022 | 01 | Planned |
| VM-002 | LES-ENG-001 | Engineering Workstation | Windows 11 Enterprise | 01 | Planned |
| VM-003 | LES-FW01 | Firewall and Routing | To Be Determined | 02 | Planned |
| VM-004 | LES-DHCP01 | DHCP Services | Windows Server 2022 | 02 | Planned |
| VM-005 | LES-FS01 | File Services | Windows Server 2022 | 03 | Planned |
| VM-006 | LES-LNX01 | Linux Administration | Ubuntu Server LTS | 06 | Planned |
| VM-007 | LES-MON01 | Monitoring and Logging | Linux - To Be Determined | 07 | Planned |
| VM-008 | LES-DC02 | Additional Domain Controller and DNS | Windows Server 2022 | 08 | Planned |
| VM-009 | LES-BKP01 | Backup and Recovery | To Be Determined | 08 | Planned |
| VM-010 | LES-AUT01 | Infrastructure Automation | Linux - To Be Determined | 09 | Planned |

Additional workstations, administrative systems, application servers, and cloud resources will be added to the inventory as required.

## 6. Preliminary Virtual Machine Resource Allocations

| Hostname | vCPU | RAM | Maximum Virtual Disk Capacity | Disk Allocation |
|---|---:|---:|---:|---|
| LES-DC01 | 2 | 4 GB | 80 GB | Growable |
| LES-ENG-001 | 2 | 4 GB | 80 GB | Growable |
| LES-FW01 | TBD | TBD | 20 GB | Growable |
| LES-DHCP01 | TBD | TBD | 60 GB | Growable |
| LES-FS01 | TBD | TBD | 160 GB | Growable |
| LES-LNX01 | TBD | TBD | 40 GB | Growable |
| LES-MON01 | TBD | TBD | 60 GB | Growable |
| LES-DC02 | TBD | TBD | 80 GB | Growable |
| LES-BKP01 | TBD | TBD | 120 GB | Growable |
| LES-AUT01 | TBD | TBD | 40 GB | Growable |
| **Total Planned Disk Capacity** | | | **740 GB** | |

Resource allocations represent preliminary planning estimates and are subject to adjustment based on operating system requirements, service workloads, host capacity, and implementation results.

Maximum virtual disk capacity does not represent actual physical storage consumption when growable virtual disks are used.

The file server will use separate operating system and data disks where appropriate.

Virtual machines will not necessarily operate concurrently due to physical host resource constraints.

## 7. Network Asset Inventory

| Asset ID | Logical Network | VMware Network | Subnet | Status |
|---|---|---|---|---|
| NET-001 | LES-MGMT | VMnet2 | 10.50.10.0/24 | Planned |
| NET-002 | LES-SRV | VMnet3 | 10.50.20.0/24 | Planned |
| NET-003 | LES-CLIENT | VMnet4 | 10.50.30.0/24 | Planned |
| NET-004 | LES-DMZ | VMnet5 | 10.50.40.0/24 | Planned |
| NET-005 | LES-GUEST | VMnet6 | 10.50.50.0/24 | Planned |
| NET-006 | LES-WAN | VMnet8 | VMware Assigned | Pending Validation |

Network configurations will be validated against the established network architecture before deployment.

## 8. Infrastructure Service Inventory

| Service ID | Service | Planned Host | Phase | Status |
|---|---|---|---|---|
| SVC-001 | Active Directory Domain Services | LES-DC01 | 01 | Planned |
| SVC-002 | Internal DNS | LES-DC01 | 01 | Planned |
| SVC-003 | Group Policy Management | LES-DC01 | 01 | Planned |
| SVC-004 | DHCP | LES-DHCP01 | 02 | Planned |
| SVC-005 | Routing and Firewall Services | LES-FW01 | 02 | Planned |
| SVC-006 | Network Address Translation | LES-FW01 | 02 | Planned |
| SVC-007 | SMB File Services | LES-FS01 | 03 | Planned |
| SVC-008 | Remote Systems Administration | Designated Administrative Systems | 04 | Planned |
| SVC-009 | Windows LAPS | Active Directory Infrastructure | 05 | Planned |
| SVC-010 | Secure Shell (SSH) | LES-LNX01 | 06 | Planned |
| SVC-011 | Infrastructure Monitoring | LES-MON01 | 07 | Planned |
| SVC-012 | Centralized Logging | LES-MON01 | 07 | Planned |
| SVC-013 | Backup and Recovery | LES-BKP01 | 08 | Planned |
| SVC-014 | Active Directory Replication | LES-DC01 and LES-DC02 | 08 | Planned |
| SVC-015 | Infrastructure Automation | LES-AUT01 | 09 | Planned |
| SVC-016 | Hybrid Cloud Integration | To Be Determined | 10 | Planned |

Service assignments may change based on technical requirements and implementation constraints.

## 9. Capacity Management

### 9.1 Physical Memory Baseline

| Attribute | Capacity |
|---|---:|
| Installed Physical Memory | 16 GB |
| Initial Domain Controller Allocation | 4 GB |
| Initial Workstation Allocation | 4 GB |
| Total Initial Guest Memory Allocation | 8 GB |
| Remaining Nominal Physical Memory | 8 GB |

Remaining nominal physical memory must accommodate the host operating system, hypervisor overhead, background applications, and other system processes.

Actual memory utilization will be monitored during infrastructure deployment.

### 9.2 Physical Storage Baseline

| Attribute | Capacity |
|---|---:|
| Reported Host Storage Capacity | Approximately 930 GB |
| Initial Available Storage | Approximately 852 GB |
| Target Minimum Free Storage | Approximately 186 GB |
| Initial Additional Storage Budget | Approximately 666 GB |
| Planned Maximum Virtual Disk Capacity | 740 GB |

A target minimum free storage reserve of approximately 20 percent will be maintained as a capacity management guideline.

The combined maximum capacity of planned virtual disks exceeds the initial additional storage budget. Growable virtual disks, phased deployment, actual storage consumption, and periodic capacity reviews will be used to manage this constraint.

Additional physical storage may be required as the infrastructure expands.

Snapshots, backups, installation media, logs, and temporary files must also be included in storage capacity evaluations.

## 10. Asset Lifecycle Status Definitions

| Status | Definition |
|---|---|
| Planned | Asset identified but not yet deployed. |
| Pending Acquisition | Required asset or installation media has not yet been obtained. |
| Available | Asset or installation media is available for use. |
| Installed | Software or infrastructure component has been installed. |
| Configured | Required configuration has been applied. |
| Pending Validation | Configuration or functionality has not yet been verified. |
| Operational | Asset is configured, validated, and available for its intended function. |
| Under Maintenance | Asset is temporarily undergoing maintenance or configuration changes. |
| Offline | Asset is temporarily unavailable or intentionally powered off. |
| Retired | Asset has been permanently removed from active infrastructure. |

## 11. Asset Management Standards

- Assign unique identifiers to infrastructure assets.
- Maintain accurate hardware and software configuration records.
- Document virtual machine resource allocations.
- Record operating system versions and licensing information.
- Maintain current infrastructure service assignments.
- Document asset configuration changes.
- Monitor physical and virtual resource utilization.
- Review infrastructure dependencies before modifying or retiring assets.
- Remove sensitive identifiers and credentials from public documentation.
- Update inventory records following infrastructure deployment, modification, or retirement.

## 12. Inventory Management

This inventory represents the initial infrastructure planning baseline.

Inventory records will be updated as infrastructure assets are acquired, deployed, configured, validated, modified, or retired.

Detailed configuration records, implementation evidence, and operational procedures will be maintained in the appropriate infrastructure project repositories.

Sensitive asset information, including physical device serial numbers, product keys, credentials, and personal network identifiers, will not be published to public repositories.

## 13. Document Status

| Attribute | Value |
|---|---|
| Document Version | 1.0 |
| Organization | Learning Engineering Solutions (LES) |
| Project | Enterprise IT Home Lab |
| Document Owner | Infrastructure Administration |
| Document Status | Initial Asset Inventory Baseline |
| Implementation Status | Planning and Design |
| Validation Status | Pending |

## Deployed Infrastructure Records



### LES-DC01 — Primary Domain Controller

#### Asset Information

| Property | Value |
|---|---|
| Asset ID | LES-DC01 |
| Asset Type | Virtual Server |
| Organization | Learning Engineering Solutions |
| Responsible Department | Information Technology |
| Environment | Enterprise Home Lab |
| Implementation Phase | Phase 1 |
| Deployment Date | December 24, 2026 |
| Operational Status | Operational with documented limitations |
| Criticality | Critical |

#### Hardware and Virtualization

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation Pro |
| Operating System | Windows Server 2022 Standard Evaluation |
| CPU Allocation | 2 vCPUs |
| Memory Allocation | 4 GiB |
| Virtual Disk Capacity | 80 GiB |
| Disk Provisioning | Dynamically allocated |
| Virtual Storage Controller | NVMe |
| Firmware | UEFI |
| Secure Boot | Enabled |
| VMware Tools | Installed |
| Evaluation Expiration | June 21, 2027 |

#### Network Configuration

| Property | Value |
|---|---|
| Network Segment | LES-SRV |
| VMware Network | VMnet3 |
| Network Adapter | Ethernet0 |
| IPv4 Address | 10.50.20.10 |
| Prefix Length | /24 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | Not configured |
| IPv4 DNS Server | 10.50.20.10 |
| IPv6 DNS Server | ::1 |
| Address Assignment | Static |
| Network Profile | DomainAuthenticated |
| Internet Access | Isolated |

#### Installed Server Roles

| Role | Status |
|---|---|
| Active Directory Domain Services | Operational |
| DNS Server | Operational |
| Global Catalog | Operational |

#### Active Directory Configuration

| Property | Value |
|---|---|
| Forest | les.example.test |
| Domain | les.example.test |
| NetBIOS Name | LES |
| FQDN | LES-DC01.les.example.test |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Active Directory Site | Default-First-Site-Name |
| FSMO Roles | All five assigned |
| Domain Controller Type | Writable |

#### Operational Resource Baseline

Recorded December 24, 2026.

| Resource | Capacity | Utilization |
|---|---|---|
| CPU | 2 vCPUs | 2% |
| Memory | 4 GiB | 41.81% |
| System Volume | 79.37 GiB | 25.03% |
| Available Memory | 2.33 GiB | N/A |
| Available Storage | 59.50 GiB | N/A |

Resource utilization represents a point-in-time measurement.

#### Security and Health Status

| Component | Status |
|---|---|
| Microsoft Defender Antivirus | Enabled |
| Real-Time Protection | Enabled |
| Windows Firewall | Enabled |
| Essential Services | Running |
| DNS Diagnostics | Passed |
| SYSVOL | Available |
| NETLOGON | Available |
| WinRM Kerberos Authentication | Passed |
| DFS Replication State | Normal |
| DCDiag DFSREvent | Failed due to recorded startup errors |
| Storage Health | Healthy |

#### Outstanding Maintenance Items

| ID | Description | Status |
|---|---|---|
| MNT-DC01-001 | Monitor recurring DFS Replication startup errors | Open |
| MNT-DC01-002 | Monitor WinRM startup registration warnings | Open |
| MNT-DC01-003 | Monitor domain network identification persistence | Open |
| MNT-DC01-004 | Establish authoritative NTP synchronization | Deferred — Phase 2 |
| MNT-DC01-005 | Establish controlled patching connectivity | Deferred — Phase 2 |
| MNT-DC01-006 | Implement LDAP security hardening | Deferred — Phase 5 |
| MNT-DC01-007 | Evaluate VBS and Credential Guard | Deferred — Phase 5 |
| MNT-DC01-008 | Establish domain controller redundancy | Deferred — Phase 8 |
| MNT-DC01-009 | Implement system state backup and recovery | Deferred — Phase 8 |
| MNT-DC01-010 | Monitor Windows Server evaluation expiration | Open |

#### Related Documentation

- [Domain Controller Deployment](../docs/domain-controller-deployment.md)
- [Network Architecture](../docs/network-architecture.md)
- [Infrastructure Requirements](../docs/requirements.md)
- [Naming Conventions](../standards/naming-conventions.md)
- [Storage and Virtualization Standards](../standards/storage-and-virtualization-standards.md)

**Last Updated:** December 24, 2026