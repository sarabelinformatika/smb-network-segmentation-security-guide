# 14 — Migration, Testing, Rollback, and Change Control

## Change in layers

Do not combine routing, firewall, SMB signing, encryption, NTLM blocking, share ACL, identity, and platform upgrades into one unobservable event. Sequence changes so that each control can be validated and reversed independently.

## Recommended phases

1. **Inventory and observe.** Collect dependencies and security properties.
2. **Prepare identity.** Correct DNS, SPNs, service identities, groups, and time.
3. **Create zones.** Build routing, firewall, management, and logging without immediate broad enforcement.
4. **Restrict edge and peers.** Block Internet SMB and client-to-client paths.
5. **Pilot server access.** Allow named clients/applications to named file services.
6. **Harden protocol.** Remove SMB1, require signing/encryption, and reduce NTLM in rings.
7. **Clean authorization.** Remediate shares, ACLs, and service identities.
8. **Enforce and optimize.** Remove temporary broad rules and close exceptions.
9. **Prove recovery.** Test failover and restore through the designed recovery paths.

## Test plan

Include representative:

- Windows versions and patch levels;
- Samba/NAS clients and servers;
- RDS/VDI sessions;
- line-of-business applications;
- scanners and printers;
- backup and restoration;
- cluster failover and DFS;
- branch and remote access;
- privileged administration; and
- business calendar events such as payroll or month end.

For every required flow, test success. For every boundary, test that a prohibited flow fails. Record authentication, dialect, signing, encryption, authorization, performance, and logs.

## Rollback design

Rollback is not `permit any`. Define:

- exact configuration to restore;
- backup/export location;
- responsible approver and operator;
- trigger thresholds;
- maximum decision time;
- user communication;
- evidence preservation; and
- a safer temporary exception when full rollback is unnecessary.

Maintain console or out-of-band access before changing firewall, routing, authentication, cluster, or storage policy.

## Change freeze and drift

During discovery and migration, record new shares, servers, IPs, firewall rules, service accounts, and application changes. Otherwise the design may be obsolete before enforcement.

After migration, detect drift through configuration management, scheduled assessments, firewall recertification, and ownership review.

## Performance testing

Signing, encryption, inspection, routing, and WAN changes can affect CPU, throughput, latency, multichannel, and backup windows. Measure before and after with representative file sizes and concurrency. Do not remove security controls based on anecdotal performance complaints; identify the actual bottleneck.

## User and support readiness

Provide:

- expected change and schedule;
- new access method or service name;
- known unsupported workflows;
- help-desk diagnostic steps;
- escalation contacts;
- rollback status; and
- post-change verification.

## Acceptance gate

Proceed to broad enforcement only when:

- critical dependencies have owners and tests;
- recovery access exists;
- monitoring is live;
- pilot users approve business function;
- security properties are verified;
- rollback is rehearsed; and
- exceptions are approved and time-bound.

Use the [migration plan](../templates/migration-and-test-plan.md) and [change record](../templates/change-record.md). Incident readiness is covered next.
