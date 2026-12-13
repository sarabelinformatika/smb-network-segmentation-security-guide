# 12 — Remote, Branch, Cloud, VPN, and SMB over QUIC Access

## Never publish raw SMB

Do not expose TCP 445 directly to the Internet. Block inbound and outbound Internet SMB at edge firewalls unless a specifically approved service has a documented requirement and equivalent protections. Port forwarding raw SMB to a file server is not an acceptable remote-access design.

## Access patterns

### Managed VPN or ZTNA

Use device and user authentication, posture checks, narrow routes, DNS integration, and policy that grants remote clients only the file services they require. A VPN must not recreate a flat office LAN on an untrusted endpoint.

### Virtual desktop or published application

Keep SMB access inside a controlled server segment and present the application or desktop remotely. This can reduce data movement and endpoint dependencies, but requires clipboard, drive-redirection, download, and identity controls.

### Secure portal or synchronization service

For collaboration and occasional access, a managed portal or synchronization platform may be safer and more usable than WAN SMB. Assess data residency, sharing, ransomware propagation, lifecycle, and backup.

### SMB over QUIC

Supported Windows releases can carry SMB over QUIC using TLS 1.3, commonly over UDP 443. QUIC protects transport on untrusted networks and can avoid raw TCP 445 exposure. It does not remove the need for share authorization, device control, server hardening, monitoring, certificate lifecycle, and backup.

Where supported, use client access control and prefer Kerberos through a correctly designed KDC proxy rather than creating new NTLM dependencies. Restrict QUIC to approved servers and clients.

## Branch offices

Branch design must account for:

- WAN failure and latency;
- local caching or DFS behavior;
- domain-controller and DNS availability;
- split tunneling and alternate Internet paths;
- failover circuits;
- local printer/scanner workflows;
- backup and replication bandwidth; and
- local administrator access.

Do not allow `branch subnet → all server subnets TCP 445`. Define named file and application services. Validate policy over primary and failover WAN paths.

## Cloud file services

Cloud SMB services may require private endpoints, provider-specific DNS, identity integration, encryption, or documented outbound rules. Prevent public SMB access where private connectivity is available. Review provider logging, backup, soft delete, snapshots, key management, and ransomware recovery.

## Certificates and names

For QUIC and remote gateways:

- use approved certificate authorities and algorithms;
- protect private keys;
- monitor expiry;
- ensure names match certificates and SPNs;
- define revocation and replacement procedures;
- restrict issuance to authorized workloads; and
- test failover names and renewed certificates.

## Validation

Test from managed and unmanaged networks:

- raw TCP 445 is blocked at the edge;
- approved VPN/ZTNA/QUIC access succeeds;
- unapproved devices and identities fail;
- correct Kerberos or approved authentication is used;
- signing and encryption properties meet policy;
- split DNS and failover behave correctly;
- logging identifies the source device and user; and
- revocation or device removal terminates access.

Monitoring requirements are defined in [logging, monitoring, detection, and evidence](13-logging-monitoring-detection-and-evidence.md).
