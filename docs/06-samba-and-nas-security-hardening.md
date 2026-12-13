# 06 — Samba and NAS Security Hardening

## Start with supportability

Confirm the Samba version, operating-system lifecycle, NAS firmware, vendor support status, domain-integration method, backup support, and available security features. An appliance that cannot receive updates or enforce modern SMB security is a segmentation exception, not a trusted file platform.

## Read-only discovery

Typical commands include:

```bash
smbd --version
testparm -s
smbstatus
ss -lntup
systemctl status smbd nmbd winbind --no-pager
```

Review commands and paths for the distribution and role. A Samba Active Directory domain controller has different requirements from a member file server. Use the included [Samba security audit](../scripts/samba-security-audit.sh) as a read-only starting point.

## Protocol baseline

- Disable SMB1/NT1 unless a documented legacy dependency requires temporary isolation.
- Set a minimum protocol appropriate to supported clients.
- Require server signing for managed enterprise access where compatibility permits.
- Require SMB encryption globally or per sensitive share according to risk.
- Do not enable guest mapping as a convenience for authentication failures.
- Prefer Kerberos-backed domain membership and correct DNS/SPN operation.

The exact parameter names and defaults change between Samba versions. Validate against the installed release documentation. The [example configuration](../examples/samba-segmented-fileserver.example.conf) is intentionally non-deployable without site-specific adaptation.

## Bind and filter deliberately

Where supported by the platform design, bind Samba only to intended interfaces and networks. Host firewall policy should permit TCP 445 only from approved sources. Do not expose management interfaces, NAS web consoles, SSH, NFS, iSCSI, replication, or backup services merely because SMB is allowed.

NetBIOS name-service ports should not be enabled unless a verified legacy requirement exists. Modern name resolution should use managed DNS.

## Authentication and identity

- Join the correct domain using a documented, least-privilege process.
- Validate machine-account health and time synchronization.
- Use domain groups for business access rather than individual user entries.
- Avoid local accounts shared across appliances.
- Keep service identities separate from interactive administration.
- Restrict privileged Samba and NAS administration to the management zone.
- Review idmap design before migration; changing mappings can alter ownership interpretation.

## Share design

Each share needs an owner, purpose, classification, access groups, encryption requirement, backup policy, and review date. Prefer clear separation between:

- departmental collaboration;
- application exchange;
- scan/drop folders;
- user home directories;
- administrative data;
- backup repositories; and
- public/read-only distribution.

Do not grant write access to the root of a large shared tree when only one workflow folder needs it. Use filesystem ACLs and Samba access controls consistently. Test effective access with representative accounts.

## NAS-specific controls

For appliances:

- disable default and unused administrative accounts;
- require MFA for management when supported;
- separate management and data interfaces or policies;
- restrict cloud relay and vendor remote-access features;
- enable signed firmware and automatic security notification where available;
- protect snapshots from normal user/service identities;
- forward audit and authentication logs centrally;
- back up configuration; and
- test restore to alternate hardware or a documented recovery platform.

Snapshots are useful for fast recovery but do not replace independent backup. Ransomware, administrative compromise, appliance failure, and replication mistakes can affect snapshots.

## Logging and monitoring

Collect authentication failures, administrative changes, share/ACL changes, protocol errors, connection sources, antivirus or malware events, storage health, snapshot operations, and configuration export status. High-volume file-operation auditing should target sensitive shares and defined use cases.

## Acceptance evidence

- `testparm` or vendor configuration validation succeeds.
- No unintended interface listens on SMB.
- Only approved source zones can reach TCP 445.
- Active sessions use accepted dialect, signing, encryption, and identity.
- Guest and anonymous access fail.
- Management access is restricted.
- Backup, snapshot, and alternate restore are tested.

Identity dependencies are covered in [Active Directory and Kerberos](07-active-directory-kerberos-dns-and-service-identity.md).
