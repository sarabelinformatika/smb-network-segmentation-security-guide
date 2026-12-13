# 16 — Acceptance, Operations, Metrics, and Continuous Improvement

## Acceptance domains

### Architecture

- Zones and enforcement points are documented.
- Required flows have business and technical owners.
- Client-to-client, Internet SMB, guest, and legacy paths meet policy.
- Management, backup, and recovery planes are separated.

### Protocol and identity

- SMB1 is absent or covered by an approved exception.
- Signing and encryption requirements are verified on representative sessions.
- Kerberos is used where designed; NTLM exceptions are documented.
- Guest and anonymous access fail.
- Service and privileged identities are owned and restricted.

### Authorization and data

- Shares have owners, classification, access groups, and review dates.
- Effective access matches approved roles.
- Administrative and backup data are not user-accessible.
- Sensitive auditing is proportionate and usable.

### Operations and resilience

- Monitoring detects policy violations and collection gaps.
- Support teams have diagnostics and escalation paths.
- Configuration backups exist.
- Failover and restoration are tested.
- Exceptions have expiry and replacement plans.

## Minimum test matrix

| Test | Expected result |
|---|---|
| Managed client → approved share | Success with intended identity and protocol properties |
| Managed client → unauthorized server | Denied and observable |
| Client → client TCP 445 | Denied |
| Internal client → Internet TCP 445 | Denied and alerted |
| IoT device → approved drop service | Narrow success only |
| IoT device → other server/share | Denied |
| User endpoint → backup repository | Denied |
| Privileged workstation → managed server | Success only through approved management path |
| Guest/anonymous access | Denied |
| Restore through recovery network | Success within agreed RTO/RPO |

## Operational cadence

### Daily or continuous

- service, backup, logging, and alert health;
- new Internet or peer SMB attempts;
- high-severity identity and file activity; and
- collection gaps.

### Monthly

- new SMB servers, shares, and destinations;
- firewall and host-policy drift;
- protocol/security-property exceptions;
- firmware and patch posture;
- backup and restore evidence; and
- overdue incidents or changes.

### Quarterly or risk-based

- firewall rule recertification;
- share and privileged access review;
- exception owner attestation;
- representative segmentation tests;
- recovery exercise; and
- architecture and dependency review.

### On major change

Repeat discovery and acceptance after platform upgrades, mergers, new offices, cloud migration, domain changes, firewall replacement, NAS replacement, or significant application deployment.

## Metrics with meaning

Track trends and owners, not vanity numbers:

- broad rules remaining;
- approved flows without owners;
- SMB1, guest, unsigned, unencrypted, or NTLM exceptions;
- unapproved client-to-client attempts;
- file servers outside the file-service zone;
- sensitive shares overdue for access review;
- mean time to contain an SMB source;
- monitoring coverage;
- restore success and achieved RTO/RPO; and
- exception age.

## Configuration and evidence management

Version zone definitions, firewall objects, baselines, templates, runbooks, and test evidence. Restrict changes through peer review and deployment controls. Keep secrets and customer-specific identifiers outside the repository.

## Ownership

Assign accountable owners for network policy, Windows/Samba/NAS configuration, identity, data access, monitoring, backup, incident response, and exceptions. A technically correct control without an operational owner will decay.

## Final principle

The target state is not merely fewer open ports. It is an operating system in which every SMB path is justified, constrained by network and identity, protected by modern protocol features, continuously observed, tested after change, and recoverable after failure.

Use the [acceptance checklist](../templates/acceptance-checklist.md) to sign off the implementation and feed findings into the next review cycle.
