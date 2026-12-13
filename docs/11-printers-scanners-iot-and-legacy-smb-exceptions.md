# 11 — Printers, Scanners, IoT, and Legacy SMB Exceptions

## Why these devices need separate treatment

Embedded devices frequently have long lifecycles, limited logging, weak credential storage, outdated SMB support, shared local accounts, and poor patch visibility. They should not inherit the trust of managed user endpoints.

## Preferred alternatives

Before permitting SMB, evaluate:

- scan-to-email through an authenticated relay;
- HTTPS upload to a managed service;
- SFTP with a dedicated identity;
- vendor-supported document workflow software;
- a managed scan broker or print server; or
- replacement hardware with current protocol support.

The alternative must also be assessed; changing protocols is not automatically safer.

## Controlled scan-to-folder pattern

When SMB is unavoidable:

1. Place the device in a dedicated printer/IoT VLAN.
2. Assign a stable address and asset owner.
3. Permit TCP 445 only from that device to one ingestion service.
4. Use a dedicated, non-interactive identity.
5. Restrict access to a drop location, not a departmental share.
6. Prevent browsing, reading, overwriting, or deleting other content as far as supported.
7. Move uploaded files into a protected processing area with another identity.
8. Monitor authentication and connection behavior.
9. Rotate credentials and test the workflow.
10. Record an expiry or replacement milestone.

Do not place domain-administrator or broad departmental credentials in a printer.

## Legacy protocol handling

If a device requires SMB1, insecure guest access, unsigned sessions, or obsolete authentication:

- isolate it in a legacy zone;
- deny Internet access unless an approved update mechanism requires it;
- prevent access to domain controllers and unrelated servers;
- use a broker or gateway where possible;
- increase monitoring;
- maintain a documented exception with business owner and expiry; and
- prioritize replacement.

Never re-enable SMB1 or guest access across all clients and servers for one legacy dependency.

## Firmware and management

- Change default credentials.
- Restrict web, SNMP, SSH, and vendor management to the management zone.
- Use secure management protocols and SNMPv3 when supported.
- Disable unused cloud, discovery, and remote-support functions.
- Track firmware and certificate lifecycle.
- Export configuration after approved changes.

## Exception record

An exception must state:

- asset and owner;
- business process;
- unsupported control;
- threat and impact;
- exact network and identity scope;
- compensating controls;
- monitoring and response owner;
- approval;
- review date;
- expiry; and
- replacement plan.

Use the [exception example](../examples/exception-register.example.yaml) and [risk register](../templates/risk-and-exception-register.md). Remote access is covered in [remote, branch, cloud, VPN, and QUIC access](12-remote-branch-cloud-vpn-and-smb-over-quic-access.md).
