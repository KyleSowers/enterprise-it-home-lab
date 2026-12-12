# Storage and Virtualization Standards

## 1. Purpose

This document establishes the storage management, virtualization configuration, resource allocation, virtual machine lifecycle, snapshot management, and backup standards for Learning Engineering Solutions (LES).

These standards support infrastructure reliability, performance, scalability, security, recoverability, and consistent administrative practices throughout the Enterprise IT Home Lab project.

## 2. Virtualization Environment

| Attribute | Configuration |
|---|---|
| Virtualization Platform | VMware Workstation Pro |
| Version | 26H1u1 |
| Build | 25688693 |
| Hypervisor Type | Type 2 |
| Host Operating System | Windows 11 Home |
| Host Processor | Intel Core Ultra 5 225F |
| Physical CPU Cores | 10 |
| Physical Memory | 16 GB DDR5 |
| Physical Storage | 1 TB NVMe SSD |
| Guest Architecture | x64 |

The virtualization environment will support multiple Windows and Linux operating systems within a single physical host.

Infrastructure deployment will occur progressively to accommodate physical resource limitations.

## 3. Storage Directory Architecture

All primary home lab resources will be organized under the following directory:

`C:\HomeLab`

### 3.1 Directory Structure

```text
C:\HomeLab
|-- VirtualMachines
|-- ISO
|   |-- Windows
|   |-- Linux
|   `-- Network
|-- Backups
|   |-- VirtualMachines
|   |-- SystemState
|   `-- Configurations
|-- Templates
|-- Tools
`-- Repositories
```

### 3.2 Directory Responsibilities

| Directory | Responsibility |
|---|---|
| VirtualMachines | Active virtual machine configuration and disk files |
| ISO | Operating system and infrastructure installation media |
| Backups | Virtual machine, system state, and configuration backups |
| Templates | Reusable virtual machine and infrastructure templates |
| Tools | Infrastructure administration and troubleshooting utilities |
| Repositories | Version-controlled infrastructure project repositories |

Active virtual machine files will remain on local storage and will not be stored within public Git repositories or actively synchronized cloud storage directories.

## 4. Virtual Machine Storage Standards

### 4.1 Virtual Machine Directory Naming

Each virtual machine will have a dedicated directory corresponding to its assigned hostname.

Naming format:

`C:\HomeLab\VirtualMachines\[HOSTNAME]`

Examples:

| Virtual Machine | Storage Directory |
|---|---|
| LES-DC01 | C:\HomeLab\VirtualMachines\LES-DC01 |
| LES-ENG-001 | C:\HomeLab\VirtualMachines\LES-ENG-001 |
| LES-FW01 | C:\HomeLab\VirtualMachines\LES-FW01 |
| LES-FS01 | C:\HomeLab\VirtualMachines\LES-FS01 |

Virtual machine configuration files, virtual disks, snapshots, and associated files will be managed through supported VMware administrative procedures.

### 4.2 VMware File Types

| File Extension | Purpose |
|---|---|
| .vmx | Virtual machine configuration |
| .vmdk | Virtual machine disk |
| .nvram | Virtual firmware configuration |
| .vmem | Virtual machine memory data |
| .vmsn | Virtual machine snapshot state |
| .vmsd | Snapshot metadata |
| .vmss | Suspended virtual machine state |
| .lck | Virtual machine file locking information |
| .log | Virtual machine operational logs |

Virtual machine files must not be manually deleted, renamed, or modified without understanding their dependencies and associated recovery procedures.

## 5. Virtual Disk Allocation Standards

Growable virtual disks will be used by default to reduce initial physical storage consumption.

| Allocation Type | Description |
|---|---|
| Growable | Physical storage consumption increases as data is written to the virtual disk. |
| Preallocated | Physical storage is allocated for the configured virtual disk capacity during creation. |

Growable virtual disks provide storage flexibility but require ongoing capacity monitoring.

The maximum configured capacity of a virtual disk does not represent its current physical storage consumption.

Deleting files within a guest operating system does not necessarily reduce the physical size of its virtual disk.

Virtual disk reclamation and compaction will be performed only through supported procedures.

### 5.1 Preliminary Virtual Disk Allocations

| Virtual Machine | Maximum Capacity | Allocation Type |
|---|---:|---|
| LES-DC01 | 80 GB | Growable |
| LES-ENG-001 | 80 GB | Growable |
| LES-FW01 | 20 GB | Growable |
| LES-DHCP01 | 60 GB | Growable |
| LES-FS01 | 160 GB | Growable |
| LES-LNX01 | 40 GB | Growable |
| LES-MON01 | 60 GB | Growable |
| LES-DC02 | 80 GB | Growable |
| LES-BKP01 | 120 GB | Growable |
| LES-AUT01 | 40 GB | Growable |
| **Total Planned Capacity** | **740 GB** | |

These allocations represent preliminary planning estimates and will be reviewed before each virtual machine deployment.

### 5.2 Operating System and Data Separation

Infrastructure systems hosting significant application or organizational data should use separate operating system and data disks where appropriate.

The planned file server will use the following preliminary disk configuration:

| Virtual Disk | Capacity | Purpose |
|---|---:|---|
| Disk 0 | 60 GB | Windows Server operating system |
| Disk 1 | 100 GB | Departmental and organizational file storage |

Separating operating system and data storage supports administrative organization, backup planning, storage expansion, and recovery procedures.

Separate virtual disks residing on the same physical storage device do not provide physical storage redundancy.

## 6. Physical Storage Capacity Management

### 6.1 Initial Storage Baseline

| Attribute | Capacity |
|---|---:|
| Physical Storage Capacity | 1 TB |
| Reported Storage Capacity | Approximately 930 GB |
| Initial Available Storage | Approximately 852 GB |
| Target Minimum Free Storage | Approximately 186 GB |
| Initial Additional Storage Budget | Approximately 666 GB |
| Planned Maximum Virtual Disk Capacity | 740 GB |

The initial storage baseline represents recorded planning values rather than continuously updated storage measurements.

### 6.2 Storage Capacity Thresholds

| Utilization | Status | Administrative Action |
|---|---|---|
| Below 70% | Normal | Continue routine monitoring. |
| 70% to below 80% | Warning | Review storage consumption and projected growth. |
| 80% to below 90% | High | Restrict unnecessary deployments and evaluate capacity expansion. |
| 90% or greater | Critical | Suspend nonessential storage-intensive activities and initiate corrective action. |

A minimum free storage target of approximately 20 percent will be maintained as an operational capacity guideline.

Storage evaluations must account for:

- Active virtual disks.
- Virtual machine snapshots.
- Backup files.
- Operating system installation media.
- Virtual machine templates.
- Log files.
- Temporary files.
- Host operating system requirements.

Additional storage purchases will be evaluated when actual infrastructure requirements exceed available capacity.

## 7. CPU Resource Allocation Standards

Virtual CPU resources will be assigned according to guest operating system requirements and infrastructure workloads.

| Attribute | Initial Standard |
|---|---|
| Physical CPU Cores | 10 |
| Initial Domain Controller vCPU Allocation | 2 |
| Initial Workstation vCPU Allocation | 2 |
| Total Initial Configured vCPUs | 4 |

Virtual CPU allocation does not represent exclusive ownership of physical CPU cores.

CPU resources are scheduled and shared between the host operating system and running virtual machines.

CPU overcommitment may be evaluated as infrastructure expands but must not negatively affect host stability or guest performance.

Virtual CPU allocations will be adjusted based on observed workload requirements rather than unnecessary resource assignment.

## 8. Memory Allocation Standards

### 8.1 Initial Memory Allocation

| Component | Memory |
|---|---:|
| Physical Host Memory | 16 GB |
| LES-DC01 | 4 GB |
| LES-ENG-001 | 4 GB |
| Total Initial Guest Memory Allocation | 8 GB |
| Remaining Nominal Host Memory | 8 GB |

Remaining physical memory must accommodate the host operating system, VMware Workstation Pro, background applications, and other system processes.

### 8.2 Memory Management Requirements

- Allocate sufficient memory to satisfy guest operating system requirements.
- Monitor host and guest memory utilization.
- Avoid sustained physical memory exhaustion.
- Investigate excessive paging and degraded system responsiveness.
- Shut down nonessential virtual machines when additional resources are required.
- Adjust guest memory allocations based on measured workload requirements.
- Evaluate physical memory expansion when concurrent infrastructure requirements exceed available capacity.

The initial physical memory capacity limits the number of virtual machines that can operate concurrently.

## 9. Virtual Machine Configuration Standards

### 9.1 Initial Domain Controller Configuration

| Attribute | Configuration |
|---|---|
| Virtual Machine Name | LES-DC01 |
| Guest Operating System | Windows Server 2022 Evaluation |
| Architecture | x64 |
| Virtual CPUs | 2 |
| Memory | 4 GB |
| Maximum Virtual Disk Capacity | 80 GB |
| Disk Allocation | Growable |
| Firmware | UEFI |
| Virtual Network | VMnet3 |
| Network Adapter Count | 1 |
| VMware Tools | Install Following OS Deployment |
| Deployment Status | Planned |

### 9.2 Initial Workstation Configuration

| Attribute | Configuration |
|---|---|
| Virtual Machine Name | LES-ENG-001 |
| Guest Operating System | Windows 11 Enterprise Evaluation |
| Architecture | x64 |
| Virtual CPUs | 2 |
| Memory | 4 GB |
| Maximum Virtual Disk Capacity | 80 GB |
| Disk Allocation | Growable |
| Firmware | UEFI |
| Secure Boot | Enabled |
| Virtual TPM | TPM 2.0 |
| Virtual Network | VMnet3 |
| Network Adapter Count | 1 |
| VMware Tools | Install Following OS Deployment |
| Deployment Status | Planned |

Windows 11 virtual machines will be configured to satisfy applicable operating system hardware and security requirements.

Virtual TPM and associated encryption configurations will be implemented using supported VMware procedures.

### 9.3 General Configuration Requirements

- Apply established virtual machine naming conventions.
- Maintain dedicated virtual machine storage directories.
- Assign appropriate guest operating system profiles.
- Configure only required virtual hardware.
- Use approved virtual network assignments.
- Install VMware Tools where supported.
- Disconnect unnecessary installation media following deployment.
- Review shared folders, clipboard sharing, and drag-and-drop functionality according to security requirements.
- Document virtual machine configuration changes.
- Validate virtual machine functionality following deployment.

## 10. Virtual Machine Lifecycle Management

Virtual machines will follow an established infrastructure lifecycle.

| Lifecycle Stage | Description |
|---|---|
| Planning | Define infrastructure requirements and resource allocations. |
| Provisioning | Create the virtual machine and configure virtual hardware. |
| Deployment | Install the operating system. |
| Configuration | Apply networking, security, and infrastructure service settings. |
| Validation | Verify functionality and acceptance criteria. |
| Operation | Perform routine administration and monitoring. |
| Maintenance | Apply updates, configuration changes, and corrective actions. |
| Recovery | Restore infrastructure following failures or configuration issues. |
| Retirement | Remove infrastructure following dependency and data retention reviews. |

Virtual machine lifecycle changes will be reflected in infrastructure inventory and project documentation.

## 11. Virtual Machine Power Management

| Power Operation | Intended Use |
|---|---|
| Power On | Start the virtual machine. |
| Shut Down Guest | Perform an orderly guest operating system shutdown. |
| Restart Guest | Perform an orderly guest operating system restart. |
| Suspend | Preserve the current virtual machine execution state. |
| Resume | Restore a previously suspended execution state. |
| Power Off | Immediately terminate virtual machine execution. |
| Reset | Immediately restart virtual machine execution. |

Orderly guest operating system shutdown and restart procedures will be used during normal administration.

Forced power operations will be reserved for troubleshooting situations where supported graceful operations are unavailable.

Virtual machines must be properly shut down before applicable maintenance, migration, or backup activities.

## 12. Snapshot Management Standards

Virtual machine snapshots capture a recoverable virtual machine state at a specific point in time.

Snapshots may be used to support:

- Pre-change recovery points.
- Operating system configuration testing.
- Infrastructure service installation.
- Security configuration testing.
- Software installation testing.
- Controlled troubleshooting exercises.

### 12.1 Snapshot Naming Convention

Naming format:

`[YYYY-MM-DD]-[CHANGE-DESCRIPTION]`

Examples:

- 2026-12-12-Pre-ADDS-Installation
- 2026-12-12-Pre-DNS-Configuration
- 2026-12-12-Pre-Security-Baseline

These names are illustrative examples and do not represent existing snapshots.

### 12.2 Snapshot Management Requirements

- Create snapshots only when justified by an implementation or recovery requirement.
- Document the purpose of each snapshot.
- Monitor snapshot storage consumption.
- Avoid unnecessary long-term snapshot retention.
- Review snapshots following successful change validation.
- Remove unnecessary snapshots through VMware Snapshot Manager.
- Do not manually delete snapshot disk files.
- Evaluate available storage before snapshot creation or consolidation.

Snapshots will not be considered a replacement for independent backups.

### 12.3 Domain Controller Snapshot Considerations

Domain controller snapshot restoration requires additional consideration because Active Directory maintains distributed directory state and replication information.

Snapshot rollback will not be used as a routine Active Directory recovery method.

Domain controller recovery will follow supported Active Directory backup and restoration procedures.

Virtualization safeguards, including VM-Generation ID support, will be evaluated before conducting domain controller recovery exercises.

## 13. Backup and Recovery Standards

### 13.1 Backup Categories

| Backup Type | Purpose |
|---|---|
| Virtual Machine Backup | Preserve virtual machine configuration and disk data. |
| System State Backup | Preserve supported Windows Server system components and directory services. |
| Configuration Backup | Preserve infrastructure configuration settings. |
| File-Level Backup | Preserve selected organizational files and directories. |
| Script and Documentation Backup | Preserve administrative scripts and technical documentation through version control and independent backup procedures. |

### 13.2 Backup Storage Locations

| Backup Category | Directory |
|---|---|
| Virtual Machine Backups | C:\HomeLab\Backups\VirtualMachines |
| System State Backups | C:\HomeLab\Backups\SystemState |
| Configuration Backups | C:\HomeLab\Backups\Configurations |

### 13.3 Backup Naming Convention

Naming format:

`[HOSTNAME]-[BACKUP-TYPE]-[YYYY-MM-DD]`

Examples:

- LES-DC01-SystemState-2026-12-12
- LES-FW01-Configuration-2026-12-12
- LES-FS01-FileBackup-2026-12-12

Additional timestamps or sequential identifiers will be included when multiple backups are created on the same date.

### 13.4 Backup Management Requirements

- Document backup scope and purpose.
- Verify successful backup completion.
- Maintain appropriate backup retention periods.
- Protect backup files against unauthorized access.
- Monitor backup storage consumption.
- Perform controlled restoration tests.
- Document recovery results and identified issues.
- Establish recovery objectives during disaster recovery implementation.

Backups stored on the same physical SSD provide limited logical recovery capabilities but do not protect against physical storage failure.

Independent backup storage will be evaluated during Phase 08.

## 14. Installation Media Management

Operating system installation media will be stored in the appropriate ISO directory.

Installation media must be obtained from authorized distribution sources and evaluated for integrity.

SHA-256 checksums will be recorded to identify unexpected file modifications.

### 14.1 Integrity Verification

PowerShell may be used to calculate installation media checksums:

```powershell
Get-FileHash -Path "C:\HomeLab\ISO\Windows\SERVER_EVAL_x64FRE_en-us.iso" -Algorithm SHA256
```

Recorded checksums will be compared against previously established integrity baselines or official publisher-provided checksums when available.

A locally generated checksum establishes a file integrity baseline but does not independently verify publisher authenticity.

Installation media, product keys, and licensing credentials will not be published to public repositories.

## 15. Resource Monitoring and Administration Tools

### 15.1 Host Administration Tools

| Tool | Purpose |
|---|---|
| Task Manager | Monitor CPU, memory, disk, and process utilization. |
| Resource Monitor | Investigate detailed system resource consumption. |
| Performance Monitor | Collect and analyze performance counters. |
| Event Viewer | Investigate system events and operational errors. |
| Disk Management | Review physical disk and volume configurations. |
| VMware Workstation Pro | Manage virtual machines and virtual hardware. |
| VMware Snapshot Manager | Manage virtual machine snapshots. |

### 15.2 PowerShell Administration Commands

| Command | Purpose |
|---|---|
| `Get-ComputerInfo` | Retrieve operating system and system information. |
| `Get-CimInstance Win32_Processor` | Retrieve processor configuration information. |
| `Get-CimInstance Win32_OperatingSystem` | Retrieve operating system and memory information. |
| `Get-PhysicalDisk` | Retrieve physical storage device information. |
| `Get-Disk` | Retrieve disk configuration information. |
| `Get-Volume` | Retrieve volume capacity and free storage information. |
| `Get-PSDrive -PSProvider FileSystem` | Review filesystem drive utilization. |
| `Get-Process` | Retrieve running process information. |
| `Get-Counter` | Retrieve system performance counter data. |
| `Get-WinEvent` | Retrieve Windows event log information. |
| `Get-FileHash` | Calculate file integrity checksums. |

These tools will be introduced during infrastructure deployment, performance monitoring, troubleshooting, and capacity management exercises.

## 16. Virtualization Security Standards

- Maintain isolation between enterprise virtual networks and personal infrastructure.
- Apply the principle of least privilege to administrative activities.
- Protect virtual machine configuration and disk files.
- Restrict unnecessary host-to-guest integration features.
- Maintain supported operating system and hypervisor updates.
- Protect virtual machine encryption credentials and recovery information.
- Prevent unauthorized virtual machine duplication or distribution.
- Exclude sensitive virtual machine files from public repositories.
- Review virtual machine network configurations before deployment.
- Document approved security configuration exceptions.

## 17. Configuration Management

Virtual machine resource allocations, storage configurations, network assignments, and operational settings will be maintained through established configuration management practices.

Changes to infrastructure configurations will be evaluated for their impact on performance, availability, security, storage capacity, and service dependencies.

Infrastructure inventories and technical documentation will be updated following approved configuration changes.

## 18. Document Status

| Attribute | Value |
|---|---|
| Document Version | 1.0 |
| Organization | Learning Engineering Solutions (LES) |
| Project | Enterprise IT Home Lab |
| Document Owner | Infrastructure Administration |
| Document Status | Initial Storage and Virtualization Standards Baseline |
| Implementation Status | Planning and Design |
| Validation Status | Pending |