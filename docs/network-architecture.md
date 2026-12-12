# Network Architecture and IP Addressing

## 1. Purpose

This document establishes the logical network architecture, subnet allocations, IP addressing standards, virtual network configurations, network segmentation requirements, and connectivity validation procedures for Learning Engineering Solutions (LES).

The network architecture is designed to support a scalable, secure, and manageable enterprise infrastructure within VMware Workstation Pro.

## 2. Network Design Objectives

- Establish centralized network administration.
- Support Windows and Linux infrastructure.
- Separate infrastructure resources according to their operational functions.
- Implement controlled communication between network segments.
- Support centralized DNS and DHCP services.
- Maintain isolation from personal and production networks.
- Support infrastructure monitoring and troubleshooting.
- Provide controlled external network connectivity.
- Support future infrastructure expansion and hybrid cloud integration.

## 3. Network Addressing Architecture

The enterprise environment will use private IPv4 address space defined by RFC 1918.

| Attribute | Configuration |
|---|---|
| Enterprise Address Space | 10.50.0.0/16 |
| Enterprise Subnet Mask | 255.255.0.0 |
| Standard Network Segment Prefix | /24 |
| Standard Network Segment Mask | 255.255.255.0 |
| Usable Addresses per /24 Subnet | 254 |
| Addressing Protocol | IPv4 |
| Address Assignment | Static and DHCP |
| Network Architecture | Segmented |
| Virtualization Platform | VMware Workstation Pro |

The enterprise address space represents the overall organizational address allocation. Individual network segments will use separate /24 subnets.

The proposed address space must be evaluated for conflicts with existing host, physical network, VPN, and VMware network configurations before implementation.

## 4. Network Segmentation

### 4.1 Planned Network Segments

| Network Name | VMware Network | Subnet | Planned Gateway | Purpose |
|---|---|---|---|---|
| LES-MGMT | VMnet2 | 10.50.10.0/24 | 10.50.10.1 | Infrastructure management |
| LES-SRV | VMnet3 | 10.50.20.0/24 | 10.50.20.1 | Server infrastructure |
| LES-CLIENT | VMnet4 | 10.50.30.0/24 | 10.50.30.1 | Employee workstations |
| LES-DMZ | VMnet5 | 10.50.40.0/24 | 10.50.40.1 | Segmented application and service infrastructure |
| LES-GUEST | VMnet6 | 10.50.50.0/24 | 10.50.50.1 | Isolated guest network |
| LES-WAN | VMnet8 | VMware Assigned | VMware Assigned | External network connectivity |

All network assignments are planned and remain subject to configuration validation.

### 4.2 Network Segment Responsibilities

| Network | Responsibility |
|---|---|
| LES-MGMT | Provide controlled access to infrastructure administration and management resources. |
| LES-SRV | Host domain controllers, file servers, Linux servers, monitoring systems, and other infrastructure services. |
| LES-CLIENT | Provide network connectivity for domain-joined employee workstations. |
| LES-DMZ | Provide an isolated segment for selected application and service infrastructure. |
| LES-GUEST | Provide isolated connectivity without unauthorized access to internal enterprise resources. |
| LES-WAN | Provide controlled external connectivity through VMware NAT and the planned enterprise firewall. |

Network segmentation will be implemented using separate VMware virtual networks and controlled routing.

The initial architecture does not require physical VLAN-capable networking equipment.

## 5. Logical Network Topology

The following topology represents the planned enterprise network following implementation of the network infrastructure phase.

```
External Network / Internet
            |
     VMware NAT - VMnet8
            |
         LES-FW01
            |
            |-- LES-MGMT   - VMnet2
            |   10.50.10.0/24
            |
            |-- LES-SRV    - VMnet3
            |   10.50.20.0/24
            |
            |-- LES-CLIENT - VMnet4
            |   10.50.30.0/24
            |
            |-- LES-DMZ    - VMnet5
            |   10.50.40.0/24
            |
            `-- LES-GUEST  - VMnet6
                10.50.50.0/24
```

LES-FW01 will provide controlled routing, firewall enforcement, and network address translation where appropriate.

The DMZ represents a simulated enterprise security segment and will not be directly exposed to the public internet.

## 6. IP Address Allocation Standards

The following allocation standard will be applied to internal /24 network segments where applicable.

| Host Address Range | Allocation |
|---|---|
| .0 | Network address |
| .1 - .9 | Gateways and network infrastructure |
| .10 - .49 | Static infrastructure assignments |
| .50 - .99 | Reserved static assignments |
| .100 - .199 | Dynamic DHCP address pool |
| .200 - .254 | Reserved for future expansion |
| .255 | Broadcast address |

Static IP addresses will be assigned to infrastructure systems requiring predictable network connectivity.

DHCP will primarily support client devices and other systems that do not require manually configured static addresses.

Static assignments must not conflict with active DHCP address pools.

## 7. Planned Infrastructure IP Assignments

| Hostname | Network | IP Address | Assignment Type |
|---|---|---|---|
| LES-FW01 | LES-MGMT | 10.50.10.1 | Static |
| LES-FW01 | LES-SRV | 10.50.20.1 | Static |
| LES-FW01 | LES-CLIENT | 10.50.30.1 | Static |
| LES-FW01 | LES-DMZ | 10.50.40.1 | Static |
| LES-FW01 | LES-GUEST | 10.50.50.1 | Static |
| LES-DC01 | LES-SRV | 10.50.20.10 | Static |
| LES-DC02 | LES-SRV | 10.50.20.11 | Static |
| LES-DHCP01 | LES-SRV | 10.50.20.12 | Static |
| LES-FS01 | LES-SRV | 10.50.20.20 | Static |
| LES-APP01 | LES-SRV | 10.50.20.21 | Static |
| LES-LNX01 | LES-SRV | 10.50.20.30 | Static |
| LES-MON01 | LES-SRV | 10.50.20.40 | Static |
| LES-BKP01 | LES-SRV | 10.50.20.41 | Static |
| LES-AUT01 | LES-SRV | 10.50.20.42 | Static |

LES-FW01 will also require an external network interface connected to LES-WAN. Its external IP configuration will be determined during firewall implementation.

Additional infrastructure IP assignments will be documented before deployment.

## 8. Phase 01 Initial Network Configuration

Phase 01 will establish the foundational Windows enterprise infrastructure before implementing routing, firewall services, and centralized DHCP.

### 8.1 Initial Virtual Network

| Attribute | Configuration |
|---|---|
| Logical Network Name | LES-SRV |
| VMware Virtual Network | VMnet3 |
| Network Type | Custom Host-Only |
| Subnet | 10.50.20.0/24 |
| Subnet Mask | 255.255.255.0 |
| VMware DHCP Service | Disabled |
| Host Virtual Network Adapter | Disabled |
| Default Gateway | Not Configured |
| External Connectivity | Disabled |

The initial virtual network will provide isolated communication between the domain controller and the domain-joined workstation.

Temporary external connectivity for operating system updates or software installation must be controlled and documented.

### 8.2 Initial Domain Controller Configuration

| Attribute | Configuration |
|---|---|
| Hostname | LES-DC01 |
| Operating System | Windows Server 2022 Evaluation |
| Virtual Network | VMnet3 |
| IPv4 Address | 10.50.20.10 |
| Subnet Mask | 255.255.255.0 |
| Prefix Length | /24 |
| Default Gateway | Not Configured |
| Preferred DNS Server | 10.50.20.10 |
| Alternate DNS Server | Not Configured |
| Address Assignment | Static |
| Active Directory Domain | les.example.test |

### 8.3 Initial Workstation Configuration

| Attribute | Configuration |
|---|---|
| Hostname | LES-ENG-001 |
| Operating System | Windows 11 Enterprise Evaluation |
| Virtual Network | VMnet3 |
| IPv4 Address | 10.50.20.100 |
| Subnet Mask | 255.255.255.0 |
| Prefix Length | /24 |
| Default Gateway | Not Configured |
| Preferred DNS Server | 10.50.20.10 |
| Alternate DNS Server | Not Configured |
| Address Assignment | Temporary Static |
| Planned Domain Membership | les.example.test |

The workstation will initially operate on the server network to support domain join and Active Directory validation.

During Phase 02, the workstation will be migrated to LES-CLIENT and configured to receive network settings through DHCP.

The temporary static workstation address must be removed before any overlapping DHCP address pool is activated.

## 9. DNS Architecture

Active Directory-integrated DNS will provide centralized internal name resolution and domain service discovery.

| Attribute | Configuration |
|---|---|
| Internal DNS Namespace | les.example.test |
| Initial DNS Server | LES-DC01 |
| Initial DNS Server Address | 10.50.20.10 |
| Additional DNS Server | LES-DC02 |
| Additional DNS Server Address | 10.50.20.11 |
| DNS Zone Type | Active Directory-Integrated |
| Dynamic Updates | Secure Only |
| External DNS Forwarding | Planned for Phase 02 |
| Reverse Lookup Zones | Planned |

Domain-joined systems will use authorized internal DNS servers for name resolution.

Public DNS servers will not be configured directly as alternate DNS servers on domain-joined clients.

External DNS resolution will be implemented through approved DNS forwarding or recursive resolution after controlled external connectivity is established.

## 10. DHCP Architecture

Centralized DHCP services will be implemented during Phase 02.

### 10.1 Planned Client DHCP Scope

| Attribute | Configuration |
|---|---|
| DHCP Server | LES-DHCP01 |
| Scope Name | LES-CLIENT |
| Network | 10.50.30.0/24 |
| Subnet Mask | 255.255.255.0 |
| Starting IP Address | 10.50.30.100 |
| Ending IP Address | 10.50.30.199 |
| Default Gateway | 10.50.30.1 |
| Primary DNS Server | 10.50.20.10 |
| Secondary DNS Server | 10.50.20.11 when operational |
| DNS Domain Name | les.example.test |
| Proposed Lease Duration | 8 Days |
| DHCP Relay | Required |

### 10.2 DHCP Configuration Standards

- Authorize the Windows DHCP server in Active Directory.
- Prevent overlapping DHCP scopes and static IP assignments.
- Disable VMware DHCP services on enterprise-managed network segments.
- Configure DHCP relay where clients and the DHCP server reside on separate routed networks.
- Validate DHCP lease allocation and renewal.
- Document DHCP reservations, exclusions, and scope modifications.
- Configure additional network scopes according to operational and security requirements.

VMware DHCP services may remain enabled on the VMware NAT network where required for external connectivity.

Guest network DHCP and DNS services will be designed separately to prevent unnecessary access to internal enterprise services.

## 11. Routing and Firewall Architecture

LES-FW01 will provide controlled communication between enterprise network segments.

### 11.1 Routing Requirements

- Provide routing between authorized enterprise network segments.
- Establish default gateways for internal network segments.
- Support DHCP relay between client networks and centralized DHCP services.
- Provide controlled external network connectivity.
- Support network troubleshooting and traffic analysis.

### 11.2 Firewall Policy Objectives

| Source Network | Destination Network | Planned Access |
|---|---|---|
| LES-MGMT | Internal Infrastructure | Authorized administrative traffic |
| LES-CLIENT | LES-SRV | Required authentication, DNS, file, and application services |
| LES-CLIENT | LES-MGMT | Denied unless explicitly authorized |
| LES-SRV | LES-WAN | Approved outbound services |
| LES-DMZ | LES-SRV | Denied by default; explicitly approved exceptions only |
| LES-GUEST | Internal Networks | Denied |
| LES-GUEST | LES-WAN | Controlled external access |
| LES-WAN | Internal Networks | Unsolicited inbound connections denied |

Firewall policies will follow the principle of least privilege.

Required service ports, protocols, traffic directions, and exceptions will be documented during implementation.

## 12. VMware Virtual Network Standards

| VMware Network | Network Type | VMware DHCP | Host Adapter |
|---|---|---|---|
| VMnet2 | Custom Host-Only | Disabled | Disabled by default |
| VMnet3 | Custom Host-Only | Disabled | Disabled by default |
| VMnet4 | Custom Host-Only | Disabled | Disabled by default |
| VMnet5 | Custom Host-Only | Disabled | Disabled by default |
| VMnet6 | Custom Host-Only | Disabled | Disabled by default |
| VMnet8 | NAT | As Required | VMware Default |

Host virtual network adapters may be enabled when required for approved management or troubleshooting activities.

Bridged networking will not be used by default because it could expose simulated enterprise services directly to the physical network.

VMware virtual network configurations must be reviewed before infrastructure deployment.

## 13. Network Administration and Troubleshooting Tools

### 13.1 Windows Command-Line Tools

| Command | Purpose |
|---|---|
| `ipconfig /all` | Display detailed network adapter and IP configuration. |
| `ipconfig /release` | Release a DHCP-assigned IPv4 address. |
| `ipconfig /renew` | Request renewal of a DHCP lease. |
| `ipconfig /flushdns` | Clear the local DNS resolver cache. |
| `ping` | Test ICMP connectivity. |
| `nslookup` | Perform DNS queries. |
| `tracert` | Identify network routing paths. |
| `arp -a` | Display the local ARP cache. |
| `route print` | Display the system routing table. |
| `netstat -ano` | Display network connections, listening ports, and process identifiers. |

### 13.2 PowerShell Network Administration

| Command | Purpose |
|---|---|
| `Get-NetAdapter` | Display network adapter information. |
| `Get-NetIPAddress` | Display configured IP addresses. |
| `Get-NetIPConfiguration` | Display network configuration details. |
| `Get-DnsClientServerAddress` | Display configured DNS servers. |
| `Resolve-DnsName` | Perform DNS resolution queries. |
| `Test-NetConnection` | Test network connectivity and TCP service availability. |
| `Get-NetRoute` | Display routing table information. |
| `Get-NetTCPConnection` | Display TCP connections and listening endpoints. |

### 13.3 Network Analysis Tools

| Tool | Purpose |
|---|---|
| VMware Virtual Network Editor | Configure and manage VMware virtual networks. |
| Windows Defender Firewall | Configure and investigate host-level firewall policies. |
| Wireshark | Capture and analyze authorized network traffic. |
| DNS Manager | Administer and troubleshoot Windows DNS services. |
| DHCP Manager | Administer DHCP scopes, leases, reservations, and options. |

Network administration tools will be introduced progressively during infrastructure implementation and troubleshooting exercises.

## 14. Network Validation Requirements

| ID | Validation Requirement | Status |
|---|---|---|
| NV-01 | Verify that proposed network subnets do not conflict with existing network configurations. | Pending |
| NV-02 | Verify VMware virtual network assignments and subnet configurations. | Pending |
| NV-03 | Verify static IP configurations on infrastructure systems. | Pending |
| NV-04 | Verify connectivity between authorized systems on the same network segment. | Pending |
| NV-05 | Verify internal DNS name resolution and domain service discovery. | Pending |
| NV-06 | Verify successful domain join and domain authentication. | Pending |
| NV-07 | Verify DHCP lease allocation and renewal. | Pending |
| NV-08 | Verify authorized inter-network routing. | Pending |
| NV-09 | Verify firewall enforcement and unauthorized traffic restrictions. | Pending |
| NV-10 | Verify controlled external network connectivity. | Pending |
| NV-11 | Verify guest network isolation. | Pending |
| NV-12 | Verify that enterprise services are not unintentionally exposed to the physical network. | Pending |

Validation results will be documented with appropriate commands, configuration evidence, screenshots, and troubleshooting records.

## 15. Network Configuration Management

Network configuration changes will be evaluated and documented before implementation.

Changes to IP addressing, DNS settings, DHCP scopes, routing configurations, firewall policies, and VMware virtual networks must be reviewed for potential infrastructure impacts.

Network documentation and infrastructure inventories will be updated following approved configuration changes.

## 16. Document Status

| Attribute | Value |
|---|---|
| Document Version | 1.0 |
| Organization | Learning Engineering Solutions (LES) |
| Project | Enterprise IT Home Lab |
| Document Owner | Infrastructure Administration |
| Document Status | Initial Network Architecture Baseline |
| Implementation Status | Planned |
| Validation Status | Pending |