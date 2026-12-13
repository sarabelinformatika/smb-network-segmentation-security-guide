# 02 — Discovery, Dependency Mapping, and Data Classification

## Why discovery comes first

Broad SMB access often survives because no one knows which systems still use it. Enforcing segmentation before collecting evidence can break scanners, application imports, backup jobs, cluster operations, profile containers, service accounts, or disaster-recovery procedures. Conversely, copying every observed flow into an allowlist preserves accidental exposure.

Discovery must identify both **observed** and **approved** dependencies. They are not the same set.

## Inventory model

Record at least the following for every SMB-capable asset:

| Field | Example questions |
|---|---|
| Owner | Who approves change and accepts risk? |
| Platform | Windows, Samba, NAS, appliance, printer, hypervisor? |
| Support state | Current OS/firmware and vendor support date? |
| Network identity | Stable IP, DNS name, VIP, cluster name, interfaces? |
| Zone | User, file service, application, management, backup, IoT, legacy? |
| SMB role | Client, server, both, or unused? |
| Shares | Business purpose, data owner, classification, access groups? |
| Authentication | Kerberos, NTLM, local account, guest, certificate-assisted QUIC? |
| Security properties | Dialect, signing, encryption, multichannel, QUIC? |
| Dependencies | DNS, DC, KDC proxy, DFS, witness, backup, monitoring? |
| Recovery | Backup source, repository, RPO, RTO, restore path? |

Use the [architecture workbook](../templates/architecture-workbook.md) and [share-access register](../templates/share-access-register.md) to make ownership explicit.

## Evidence sources

Use multiple sources because no single observation point is complete:

- Windows `Get-SmbSession`, `Get-SmbConnection`, `Get-SmbShare`, and `Get-SmbServerConfiguration`.
- Samba configuration, `testparm`, `smbstatus`, system logs, and host firewall state.
- NAS connection logs, share inventory, audit policy, and firmware information.
- Firewall, NetFlow/IPFIX, switch telemetry, EDR, SIEM, DNS, and authentication logs.
- Application configuration, scheduled tasks, services, scripts, GPOs, DFS namespaces, and backup jobs.
- Interviews with data owners and support teams.

Run the included scripts during representative business periods. A quiet weekend sample will miss month-end accounting, payroll, backups, archival jobs, and maintenance tasks.

## Flow record

Every candidate dependency should become a structured record:

```text
Source zone and asset → destination service/IP → transport/port
Identity or service account → share/path → operation (read/write/admin)
Business owner → purpose → frequency → criticality
Observed evidence → approved? → exception? → expiry
```

Resolve cluster names and DFS targets to their actual node and namespace dependencies. Do not write rules only for a friendly alias when traffic terminates on several addresses.

## Data classification

Segmentation depth and encryption requirements depend on the data, not just the server type.

| Class | Example | Minimum expectation |
|---|---|---|
| Public | Published installers or public documents | Integrity, controlled publishing, monitored access |
| Internal | General team documents | Authenticated access, least privilege, segmented service |
| Confidential | Contracts, financial and HR data | Restricted groups, encryption where appropriate, detailed audit |
| Highly restricted | Credentials, regulated records, security evidence | Dedicated shares/zones, strong encryption, privileged workflow, enhanced monitoring |

Avoid placing radically different classifications and trust models on one unrestricted file server. Separate shares, service identities, and sometimes server instances when control requirements differ materially.

## Dependency validation

For each observed flow, ask:

1. Is the application or process still in use?
2. Is SMB the supported transport, or only a historical convenience?
3. Does the source need the whole server, one share, or one controlled drop location?
4. Does it need write access?
5. Can it use a managed service identity and Kerberos?
6. Can the flow be scheduled through a broker, SFTP gateway, API, or secure transfer service instead?
7. What breaks if the flow is denied?
8. Who approves keeping it?

## Baseline period and exit criteria

Choose a discovery window that includes daily, weekly, monthly, quarterly, and recovery activities relevant to the organization. Establish a change freeze or annotation process so new flows are not silently absorbed into the baseline.

Discovery is complete when:

- all identified SMB servers have an owner and support state;
- source and destination zones are known;
- every retained flow has a business owner and purpose;
- unknown and peer-to-peer flows are investigated;
- high-risk legacy dependencies have an exception and retirement plan; and
- the proposed architecture accounts for backup and disaster recovery.

The next step is to translate approved dependencies into [zones and trust boundaries](03-reference-architecture-zones-and-trust-boundaries.md).
