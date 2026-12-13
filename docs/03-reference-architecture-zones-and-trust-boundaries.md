# 03 — Reference Architecture, Zones, and Trust Boundaries

## Design principle

Segment by trust, function, data sensitivity, and operational dependency. Subnet boundaries should make intended policy understandable; they must not be used as a substitute for identity, host security, or share authorization.

## Recommended zones

### User endpoint zone

Contains managed desktops, laptops, VDI, and RDS session hosts. Endpoints act as SMB clients. Inbound SMB server capability should be disabled or blocked unless a documented business function requires it. Separate privileged administration workstations from normal user devices.

### File-service zone

Contains Windows file servers, Samba systems, clustered file-service nodes, DFS targets, and managed NAS appliances. Permit inbound SMB only from approved client/application zones and narrow destination sets. Management must enter through the management plane, not through broad user reachability.

### Application zone

Contains systems that read or write file shares as part of a business workflow. Separate interactive users from service-to-service flows. Rules should identify application hosts and file-service destinations, and application ACLs should use managed service identities.

### Management zone

Contains bastions, privileged access workstations, management servers, configuration systems, and monitoring platforms. Administrative shares, remote management, and elevated sessions originate here. Normal user zones must not reach administrative interfaces.

### Backup and recovery zone

Contains backup servers, repositories, media servers, isolated recovery infrastructure, and immutable or offline copies. Production systems receive only the minimum backup traffic. Backup identities are not general domain administrators, and recovery access is separately controlled.

### Print, scan, and IoT zone

Contains MFPs, scanners, cameras, appliances, and embedded systems. These devices are higher-risk clients and should not browse or reach general workstation or server networks. If scan-to-folder is unavoidable, restrict one device to one destination and one drop share with a dedicated identity.

### Legacy zone

Contains systems that cannot meet signing, encryption, authentication, or support requirements. The zone exists to contain risk while the dependency is removed. It should have stronger monitoring, smaller allowlists, no Internet access unless required, and explicit expiry.

### Guest and untrusted zones

Guest Wi-Fi, contractor devices, and unmanaged endpoints must not have direct SMB reachability to internal services. Provide controlled alternatives such as managed virtual desktops, published applications, secure portals, VPN/ZTNA with posture checks, or SMB over QUIC where supported and approved.

## Trust boundaries

Document each boundary as a policy enforcement point:

| Boundary | Primary enforcement | Secondary enforcement |
|---|---|---|
| User → file service | L3/L4 firewall allowlist | File-server host firewall and share ACL |
| User → user | Network isolation | Endpoint firewall inbound deny |
| Application → file service | Named host/service rule | Service identity and share ACL |
| IoT → drop share | Per-device source and fixed destination | Write-limited identity, scheduled ingestion |
| Management → server | Bastion/PAW policy | Host firewall, MFA, privileged identity |
| Server → backup | Dedicated backup path | Repository ACL, separate credential, immutability |
| Remote → file service | QUIC/VPN/ZTNA gateway | Device identity, user identity, endpoint posture |

## East-west versus north-south control

Perimeter firewalls do not control lateral traffic that remains inside one flat subnet. Use routed VLANs, distributed firewalls, host firewalls, private VLANs, switch ACLs, microsegmentation agents, or a combination appropriate to the environment.

The design must make the following paths impossible by default:

- client to client on TCP 445;
- IoT/print to user networks;
- user endpoints to backup repositories;
- file servers to arbitrary workstations;
- legacy systems to unrelated server zones;
- any internal system to Internet TCP 445; and
- guest/unmanaged networks to internal SMB services.

## Availability considerations

Do not route cluster heartbeat, storage replication, backup, management, and user SMB over an undifferentiated network merely because the same servers participate. Separate logical or physical paths when performance, failure domain, or trust requirements differ.

Segmentation components become production dependencies. Design firewall high availability, configuration backup, out-of-band access, logging capacity, and recovery rules before enforcement.

## Architecture evidence

Maintain:

- logical zone diagram;
- physical or virtual enforcement-point diagram;
- IP/subnet and routing inventory;
- DNS, Kerberos, DC, time, DFS, cluster, and backup dependencies;
- approved data-flow matrix;
- policy ownership and review date; and
- emergency and recovery access paths.

The example [network-zone model](../examples/network-zones.example.yaml) is a starting point, not a deployable configuration. Continue with [routing and firewall policy design](04-vlan-routing-firewall-and-policy-design.md).
