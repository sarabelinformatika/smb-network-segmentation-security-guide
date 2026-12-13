# 04 — VLAN, Routing, Firewall, and Policy Design

## VLANs and enforcement

A VLAN separates broadcast domains. It becomes part of a security design only when traffic between VLANs is routed through an enforcement point with explicit policy. Inter-VLAN routing on a core switch with `permit any` provides organization, not meaningful containment.

Use default-deny policy between security zones and add only documented flows. Where the switching platform permits, also isolate clients within a VLAN or enforce inbound host-firewall policy.

## Rule model

Each firewall rule should include:

- unique identifier and owner;
- source zone and exact source group;
- destination service, IP, VIP, or cluster group;
- transport and port;
- business purpose and data owner;
- expected identity or workload;
- logging requirements;
- activation and expiry dates;
- validation test and rollback reference; and
- linked exception when the rule deviates from baseline.

Prefer address/service objects with version-controlled definitions. Avoid rules such as `users → servers TCP 445` or `any internal → NAS`.

## Core SMB policy

| Direction | Default | Typical exception |
|---|---|---|
| Internet → internal TCP 445 | Deny and log | None |
| Internal → Internet TCP 445 | Deny and alert | Named cloud service only after risk review |
| User → file service TCP 445 | Deny | Approved managed clients to named file servers |
| User → user TCP 445 | Deny | Rare managed peer workflow, time-limited |
| Application → file service TCP 445 | Deny | Named application nodes to named share service |
| IoT/print → file service TCP 445 | Deny | Per-device scan/upload path only |
| File service → user TCP 445 | Deny | No routine exception |
| Backup → protected workload | Deny | Product-specific named flows and identities |
| Management → server | Deny | Bastion/PAW to management services and admin shares |

Do not assume that TCP 139 or UDP 137/138 are required for modern SMB. Treat NetBIOS-dependent flows as legacy exceptions. Confirm product requirements before removal.

## Stateful behavior and asymmetric routing

Segmentation can expose asymmetric routing, multiple NICs, policy-based routing, or return-path issues. Validate:

- the firewall sees both directions of the session;
- source NAT does not hide identities or combine unrelated clients unless required;
- cluster VIP and node addresses are included correctly;
- failover follows the same policy;
- multichannel/RDMA/storage paths are explicitly separated; and
- firewall session timeout and inspection settings do not break long operations.

## Host firewall as a second boundary

Network policy should be mirrored by host policy where practical. On Windows, scope inbound SMB rules to approved remote address ranges and profiles. On Linux/Samba, restrict TCP 445 with nftables/firewalld/ufw according to the supported operating model. A host moved to the wrong VLAN should not become broadly reachable.

Do not disable the host firewall to troubleshoot. Use temporary, logged, narrowly scoped diagnostic rules with an owner and expiry.

## Logging strategy

Log at least:

- denied TCP 445 crossing security boundaries;
- newly observed allowed sources and destinations;
- Internet-bound SMB attempts;
- legacy port usage;
- policy changes and administrative access; and
- excessive connection attempts or scanning patterns.

Avoid logging every permitted packet indefinitely. Use session-level logs, flow telemetry, sampling, and aggregation appropriate to capacity and investigative needs.

## Rule lifecycle

1. Discover and approve the dependency.
2. Implement a monitor-only or staged rule where the platform supports it.
3. Test expected success and prohibited failure.
4. Capture evidence and user acceptance.
5. Enable enforcement during an approved window.
6. Monitor error rate, denies, authentication, and support tickets.
7. Remove superseded broad rules.
8. Recertify rules periodically and at system retirement.

Use the [firewall policy example](../examples/firewall-policy.example.yaml) and [firewall rule register](../templates/firewall-rule-register.md). Protocol hardening is covered next in [Windows SMB security](05-windows-smb-protocol-and-server-hardening.md).
