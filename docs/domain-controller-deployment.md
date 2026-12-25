# Active Directory Domain Controller Deployment

## 1. Project Overview

| Property | Value |
|---|---|
| Organization | Learning Engineering Solutions (LES) |
| Project | Enterprise Windows Infrastructure |
| Implementation Phase | Phase 1 |
| Server | LES-DC01 |
| Deployment Date | December 24, 2026 |
| Deployment Status | Operational with documented limitations |
| Environment | Isolated enterprise home lab |

## 2. Implementation Objectives

- Establish a centralized enterprise identity management infrastructure.
- Deploy Active Directory Domain Services.
- Establish an Active Directory forest and domain.
- Deploy integrated DNS services.
- Validate domain controller functionality.
- Investigate and remediate operational issues.
- Establish a documented operational baseline.

## 3. Requirements Traceability

| Requirement | Description | Status |
|---|---|---|
| BR-01 | Centralized identity and authentication | Partially fulfilled |
| TR-01 | Active Directory Domain Services | Implemented |
| TR-02 | Domain Name System | Implemented |

End-to-end employee authentication and workstation domain membership will be validated during subsequent implementation activities.

## 4. Server Configuration

| Component | Configuration |
|---|---|
| Hostname | LES-DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Virtualization Platform | VMware Workstation Pro |
| Processor Allocation | 2 vCPUs |
| Memory Allocation | 4 GB |
| Virtual Disk | 80 GB, dynamically allocated |
| Firmware | UEFI |
| Secure Boot | Enabled |
| VMware Tools | Installed |
| Evaluation Expiration | June 21, 2027 |

## 5. Network Configuration

| Property | Configuration |
|---|---|
| Network Segment | LES-SRV |
| Virtual Network | VMnet3 |
| Network Address | 10.50.20.0/24 |
| IPv4 Address | 10.50.20.10 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | Not configured |
| IPv4 DNS Server | 10.50.20.10 |
| IPv6 DNS Server | ::1 |
| DHCP | Disabled |
| Network Profile | DomainAuthenticated |
| Internet Connectivity | Intentionally isolated |

The server operates within an isolated virtual network. External connectivity will be introduced through controlled routing and firewall infrastructure during Phase 2.

## 6. Active Directory Configuration

| Property | Configuration |
|---|---|
| Forest | les.example.test |
| Root Domain | les.example.test |
| NetBIOS Name | LES |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Domain Controller | LES-DC01 |
| Global Catalog | Enabled |
| Writable Domain Controller | Yes |
| Active Directory Site | Default-First-Site-Name |

### 6.1 FSMO Role Assignment

All five Flexible Single Master Operations roles are assigned to LES-DC01.

| FSMO Role | Assigned Server |
|---|---|
| Schema Master | LES-DC01 |
| Domain Naming Master | LES-DC01 |
| PDC Emulator | LES-DC01 |
| RID Master | LES-DC01 |
| Infrastructure Master | LES-DC01 |

## 7. DNS Configuration

The DNS Server role was installed during domain controller promotion.

The following Active Directory-integrated forward lookup zones were established:

- les.example.test
- _msdcs.les.example.test

Successful validation included:

- Domain controller hostname resolution.
- Domain root A record resolution.
- LDAP SRV record resolution.
- Domain controller discovery.
- DNS record registration diagnostics.

## 8. Deployment Procedure

The implementation included the following activities:

1. Provisioned the Windows Server virtual machine.
2. Installed Windows Server 2022.
3. Installed VMware Tools.
4. Validated virtual hardware and operating system configuration.
5. Configured static IPv4 addressing.
6. Activated the Windows Server evaluation license.
7. Installed available operating system and antivirus updates.
8. Restored network isolation following patching.
9. Verified the server hostname.
10. Installed Active Directory Domain Services and management tools.
11. Executed forest installation prerequisite validation.
12. Promoted LES-DC01 to a domain controller.
13. Established the forest, domain and integrated DNS infrastructure.
14. Validated Active Directory, DNS and supporting services.
15. Investigated operational warnings and configuration issues.
16. Established the operational baseline.

### 8.1 AD DS Installation

```powershell
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools
```

### 8.2 Forest Prerequisite Validation

```powershell
Test-ADDSForestInstallation `
    -DomainName "les.example.test" `
    -DomainNetbiosName "LES" `
    -InstallDns
```

### 8.3 Domain Controller Promotion

```powershell
Install-ADDSForest `
    -DomainName "les.example.test" `
    -DomainNetbiosName "LES" `
    -InstallDns
```

Directory Services Restore Mode credentials are excluded from repository documentation.

## 9. Troubleshooting and Corrective Actions

### 9.1 DNS Client Configuration

**Finding:** Following domain controller promotion, the IPv4 DNS client configuration referenced the loopback address.

**Corrective action:** Standardized the IPv4 DNS client configuration to the server's assigned static IPv4 address.

```powershell
Set-DnsClientServerAddress `
    -InterfaceAlias "Ethernet0" `
    -ServerAddresses "10.50.20.10"

nltest /dsregdns
```

**Outcome:** Domain A records and LDAP SRV records resolved successfully. DNS record registration diagnostics passed.

### 9.2 WinRM Service Principal Names

**Finding:** System Event 10154 reported WinRM SPN registration failures with Error 1355.

**Investigation:** Both WSMAN SPNs were initially absent from the domain controller computer account.

**Corrective action:** Registered the missing SPNs after checking for existing registrations.

```powershell
setspn -S WSMAN/LES-DC01 LES-DC01

setspn -S WSMAN/LES-DC01.les.example.test LES-DC01
```

**Outcome:** Both SPNs persisted across server restarts. Kerberos-authenticated WinRM connectivity tests passed.

**Remaining limitation:** Startup registration warnings have recurred despite successful SPN registration and subsequent WinRM functionality.

### 9.3 Network Location Awareness

**Finding:** The domain controller classified its network as an unidentified Public network following startup.

**Investigation:**

- Verified essential Windows services.
- Validated IPv4 and IPv6 LDAP connectivity.
- Verified domain controller discovery.
- Reviewed network identification events.
- Examined Windows service dependencies.
- Correlated service startup and DNS initialization events.
- Restarted the network adapter to trigger network reassessment.

The adapter restart restored the DomainAuthenticated network profile, but the issue returned after a server restart.

**Suspected cause:** Network identification occurred before Active Directory and DNS were fully available.

**Corrective action:** Exported the existing NLA registry configuration and configured persistent domain detection.

```powershell
New-ItemProperty `
    -Path "HKLM:\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters" `
    -Name "AlwaysExpectDomainController" `
    -PropertyType DWord `
    -Value 1 `
    -Force
```

**Outcome:** The DomainAuthenticated network profile was automatically established following the subsequent server restart.

**Rollback procedure:**

```powershell
Remove-ItemProperty `
    -Path "HKLM:\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters" `
    -Name "AlwaysExpectDomainController"
```

Continued monitoring is required to establish long-term persistence.

### 9.4 DNS Initialization Delay

**Finding:** DNS Event 4013 indicated that DNS Server was waiting for Active Directory initial synchronization.

**Outcome:** DNS initialization completed automatically, and both Active Directory-integrated DNS zones loaded successfully.

No initial synchronization safeguards were disabled.

### 9.5 DFS Replication Startup Errors

**Finding:** DFS Replication reported startup errors, including Events 1202 and 6016.

The latest observed startup failure reported Error 160.

**Investigation:**

- Reviewed DFS Replication event logs.
- Verified SYSVOL and NETLOGON availability.
- Verified DFS Replication service status.
- Queried the replicated folder state.
- Reviewed subsequent recovery events.

**Observed recovery timeline:**

| Time | Event | Description |
|---|---|---|
| 22:19:21 | 1004 | DFS Replication service started |
| 22:19:48 | 1202 | Domain controller communication failed |
| 22:24:48 | 1206 | Domain controller communication restored |
| 22:24:48 | 1210 | RPC listener established |

**Outcome:** DFS Replication recovered automatically within five minutes. The SYSVOL replicated folder reported State 4 (Normal).

The exact cause of Error 160 remains unconfirmed. No additional DFS Replication configuration changes were introduced.

## 10. Operational Baseline

Baseline established on December 24, 2026.

### 10.1 Resource Utilization

| Resource | Capacity | Available | Utilization |
|---|---|---|---|
| CPU | 2 vCPUs | N/A | 2% |
| Memory | 4 GiB | 2.33 GiB | 41.81% |
| System Volume | 79.37 GiB | 59.50 GiB | 25.03% |

These measurements represent point-in-time observations rather than sustained performance or load testing.

### 10.2 Essential Services

| Service | Status | Startup Type |
|---|---|---|
| NTDS | Running | Automatic |
| DNS | Running | Automatic |
| Netlogon | Running | Automatic |
| DFSR | Running | Automatic |
| KDC | Running | Automatic |
| W32Time | Running | Automatic |
| WinRM | Running | Automatic |
| NlaSvc | Running | Automatic |

### 10.3 Endpoint Protection

| Component | Status |
|---|---|
| Antimalware Service | Enabled |
| Antivirus | Enabled |
| Real-Time Protection | Enabled |
| Antivirus Signature Age | 1 day |
| Last Signature Update | December 23, 2026 |
| Windows Firewall Profiles | Enabled |
| System Volume Health | Healthy |

## 11. Acceptance Testing

| Validation | Result |
|---|---|
| Forest creation | Passed |
| Domain creation | Passed |
| Domain controller promotion | Passed |
| Global Catalog availability | Passed |
| FSMO role assignment | Passed |
| Domain controller discovery | Passed |
| IPv4 LDAP connectivity | Passed |
| IPv6 LDAP connectivity | Passed |
| DNS hostname resolution | Passed |
| DNS SRV record resolution | Passed |
| DNS record registration diagnostics | Passed |
| SYSVOL availability | Passed |
| NETLOGON availability | Passed |
| WinRM Kerberos connectivity | Passed |
| Domain network identification | Passed after corrective action |
| Essential service availability | Passed |
| DFS Replication current state | Normal |
| DCDiag DFSREvent test | Failed due to recorded startup errors |
| Multi-domain-controller replication | Not yet testable |
| Workstation domain authentication | Pending |

## 12. Outstanding Risks and Limitations

| Risk or Limitation | Planned Action |
|---|---|
| Recurring DFS Replication startup errors | Monitor recovery and investigate recurrence |
| WinRM startup registration warnings | Monitor subsequent startup events |
| Network identification persistence | Validate during future restarts |
| External NTP unavailable | Implement controlled connectivity during Phase 2 |
| Restricted operating system patching | Establish controlled update connectivity during Phase 2 |
| LDAP signing not required | Evaluate and enforce during Phase 5 |
| LDAP channel binding not explicitly configured | Evaluate during Phase 5 |
| Virtualization-based security not enabled | Evaluate during Phase 5 |
| Single domain controller | Deploy additional domain controller during Phase 8 |
| Production-grade backup and recovery | Implement during Phase 8 |
| Windows Server evaluation expiration | Track licensing and expiration requirements |

## 13. Administrative Tools and Technical Skills

The deployment involved practical application of:

- VMware Workstation Pro
- Windows Server administration
- Active Directory Domain Services
- DNS Server administration
- PowerShell
- Windows Registry administration
- Windows Event Log analysis
- Windows service dependency analysis
- Kerberos authentication
- Service Principal Name management
- Network Location Awareness
- DFS Replication
- Domain Controller Diagnostics
- TCP/IP troubleshooting
- Infrastructure performance baselining
- Change management and rollback planning
- Root cause analysis

## 14. Operational Conclusion

LES-DC01 has been successfully deployed as the first domain controller for Learning Engineering Solutions.

Active Directory, integrated DNS, domain discovery, SYSVOL, NETLOGON and supporting services have been validated.

The server is operational within the isolated enterprise lab environment. Outstanding startup warnings and infrastructure limitations remain documented for monitoring and future remediation.

## 15. Next Implementation Activities

- Establish the organizational unit hierarchy.
- Create departmental security groups.
- Establish administrative account separation.
- Configure initial directory objects.
- Deploy the first Windows client workstation.
- Validate domain membership and authentication.
- Implement initial Group Policy configurations.