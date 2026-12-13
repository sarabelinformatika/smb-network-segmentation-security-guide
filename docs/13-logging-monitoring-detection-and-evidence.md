# 13 — Logging, Monitoring, Detection, and Evidence

## Monitoring objectives

Monitoring must answer:

- Which sources can reach SMB services?
- Which identities authenticate, from which hosts, and with which protocol properties?
- Are new or prohibited paths appearing?
- Did signing, encryption, or dialect posture regress?
- Are shares, ACLs, firewall policies, or server roles changing?
- Is activity consistent with normal business behavior?
- Can responders contain and investigate an event quickly?

## Data sources

### Network

- perimeter and internal firewall sessions and denies;
- NetFlow/IPFIX or equivalent flow telemetry;
- IDS/NDR metadata at important inter-zone boundaries;
- DNS queries and registrations;
- VPN, ZTNA, and QUIC gateway events; and
- switch/NAC data for device-to-port attribution.

### Windows

- SMBClient and SMBServer operational and audit logs;
- authentication and logon events;
- share and sensitive object access where configured;
- firewall events;
- service, share, policy, and group changes;
- endpoint protection/EDR events; and
- PowerShell and administrative activity according to policy.

### Samba and NAS

- authentication and session events;
- administrative and configuration changes;
- share/ACL and snapshot changes;
- protocol negotiation and service errors;
- storage, antivirus, and integrity health; and
- firmware, backup, and replication status.

## High-value detections

Prioritize detections with an owner and response path:

- Internet-bound TCP 445 attempt;
- client-to-client SMB attempt;
- new source to a file-service zone;
- printer/IoT device contacting an unapproved server;
- SMB1, guest, unsigned, or unencrypted use contrary to policy;
- NTLM use from a path expected to use Kerberos;
- one identity accessing many servers or shares rapidly;
- unusual file rename/delete/write volume;
- new share or permission change;
- backup repository access from production or user zones;
- disabled logging, endpoint protection, snapshot, or backup control; and
- legacy exception used outside its approved window.

Tune detections with business context, not by suppressing entire server classes.

## Baselines

Build baselines for:

- source and destination pairs;
- identities and originating hosts;
- daily and month-end volume;
- share access by role;
- protocol dialect, signing, and encryption;
- authentication package;
- failed authentication rate; and
- normal maintenance and backup windows.

A baseline must not automatically legitimize unknown activity. Reconcile it with approved flows.

## Log integrity and time

Centralize logs outside the system being monitored. Synchronize time, restrict configuration changes, monitor collection gaps, define retention by investigative and regulatory need, and test that responders can query the data.

Sensitive file-access logs may contain usernames and paths. Apply access, retention, privacy, and legal controls.

## Dashboards and metrics

Useful operational indicators include:

- percentage of approved flows with a named owner;
- number of broad TCP 445 rules;
- client-to-client denies;
- SMB1/guest/NTLM exception count;
- signing/encryption compliance;
- new SMB servers or shares;
- stale firewall and access rules;
- monitoring coverage and collection lag;
- backup/restore success; and
- exception age and overdue reviews.

Metrics should drive action. A falling deny count is not inherently good if logging has failed.

## Evidence package

Retain:

- policy and configuration snapshots;
- test results for allowed and denied paths;
- sample authenticated session properties;
- SIEM queries and alert tests;
- change approvals;
- exception approvals;
- incident exercises; and
- restore reports.

The [monitoring example](../examples/monitoring-requirements.example.yaml) and [incident runbook](../templates/incident-runbook.md) provide starting structures. Deployment safety follows in [migration and change control](14-migration-testing-rollback-and-change-control.md).
