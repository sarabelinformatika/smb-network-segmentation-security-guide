# 01 — Scope, Threat Model, and Security Objectives

## Purpose

SMB is a business-critical protocol for file services, print workflows, application data, administration, clustering, and backup. The same reachability that makes it useful can also enable credential relay, unauthorized discovery, rapid encryption of shared data, and lateral movement. This guide treats SMB as an application flow that must be explicitly permitted rather than as an implicit property of the internal network.

The objective is not to eliminate SMB. It is to make every allowed SMB path attributable, necessary, protected, observable, and recoverable.

## In scope

- Windows Server and Windows client SMB 2.x and 3.x.
- Samba and NAS appliances that implement SMB.
- TCP 445 and, where deliberately deployed, SMB over QUIC.
- Active Directory, Kerberos, DNS, time, service identities, and group policy dependencies.
- User, server, management, backup, printer, scanner, IoT, guest, and legacy network zones.
- Share and filesystem permissions, signing, encryption, guest behavior, NTLM dependencies, auditing, and monitoring.
- Migration, exception handling, incident containment, backup, and recovery validation.

## Out of scope

- Public exposure of raw SMB over TCP 445.
- Instructions for exploitation, credential theft, evasion, or destructive testing.
- Product-specific high-availability design beyond the security boundaries that affect SMB.
- Replacement for vendor support or an environment-specific risk assessment.

## Threat model

Assume that any workstation, user identity, service identity, branch network, VPN client, printer, or application server can eventually be compromised. Security must continue to limit damage after that initial failure.

| Threat | Typical path | Required control outcome |
|---|---|---|
| Ransomware | Compromised user endpoint writes to reachable shares | Restrict reachable shares, least privilege, fast detection, recoverable copies |
| Credential relay | Unsigned or downgraded authentication path | Require signing where supported, prefer Kerberos, reduce NTLM |
| Lateral movement | Client-to-client or broad server-to-server TCP 445 | Default-deny inter-zone and host firewall policy |
| Data interception | SMB across untrusted or shared networks | SMB encryption, QUIC, VPN, or trusted private transport |
| Privilege abuse | Broad groups, nested access, shared admin identities | Named identities, tiering, reviewable ACLs, audited administration |
| Legacy compromise | SMB1, guest access, unsupported NAS or MFP | Isolated legacy zone, narrow exception, monitoring, retirement date |
| Backup compromise | Production credentials or broad network reach | Separate identities, network paths, immutable/offline recovery copies |

## Security objectives

1. **Deny by default.** TCP 445 is blocked between zones unless an approved business flow requires it.
2. **No peer-to-peer SMB.** Managed clients do not offer SMB to other client segments unless an explicitly owned function requires it.
3. **Named destinations.** Clients reach approved file-service IPs or service VIPs, not entire server subnets.
4. **Modern protocol.** SMB1 is removed or disabled; supported SMB 2/3 dialects are documented.
5. **Integrity and confidentiality.** Signing and encryption requirements are applied according to threat and compatibility evidence.
6. **Strong identity.** Kerberos and managed identities are preferred; guest and anonymous access are prohibited.
7. **Observable enforcement.** Firewall denies, SMB audit events, authentication events, share access, and policy drift are centrally monitored.
8. **Recoverability.** Protected backups and restoration exercises prove that segmentation does not prevent recovery.

## Non-objectives and common misconceptions

- A VLAN alone does not filter traffic.
- SMB encryption does not replace authorization or network segmentation.
- Signing protects integrity and helps resist relay; it does not make an over-permissive share safe.
- Removing SMB1 does not remove all NTLM dependencies.
- A green connectivity test does not prove that the correct user, protocol, and security properties were used.
- A backup that cannot be restored across the recovery network is not an operational control.

## Definition of done

The program is accepted only when the organization can produce:

- an owned asset and dependency inventory;
- a zone and data-flow diagram;
- an approved allowlist with sources, destinations, ports, identity context, purpose, and expiry;
- protocol and share-security baselines;
- evidence that prohibited paths fail;
- evidence that required paths work with intended identities;
- monitoring and response runbooks;
- a successful restore test; and
- a reviewed exception register.

Continue with [discovery and dependency mapping](02-discovery-dependency-mapping-and-data-classification.md) before designing firewall rules.
