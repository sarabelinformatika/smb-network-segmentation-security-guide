# 09 — Client Isolation and Endpoint Firewall Policy

## The workstation should be a client, not a file server

Most managed user endpoints need outbound SMB to approved services but do not need inbound SMB from peers. Blocking peer-to-peer SMB materially reduces lateral movement and ransomware propagation opportunities.

## Network controls

Use routed user VLANs, private VLANs, wireless client isolation, switch ACLs, distributed firewalls, or microsegmentation to prevent direct workstation-to-workstation TCP 445. Do not rely exclusively on a central firewall when traffic can remain within the access layer.

Separate:

- normal users from privileged workstations;
- managed endpoints from BYOD and guests;
- VDI/RDS workloads from physical clients when trust differs;
- contractor devices from internal file services; and
- high-risk operational endpoints from general office networks.

## Endpoint firewall controls

On Windows, maintain Windows Defender Firewall through centrally managed policy:

- block inbound SMB on user endpoints by default;
- disable or scope File and Printer Sharing rules;
- allow outbound TCP 445 only to approved file-service ranges where operationally feasible;
- block outbound TCP 445 to the Internet;
- apply policy to all relevant profiles;
- prevent local policy from weakening centrally managed rules; and
- collect firewall and policy-change events.

If a workstation hosts a supported application share, treat it as a server workload: give it an owner, stable network identity, explicit inbound sources, patching, monitoring, backup, and a migration plan.

## Mobile and remote endpoints

Roaming endpoints leave the enterprise perimeter. Host firewall and endpoint policy must continue to prevent Internet-bound SMB and peer exposure on public networks. Remote file access should use approved VPN/ZTNA, managed virtual desktop, secure portal, or SMB over QUIC where supported.

## Local shares and administrative shares

Inventory local shares, developer tools, deployment services, and remote-support dependencies. Do not disable administrative capabilities blindly; move legitimate management to a protected management plane and restrict source identities and addresses.

Monitor creation of new shares and unexpected SMB server listening behavior on endpoints.

## EDR and endpoint controls

Network segmentation is reinforced by:

- endpoint detection and response;
- application control;
- credential protection;
- attack-surface reduction;
- local administrator restriction;
- rapid patching;
- device compliance; and
- ransomware behavior protection.

EDR does not justify flat SMB reachability. Segmentation limits impact when endpoint prevention fails.

## Staged deployment

1. Inventory clients that accept inbound SMB.
2. Classify legitimate server-like endpoints.
3. Audit outbound destinations and Internet attempts.
4. Pilot policy with IT and representative business users.
5. Enforce inbound deny and approved outbound destinations in rings.
6. Monitor firewall denies, application errors, and help-desk incidents.
7. Remove superseded broad network rules.

## Validation matrix

Test from each endpoint class:

- approved share access succeeds;
- unapproved server and workstation access fails;
- Internet TCP 445 fails;
- public/private network profiles behave correctly;
- name resolution does not redirect to an unintended host;
- signing/encryption policy remains satisfied; and
- remote and offline workflows recover cleanly.

Server-side separation is covered in [file-server, cluster, and backup networks](10-file-server-cluster-and-backup-network-separation.md).
