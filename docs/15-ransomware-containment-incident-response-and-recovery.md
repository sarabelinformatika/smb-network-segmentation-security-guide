# 15 — Ransomware Containment, Incident Response, and Recovery

## Prepare before the incident

Segmentation reduces blast radius only when responders can act without improvising. Pre-authorize emergency containment steps, preserve out-of-band access, maintain current diagrams and owner contacts, and test recovery in an isolated environment.

## Indicators

Potential indicators include:

- rapid write, rename, or delete activity across shares;
- one account accessing many servers;
- client-to-client or new server SMB connections;
- mass authentication failures;
- disabled security, backup, snapshot, or logging controls;
- unexpected share or ACL changes;
- backup repository access from production systems;
- ransom notes or synchronized file extensions; and
- unusual activity from printers, appliances, or service identities.

## Initial containment

Actions depend on evidence and authority, but may include:

- isolate affected endpoints through EDR/NAC;
- disable or restrict compromised identities;
- block specific source-to-SMB paths at enforcement points;
- protect backup and snapshot management planes;
- temporarily place affected services in a containment zone;
- stop replication that would propagate corruption, when approved; and
- preserve volatile and log evidence.

Do not power off systems, delete files, disable all domain services, or wipe evidence without incident leadership and forensic considerations.

## Segmentation response controls

Prepare versioned emergency objects and rules that can:

- block a compromised subnet from file services;
- preserve management and logging access;
- isolate a file server while keeping forensic access;
- deny user networks to backup infrastructure;
- stop Internet SMB attempts; and
- allow only a recovery team and clean-room environment.

Emergency rules need approval, logging, expiry, and post-incident removal.

## Identity response

Coordinate account disablement, password/key rotation, Kerberos ticket considerations, service account impact, and privileged credential protection. Resetting one user password is insufficient if administrative or service credentials are compromised.

## Recovery priorities

1. Establish incident scope and preserve evidence.
2. Protect recovery systems and known-good backups.
3. Build or validate a clean identity and management path.
4. Rebuild or restore file-service platforms to a trusted state.
5. Restore data according to business priority and known-good time.
6. Validate ACLs, shares, signing, encryption, monitoring, and segmentation.
7. Reconnect clean clients in controlled rings.
8. Monitor closely for recurrence.

## Backup requirements

Apply a risk-appropriate version of the 3-2-1 principle, including independent and immutable/offline protection. Backup success messages are not proof of recoverability. Test representative file, ACL, share, server, and disaster recovery.

Record RPO, RTO, restore throughput, identity prerequisites, key/certificate recovery, and alternate hardware requirements.

## Post-incident improvement

Determine:

- which path enabled spread;
- which identity and protocol were used;
- whether a broad rule or share amplified impact;
- which logs were missing;
- whether backup and isolation controls worked;
- which exception should be retired; and
- which detection or runbook must change.

Use the [incident runbook](../templates/incident-runbook.md) and [recovery test record](../templates/recovery-test-record.md). Operational ownership is completed in [acceptance and continuous improvement](16-acceptance-operations-metrics-and-continuous-improvement.md).
