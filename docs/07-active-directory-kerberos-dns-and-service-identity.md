# 07 — Active Directory, Kerberos, DNS, and Service Identity

## Identity is part of the network path

An SMB connection may reach TCP 445 successfully and still fall back to an unintended authentication method because DNS, SPNs, time, aliases, or domain connectivity are wrong. Segmentation must preserve the identity dependencies required for secure authentication without granting broad domain-controller access.

## Kerberos prerequisites

Validate:

- forward and reverse DNS appropriate to the environment;
- client and server domain trust and secure channel health;
- time synchronization within Kerberos tolerance;
- correct service principal names for server FQDNs, aliases, cluster names, DFS targets, and edge names;
- reachable domain controllers and KDC services through approved rules;
- no duplicate SPNs; and
- correct name usage by applications and scripts.

Connections made by raw IP address commonly prevent normal Kerberos service-ticket use. Fix naming and dependency design rather than accepting NTLM indefinitely.

## Domain controller segmentation

File servers and clients require more than SMB to authenticate and apply policy. Build a documented domain-services matrix for DNS, Kerberos, LDAP/LDAPS, Global Catalog, RPC, time, and policy requirements appropriate to the supported topology. Avoid copying an oversized generic port list without understanding source, destination, and direction.

Domain controllers should not become general file servers. SYSVOL and NETLOGON are special domain functions and must not justify broad access to unrelated server SMB services.

## Service identities

Application-to-share access should use a dedicated managed identity where supported. The identity should have:

- a named owner and purpose;
- no interactive logon unless explicitly required;
- access only to required shares and operations;
- managed credential rotation or gMSA where appropriate;
- monitoring for use from unexpected hosts;
- no membership in broad administrative groups; and
- a documented decommission process.

Do not run backup, scanning, ingestion, and application workflows with one shared domain administrator account.

## Administrative tiering

Use separate identities for normal work, server administration, domain administration, backup administration, and appliance administration. Privileged SMB access and administrative shares should originate from privileged workstations or bastions in the management zone.

Prevent high-value administrative credentials from logging on to user endpoints and untrusted appliances. Segmentation reduces the number of systems that can solicit or receive privileged authentication.

## NTLM reduction workflow

1. Enable appropriate NTLM and SMB auditing.
2. Identify the source, destination, account, application, and reason for each dependency.
3. Correct DNS aliases, SPNs, IP-based paths, local accounts, and application configuration.
4. Move irreparable devices to a restricted legacy workflow.
5. Block or restrict NTLM for SMB in staged rings.
6. Monitor authentication failures and rollback only through an approved exception.

NTLM events must be interpreted with platform and domain context. Do not assume every event is malicious, and do not accept every event as necessary.

## DNS and name-resolution boundaries

Use managed DNS for service discovery. Prevent untrusted segments from registering or poisoning internal names. Reduce or disable legacy broadcast and multicast name resolution when operationally possible. Ensure firewall and endpoint policy do not force fallback to unsafe or ambiguous name-resolution methods.

## Remote access and KDC proxy

SMB over QUIC can protect transport across untrusted networks. Where supported, a KDC proxy can preserve Kerberos for remote clients that cannot directly reach a domain controller. Treat certificate issuance, server names, client access control, and proxy configuration as security-critical dependencies.

## Evidence

Acceptance evidence should show:

- service tickets for intended SMB names;
- no duplicate or unauthorized SPNs;
- domain and time health;
- managed service-account ownership;
- blocked use from unapproved hosts;
- audited NTLM exceptions with expiry; and
- successful authentication after failover.

Authorization is addressed next in [share permissions and ACLs](08-share-permissions-acls-least-privilege-and-data-governance.md).
