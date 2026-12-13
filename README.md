# SMB Network Segmentation Security Guide

<p align="center">
  <img src="images/smb-network-segmentation-security-guide.jpg" alt="SMB Network Segmentation Security Guide">
</p>

![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Samba%20%7C%20NAS-333333?style=flat-square)
![Scope](https://img.shields.io/badge/Scope-SMB%20Segmentation-EF2B2D?style=flat-square)
![Security](https://img.shields.io/badge/Security-Zones%20%7C%20Firewall%20%7C%20Identity-005EB8?style=flat-square)
![Method](https://img.shields.io/badge/Method-Discover%20%7C%20Restrict%20%7C%20Validate-00897B?style=flat-square)
[![CI](https://github.com/sarabelinformatika/smb-network-segmentation-security-guide/actions/workflows/validate.yml/badge.svg)](https://github.com/sarabelinformatika/smb-network-segmentation-security-guide/actions/workflows/validate.yml)
[![Release](https://img.shields.io/badge/release-v1.0.0-0086C9?style=flat-square)](https://github.com/sarabelinformatika/smb-network-segmentation-security-guide/releases/tag/v1.0.0)
[![License](https://img.shields.io/github/license/sarabelinformatika/smb-network-segmentation-security-guide?style=flat-square)](LICENSE)

A production-oriented guide for reducing SMB lateral movement and ransomware blast radius through network segmentation, identity-aware access, modern SMB protocol security, restrictive firewall policy, continuous monitoring, and tested recovery. It covers Windows Server, Windows clients, Samba, NAS appliances, printers, scanners, legacy dependencies, remote access, SMB over QUIC, SIEM evidence, and operational governance.

This independent guide is published by [SARABEL Informatika Kft.](https://sarabelinformatika.hu) as part of its practical infrastructure and cybersecurity series. For professional network assessment, Windows/Linux file-server hardening, VLAN and firewall design, monitoring, recovery planning, and managed IT operations, visit [SARABEL Informatika](https://sarabelinformatika.hu).

> A VLAN is not a security boundary until inter-zone traffic is explicitly controlled, logged, tested, and owned.

## Reference architecture

| Zone | Typical assets | Default SMB posture |
|---|---|---|
| User | Managed workstations and VDI | Client access only to approved file servers |
| File services | Windows Server, Samba, clustered NAS | Inbound TCP 445 only from approved client and application zones |
| Management | Bastions, admin workstations, monitoring | Administrative paths separated from user SMB traffic |
| Backup | Backup servers, immutable repositories | Pull/push paths restricted to named systems and service identities |
| IoT and print | MFPs, scanners, appliances | No lateral SMB; narrow upload-only exceptions when unavoidable |
| Legacy | Unsupported clients and protocols | Isolated, monitored, time-limited exceptions with replacement plan |

## Guide map

1. [Scope, threat model, and security objectives](docs/01-scope-threat-model-and-security-objectives.md)
2. [Discovery, dependency mapping, and data classification](docs/02-discovery-dependency-mapping-and-data-classification.md)
3. [Reference architecture, zones, and trust boundaries](docs/03-reference-architecture-zones-and-trust-boundaries.md)
4. [VLAN, routing, firewall, and policy design](docs/04-vlan-routing-firewall-and-policy-design.md)
5. [Windows SMB protocol and server hardening](docs/05-windows-smb-protocol-and-server-hardening.md)
6. [Samba and NAS security hardening](docs/06-samba-and-nas-security-hardening.md)
7. [Active Directory, Kerberos, DNS, and service identity](docs/07-active-directory-kerberos-dns-and-service-identity.md)
8. [Share permissions, ACLs, least privilege, and data governance](docs/08-share-permissions-acls-least-privilege-and-data-governance.md)
9. [Client isolation and endpoint firewall policy](docs/09-client-isolation-and-endpoint-firewall-policy.md)
10. [File-server, cluster, and backup network separation](docs/10-file-server-cluster-and-backup-network-separation.md)
11. [Printers, scanners, IoT, and legacy SMB exceptions](docs/11-printers-scanners-iot-and-legacy-smb-exceptions.md)
12. [Remote, branch, cloud, VPN, and SMB over QUIC access](docs/12-remote-branch-cloud-vpn-and-smb-over-quic-access.md)
13. [Logging, monitoring, detection, and evidence](docs/13-logging-monitoring-detection-and-evidence.md)
14. [Migration, testing, rollback, and change control](docs/14-migration-testing-rollback-and-change-control.md)
15. [Ransomware containment, incident response, and recovery](docs/15-ransomware-containment-incident-response-and-recovery.md)
16. [Acceptance, operations, metrics, and continuous improvement](docs/16-acceptance-operations-metrics-and-continuous-improvement.md)

## Included operational material

- Four read-only Windows, Samba, and network assessment scripts
- Safe example zone, firewall, SMB baseline, share-access, monitoring, and exception definitions
- Primary sources, limitations, ports, control catalogue, and operational commands
- Architecture, access, firewall, migration, incident, recovery, change, and exception templates
- GitHub Actions validation for Shell, PowerShell, YAML, Markdown links, and common secret patterns

## Quick start

```bash
git clone https://github.com/sarabelinformatika/smb-network-segmentation-security-guide.git
cd smb-network-segmentation-security-guide
chmod +x scripts/*.sh
./scripts/samba-security-audit.sh
./scripts/smb-network-path-audit.sh --help
```

On a Windows file server, run the PowerShell scripts from an elevated, read-only assessment session:

```powershell
.\scripts\windows-smb-security-audit.ps1
.\scripts\windows-smb-exposure-audit.ps1
```

The scripts collect and display state; they intentionally make no configuration changes. Review [SECURITY.md](SECURITY.md), [DISCLAIMER.md](DISCLAIMER.md), and [limitations](reference/limitations.md) before production use.

## Trademark notice

Microsoft, Windows, Windows Server, and Active Directory are trademarks of Microsoft Corporation. Samba is a trademark of the Samba Team. Other product names are trademarks of their respective owners. This independent project is not endorsed by those organizations.

## License

Released under the [MIT License](LICENSE).
